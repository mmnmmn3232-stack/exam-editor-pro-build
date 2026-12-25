# NOON Roadmap Preparation — Progress Log

## Document control
- Repository: `mmnmmn3232-stack/exam-editor-pro-build`
- Working branch: `docs/roadmap-preparation-package`
- Base branch: `phase-2-engine-map`
- Preparation methodology: `docs/roadmap-preparation/NOON_ROADMAP_PREPARATION.md`
- Progress record: `docs/roadmap-preparation/NOON_ROADMAP_PREPARATION_PROGRESS.md`

## Immutable source rule
- `NOON_ROADMAP_PREPARATION.md` is the approved, immutable methodology source.
- Do not edit, reformat, normalize, or replace that file during preparation rounds.
- Record all round-by-round progress, findings, evidence, decisions, blockers, and gate outcomes only in this progress document.
- Any proposed change to the methodology requires separate explicit user approval.

## Authorization and boundaries
- Methodology status: Approved.
- Current authorization: Phase B was explicitly approved by the user on 2026-12-24; Phase C is IN PROGRESS. Phase D–J remain blocked pending their preceding gates. No final roadmap construction or phase distribution, implementation, code, tests, CI, build, APK, device operations, merge, or base-branch mutation is authorized.
- No authorization is granted to build or edit the roadmap, assign final phase distribution, approve Phase 4, or begin implementation.
- No code, tests, CI, build, APK, or device changes are permitted within this preparation workflow.
- Do not merge branches or alter the base branch.
- Each preparation stage must stop at its gate for user review before proceeding.

## Initial repository setup — Round 000
- Status: Completed.
- Created this dedicated branch from `phase-2-engine-map`.
- Added the approved methodology file without intentional content edits.
- The methodology file is not to be updated in later rounds.
- The progress document is the only document intended for ongoing round-by-round updates.

## Preparation stage status
| Stage | Status | Notes |
|---|---|---|
| A — Source & workspace verification | Approved for continuation — Pass with documented environment exception | User instructed continuation after the Round 003 result. Exact source refs/SHAs and full content retrieval remain recorded; local `git fetch` was not performed because no local Git working copy was available. |
| B — Analysis of governing references | COMPLETE — Approved by user on 2026-12-24; Pass with documented open carry-forwards | Architecture & Functional Reference Analysis accepted. See Rounds 007–008. |
| C — Existing Phase Scope Extraction | IN PROGRESS — approved B; source and branch evidence crosswalk underway | Inventory workstream: 85% recorded progress (322 unique INV records / 294 SRC identifiers at the last verified inventory snapshot); remaining not-yet-reached C inventory tranche: 0% — NOT STARTED. Other C reconciliation and no-omission gate remain open; see the detailed progress indicators below and Rounds 009 onward. |
| D–J | Not started | Blocked until preceding stage gates are completed and approved. |

## Current gate
**Phase B was explicitly approved by the user after presentation of Round 007. Phase C is now IN PROGRESS.** Phase A remains approved for continuation with the documented environment exception: no local `git fetch` was performed or claimed. V5 is user-approved; any wording inside it stating that it is pending approval or not approved is historical only. V5 remains unchanged. Phase C is limited to extracting and verifying the existing Phase 2 and Phase 3 scope under the approved methodology. Phase D and later stages remain blocked until the Phase C gate is completed and presented for user review.

## Round update template
For every subsequent round, append a dated entry containing:
1. Round ID and preparation stage.
2. Work performed and exact scope.
3. Sources inspected, including paths, refs, versions, and SHAs where available.
4. Evidence collected and what it does or does not prove.
5. Findings, unresolved questions, conflicts, and risks.
6. Output artifacts created or updated.
7. Gate assessment: Pass / Pass with documented exceptions / Blocked.
8. User decision required and the next permitted action.

Do not overwrite historical round entries. Append new entries and update the stage-status table only when supported by recorded evidence and the required user gate approval.



## Phase C — Remaining inventory grouped progress map (as of Round 051)

The remaining inventory is divided according to the ten original workstreams R0–R9 defined in §6 and §10 of the Comprehensive Decision & Feature Inventory. Each group below states its scope, what remains, and the latest evidence-based progress status.

**Overall inventory snapshot:** `████████▌░` **85% — IN PROGRESS** (last recorded cumulative figure; not recalculated in this round).

| Group | Inventory workstream | Progress line | Recorded progress | Remaining work to close the group |
|---|---|---|---:|---|
| G1 | R0 — Repository identities, refs, baseline commits and source map | `█████████░` | **91%** | Close the remaining source/repository reconciliation: confirm any residual branch/tree/source coverage gaps and record inaccessible or unreviewed refs. The current 101 Build / 35 Legacy branch-name census is recorded, but census alone is not semantic review of every delta. |
| G2 | R1 — Legacy documentation and requirements | `█████████▉` | **99%** | Complete the final source-omission check and ensure every relevant legacy decision/requirement retains exact traceability and a disposition. |
| G3 | R2 — Legacy implementation, assets, tests, history and branches | `█████████▉` | **99%** | Complete the remaining branch-tree/source-pin review and close any unresolved legacy implementation/evidence provenance gaps. |
| G4 | R3 — Build-repository roadmap, requirements and global architecture | `PARTIAL — percentage not established` | **PARTIAL** | Finish cross-source reconciliation of current Phase 2/3 scope, roadmap variants, gates, owner decisions, and the explicit E1–E7/five-system Phase 3 traceability gap. |
| G5 | R4 — E1–E7 engine specifications, research, decisions and PoCs | `PARTIAL — percentage not established` | **PARTIAL** | Finish the remaining engine-source and branch-evidence checks; ensure each engine item is traceable to its controlling specification/decision and that PoC, authored-test, executed-test and acceptance evidence remain distinct. |
| G6 | R5 — Five shared systems and cross-boundary/integration records | `PARTIAL — percentage not established` | **PARTIAL** | Complete remaining source and cross-boundary reconciliation for Document Core, Command & History, Persistence, Page Flow and PDF & Print; preserve the already-settled ownership boundaries and technical evidence gaps. |
| G7 | R6 — Feature requests, reference-derived capabilities, UI/template, curriculum, PDF/print, migration and deferred packages | `PARTIAL — percentage not established` | **PARTIAL** | Finish the remaining feature/source omission sweep and reconcile each relevant package, deferred item, migration requirement and owner decision to its canonical inventory disposition. |
| G8 | R7 — Build-repository source, tests, workflows, branches, commits and implementation evidence | `PARTIAL — percentage not established` | **PARTIAL** | Continue the remaining non-E1 branch/commit semantic review and exact-source provenance checks. The completed bounded branch families and diagnostic classifications are not evidence that every remaining delta has been reviewed. |
| G9 | R8 — Duplicate, supersession, conflict, omission and phase-assignment reconciliation | `PARTIAL — percentage not established` | **PARTIAL** | Complete final semantic adjudication across the full inventory: duplicates, superseded records, unresolved conflicts, unexplained omissions and incorrect/unresolved phase relations. |
| G10 | R9 — Dual-repository and all-known-decision-record completeness verdict | `PARTIAL — percentage not established` | **PARTIAL** | Perform the final completeness check against both repositories and all known project decision records; issue the no-omission verdict only when the evidence supports it. |

### How to read these progress lines

- R0 = 91%, R1 = 99% and R2 = 99% are the latest explicit numerical values in the inventory. They are carried forward, not recalculated in Round 051.
- R3–R9 have documented substantive audit work but are marked PARTIAL. Their source does not provide defensible numerical percentages; no percentage is invented here.
- A PARTIAL group is **not** “لم يبدأ”. It means work/evidence exists, but the group's stated closure checks remain outstanding.
- The remaining tasks listed above are the outstanding work packages within Phase C. They are not a claim that every individual source or remaining item has already been enumerated.
- The 85% overall figure and 322 unique INV / 294 SRC identifiers remain the last recorded cumulative snapshot. They are not converted into a remaining-item count because the inventory does not establish a verified denominator linking that percentage to those totals.
- Phase C remains IN PROGRESS and its no-omission gate remains OPEN. Phase D is not authorized.


## Round 001 — Phase A: Source & workspace verification (2026-12-24)

- **Status: BLOCKED — Phase A is not complete.**
- **Scope performed:** Read-only verification of the repository, the two named branch refs, the preparation documents, and the functional audit source. No code, tests, CI, build, APK, or device operations were performed.
- **Repository:** `mmnmmn3232-stack/exam-editor-pro-build` (public repository; repository metadata retrieved successfully).
- **Working branch:** `docs/roadmap-preparation-package`; observed HEAD: `eb2fc8aaf7aa144f0251ac5e6aa04dc45c3c577f`.
- **Base branch:** `phase-2-engine-map`; observed HEAD: `aa840c9237ff3f835b831c472c9efaf474b9590e`.
- **Branch relationship:** The working branch head's commit history shows the methodology commit and progress-log initialization commit above the observed base-branch head. No merge or base-branch mutation was performed.
- **Fetch boundary:** The GitHub connection was used to query the live remote branch refs and repository tree read-only. This environment did not expose a local Git working copy or a Git `fetch` operation; therefore a local `git fetch` was not executed and no claim is made that local remote-tracking refs were updated.
- **Preparation methodology:** `docs/roadmap-preparation/NOON_ROADMAP_PREPARATION.md`; blob SHA `8d60c13f260fc53ca032660fd59e968f7aa42bbc`. Content retrieved and inspected. No modification made.
- **Progress record before this round:** blob SHA `ae57de9863faa94ab0a2db75362953fbf95e5438`. Existing Round 000 and initial status were preserved.
- **Functional governing source:** `docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md`; blob SHA `9b03b6507059254298ce3b4666e7192ed2a541d5`; retrieved content length 1,283,930 bytes. Full content was retrieved; document structure and beginning/end were inspected.
- **Architectural governing source:** `NOON_MASTER_ARCHITECTURE_V5_INDEPENDENT_SOURCE.md` — **NOT FOUND** in the complete recursive Git tree of either the working branch or the base branch. The repository tree was checked without changing either branch. No SHA or version can be recorded for this source.
- **Source Register (Round 001):**

| Source | Expected authority | Location on working branch | Blob SHA | Verification |
|---|---|---|---|---|
| NOON_MASTER_ARCHITECTURE_V5_INDEPENDENT_SOURCE.md | Governing architectural source | Not present in the complete branch tree | Unavailable | Blocker — source missing |
| PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md | Governing functional source | `docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` | `9b03b6507059254298ce3b4666e7192ed2a541d5` | Retrieved; content inspected |
| NOON_ROADMAP_PREPARATION.md | Immutable preparation methodology | `docs/roadmap-preparation/NOON_ROADMAP_PREPARATION.md` | `8d60c13f260fc53ca032660fd59e968f7aa42bbc` | Retrieved; no edits |
| NOON_ROADMAP_PREPARATION_PROGRESS.md | Operational progress record | `docs/roadmap-preparation/NOON_ROADMAP_PREPARATION_PROGRESS.md` | `ae57de9863faa94ab0a2db75362953fbf95e5438` (before this round) | Retrieved; historical entries preserved |

- **Evidence boundary:** The absence finding is based on recursive tree inspection of both named branch heads; it does not establish whether the architectural source exists in another repository or an unreferenced location.
- **Unresolved blocker:** The controlling architectural source is unavailable on both inspected branches. Phase A cannot pass its source verification/read requirement without the exact authoritative file.
- **Gate assessment:** **BLOCKED**. Do not begin Phase B.
- **User decision required:** Provide/identify the authoritative V5 source and its intended repository path/ref, or authorize another explicit source location to inspect. Also, if a literal local Git fetch is required, provide an approved environment/route where that operation can be performed.
- **Next permitted action:** After the missing source is made available, verify its exact identity, SHA and complete content, reconcile the source register, then present Phase A for review. No Phase B work is authorized by this round.


## Round 002 — Correction to Round 001 architectural-source location (2026-12-24)

- **Purpose:** Correct the scope of the architectural-source availability finding without deleting or rewriting the historical Round 001 record.
- **New evidence supplied:** The user identified the authoritative source location as `docs/architecture/NOON_MASTER_ARCHITECTURE_V5_INDEPENDENT_SOURCE.md` on branch `fix/v5-master-architecture-review` in this same repository.
- **Verified source identity:** The file was retrieved from that exact branch and path. Blob SHA: `cabce9176060b4799c65f2238844fc544d2251cb`. Retrieved UTF-8 content length: 288,059 characters.
- **Correction to Round 001:** The statement that the source was not found is valid only for the two branch trees inspected in Round 001 (`docs/roadmap-preparation-package` and `phase-2-engine-map`). It must not be generalized to the repository as a whole. The source exists on the separately identified review branch.
- **Revised Source Register entry:** `NOON_MASTER_ARCHITECTURE_V5_INDEPENDENT_SOURCE.md` — `fix/v5-master-architecture-review:docs/architecture/NOON_MASTER_ARCHITECTURE_V5_INDEPENDENT_SOURCE.md` — blob SHA `cabce9176060b4799c65f2238844fc544d2251cb` — identity and content retrieval verified; complete content review and applicability to Phase A remain pending.
- **Unchanged boundaries:** No branch was merged or modified other than this progress-log update; the base branch and methodology file remain untouched. No code, tests, CI, build, APK, or device work was performed.
- **Gate assessment:** **BLOCKED — Phase A is not yet complete.** The architectural source has now been located and retrieved, but the required complete review and final source-register reconciliation must be completed before presenting Phase A for approval. Phase B remains unauthorized.
- **Next permitted action:** Complete the V5 content review within Phase A, reconcile the source register and evidence limits, then present the Phase A result for user review.


## Round 003 — Phase A: Governing-source verification completed (2026-12-24)

- **Status: PASS WITH DOCUMENTED EXCEPTION — submitted for user gate review.** Phase A source identity and content-access requirements are satisfied. The only exception is that a literal local `git fetch` could not be run because this environment has no local Git working copy; live remote branch refs were queried read-only through GitHub and the exact branch/file objects were fetched directly.
- **Repository:** `mmnmmn3232-stack/exam-editor-pro-build`.
- **Working branch:** `docs/roadmap-preparation-package`; current observed head after this progress update: `a647492ac87086d0d1eff15823310ee483b786ff`.
- **Base branch:** `phase-2-engine-map`; observed head: `aa840c9237ff3f835b831c472c9efaf474b9590e`. No base-branch change or merge was performed.
- **Architecture source branch:** `fix/v5-master-architecture-review`; observed head: `8702f784c2b143f229979b432f995c4e0781d4de`.
- **Governing architectural source:** `docs/architecture/NOON_MASTER_ARCHITECTURE_V5_INDEPENDENT_SOURCE.md` on `fix/v5-master-architecture-review`; blob SHA `cabce9176060b4799c65f2238844fc544d2251cb`; complete UTF-8 content retrieved (4,299 lines; 288,059 characters). File identity, start/end content, and full section structure were checked. Its own authority statement describes it as the intended repository-wide governing reference, while its final status explicitly says the entire master architecture remains pending final user approval; proposed decisions must not be represented as already approved, and the document does not authorize implementation.
- **Governing functional source:** `docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md`; blob SHA `9b03b6507059254298ce3b4666e7192ed2a541d5`; complete UTF-8 content retrieved (10,941 lines; 1,283,930 characters). The blob SHA and content length were independently confirmed on both `phase-2-engine-map` and `docs/roadmap-preparation-package`. Its opening status distinguishes E1–E4 READY specification baselines, E5–E7 CLOSED functional/specification audits, and five bounded shared-system audits CLOSED from implementation, conformance, runtime evidence, and production acceptance, which remain separate.
- **Immutable methodology:** `docs/roadmap-preparation/NOON_ROADMAP_PREPARATION.md` on `docs/roadmap-preparation-package`; blob SHA `8d60c13f260fc53ca032660fd59e968f7aa42bbc`; complete UTF-8 content retrieved (920 lines; 37,655 characters). It remains unchanged.
- **Progress record before Round 003:** blob SHA `86484875551b23afe88b105c6228c2470643bc06`; Round 000–002 preserved.
- **Source Register — Phase A:**

| Source | Authoritative ref/path | Blob SHA | Verified identity/content |
|---|---|---|---|
| Architectural governing source | `fix/v5-master-architecture-review:docs/architecture/NOON_MASTER_ARCHITECTURE_V5_INDEPENDENT_SOURCE.md` | `cabce9176060b4799c65f2238844fc544d2251cb` | Full content retrieved; 4,299 lines / 288,059 characters |
| Functional governing source | `phase-2-engine-map:docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` (same blob independently confirmed on working branch) | `9b03b6507059254298ce3b4666e7192ed2a541d5` | Full content retrieved; 10,941 lines / 1,283,930 characters |
| Immutable methodology | `docs/roadmap-preparation-package:docs/roadmap-preparation/NOON_ROADMAP_PREPARATION.md` | `8d60c13f260fc53ca032660fd59e968f7aa42bbc` | Full content retrieved; 920 lines / 37,655 characters; unchanged |
| Progress record | `docs/roadmap-preparation-package:docs/roadmap-preparation/NOON_ROADMAP_PREPARATION_PROGRESS.md` | `86484875551b23afe88b105c6228c2470643bc06` (before Round 003) | Prior rounds preserved; updated in this round |

- **Evidence boundaries and exceptions:** GitHub live branch refs and file contents were queried read-only. This is not a local `git fetch`; no local remote-tracking refs were updated. No claim is made that local Fetch occurred. The architecture document's pending-final-approval status is recorded as a source authority boundary, not adjudicated in Phase A. No architectural/functional reconciliation or roadmap analysis was performed; those belong to Phase B.
- **Scope compliance:** No code, tests, CI, build, APK, device, merge, branch switch, base-branch mutation, or methodology edit occurred. Only this progress record is updated by the current round.
- **Gate assessment:** **PASS WITH DOCUMENTED EXCEPTION — Phase A submitted for user review.** The two governing references are located, their identities and SHAs are established, and their complete content is retrievable. The environment limitation on local Git Fetch is explicit and bounded.
- **User decision required:** Review and accept the Phase A Source Register and its documented Fetch exception. Phase B remains blocked until explicit approval.
- **Next permitted action:** Await the user's Phase A gate decision. Do not begin Phase B before approval.


## Round 004 — User authority clarification and Phase B continuation (2026-12-24)

- **User direction:** The user confirmed that V5 is approved by them. It may contain an individual decision that needs correction; if such a decision is encountered, work must stop at that point and the issue must be presented to the user before any resolution or modification. The user explicitly prohibited repeating a full review of V5.
- **Operational interpretation:** The instruction to “continue from the stop point” is treated as authorization to proceed beyond the Round 003 Phase A gate and begin Phase B. This does not mean a local Git Fetch occurred. The Round 003 environment exception remains accurately recorded: no local Git working copy was available, while the live remote refs and exact file contents were queried through GitHub.
- **V5 authority status:** User-approved. The approval is a user decision external to the V5 file's previously recorded pending-approval wording; the source file itself is not edited. V5 remains the controlling architectural reference. No proposal or decision within it is to be silently rewritten.
- **V5 handling constraint for Phase B:** Do not repeat a comprehensive review of V5. Use it as the approved architecture while performing the reference analysis required by the methodology. If a specific decision appears internally inconsistent, conflicts with another controlling fact, or otherwise demonstrably requires correction, pause the affected analysis and report the exact decision, source location, evidence, impact, and proposed correction. Do not change V5 or decide the correction without the user's direction.
- **Phase A gate:** Approved for continuation, with the documented local-Fetch environment exception retained. No statement is made that local Fetch was executed.
- **Phase B authorization:** Begin the Architecture & Functional Reference Analysis within the approved methodology and the constraints above. Do not proceed to Phase C until Phase B is complete and its gate is presented for user review.
- **Scope unchanged:** No roadmap construction or final phase distribution; no implementation, code, tests, CI, build, APK, device operations, branch merge, base-branch change, or methodology edit.
- **Next permitted action:** Conduct Phase B analysis using the approved V5 reference and the functional audit register. Stop and consult the user immediately if a specific V5 decision requiring correction is identified.


## Round 005 — Phase B initial authority checkpoint (2026-12-24)

- **Scope performed:** Began the Phase B reference analysis using the exact governing-source refs recorded in Round 003. This was a bounded initial checkpoint, not a comprehensive re-review of V5. No Phase C work was performed.
- **Sources re-identified:**
  - V5: `fix/v5-master-architecture-review:docs/architecture/NOON_MASTER_ARCHITECTURE_V5_INDEPENDENT_SOURCE.md`; blob SHA `cabce9176060b4799c65f2238844fc544d2251cb`.
  - Functional audit register: `phase-2-engine-map:docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md`; blob SHA `9b03b6507059254298ce3b4666e7192ed2a541d5`.
- **Verified functional baseline:** The functional register identifies E1–E4 as READY specification baselines, E5–E7 as CLOSED functional/specification audits, and all five shared-system bounded audits as CLOSED. It explicitly separates those states from implementation, technical conformance, runtime evidence and production acceptance. Its owner-approved classification defines exactly seven engines and five shared systems; Page Flow is one of the five shared systems, not an eighth engine.
- **Initial cross-reference check:** V5's seven-engine/five-shared-system structure matches the owner-approved classification in functional-register §18. The functional register's audit status distinctions do not, by themselves, contradict V5's architecture ownership model; they describe audit/implementation maturity separately.
- **Issue requiring user direction — approval-status wording, not yet a substantive architectural correction:** V5 still contains explicit pending-final-approval wording in §2 heading (line 46), §23.1 and its concluding paragraph (lines 3698–3739), Appendix G.1 decision statuses and status note (lines 4145–4170), and Appendix H.3 (lines 4277 onward). The user has now explicitly stated that V5 is approved. The file's status wording therefore conflicts with the user's current approval, even though the architecture document's substantive structure may still be used as approved by the user.
- **Evidence boundary:** This is a verified document-status/provenance inconsistency. It is not yet evidence that any specific technical or architectural decision is wrong. No decision was silently changed, and no edit was made to V5.
- **Stop rule applied:** Phase B is paused at this point. No further reconciliation or downstream inference will be made until the user determines how the V5 approval-status wording should be treated.
- **User decision required:** Should the explicit approval you gave in this conversation supersede the stale pending-approval wording without editing V5, or do you want a narrowly scoped documentation correction to V5's approval-status labels/notes? No V5 edit will be made without your direction.
- **Gate assessment:** **PAUSED — user direction required.** Phase B is not complete; Phase C remains blocked.
- **Scope compliance:** No code, tests, CI, build, APK, device work, branch merge, base-branch change, or methodology edit. V5 was not modified.


## Round 006 — User clarification: V5 approval-status wording is historical (2026-12-24)

- **User direction:** Do not edit V5 now. Any statement or label inside V5 saying that V5/the architecture/its decisions are not approved, pending approval, or awaiting final approval must be treated as historical wording only, not as the current approval state.
- **Controlling approval status:** V5 is approved by the user. The user's explicit approval in this conversation supersedes the stale pending/not-approved wording retained inside the historical document text for purposes of this preparation workflow.
- **Document handling:** V5 remains unchanged. Do not edit, reformat, relabel, or otherwise alter V5 to reconcile its historical wording unless the user separately authorizes such an edit.
- **Round 005 disposition:** The approval-status wording issue is resolved by this instruction; it is not a substantive architectural defect and does not require a V5 correction. The earlier pause is lifted for this issue only.
- **Phase B continuation:** Resume the Architecture & Functional Reference Analysis from the Round 005 checkpoint. Do not repeat a comprehensive V5 review. Continue the remaining analysis required by the approved methodology, using V5 as the user-approved architecture and the functional audit register for functional maturity/evidence boundaries. If a different, specific decision is found to require correction, stop and present it to the user before proceeding or changing anything.
- **Gate:** Phase B is IN PROGRESS, not complete. Phase C remains blocked until the Phase B analysis and its gate are complete and presented for user review.
- **Scope compliance:** No V5 edit, methodology edit, code/test/CI/build/APK/device work, branch merge, or base-branch mutation.


## Round 007 — Phase B: Architecture & Functional Reference Analysis (2026-12-24)

- **Stage disposition:** COMPLETE — PASS WITH DOCUMENTED OPEN CARRY-FORWARDS. The result is presented for user gate review; Phase C has not started and is not authorized.
- **Controlling sources revalidated:**
  - V5: `fix/v5-master-architecture-review:docs/architecture/NOON_MASTER_ARCHITECTURE_V5_INDEPENDENT_SOURCE.md`; blob SHA `cabce9176060b4799c65f2238844fc544d2251cb`.
  - Functional audit register: `phase-2-engine-map:docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md`; blob SHA `9b03b6507059254298ce3b4666e7192ed2a541d5`.
  - Preparation methodology: `docs/roadmap-preparation/NOON_ROADMAP_PREPARATION.md`; blob SHA remains `8d60c13f260fc53ca032660fd59e968f7aa42bbc` and was not modified.
- **User authority applied:** V5 is approved. Per Rounds 004 and 006, any V5 wording stating pending/not approved is historical only. V5 was not edited. Explicitly open technical/design items inside V5 and the functional register remain open; the approval wording instruction does not fabricate their missing technical decisions or evidence.- **Architecture crosswalk:** Confirmed four logical layers (Presentation, Application, Domain, Infrastructure), Composition Root outside the layers, four features (Home, Exam Management, Editor, Settings), seven engines (E1–E7), and five shared systems (Document Core, Command & History, Persistence, Page Flow, PDF & Print). The two Shared Presentation Foundations remain Presentation responsibilities, not extra engines/systems.- **Engine maturity reconciliation:** Current controlling status is E1–E4 READY as accepted specification baselines; E5–E7 CLOSED at functional/specification-audit level. For all seven engines, implementation, integration, executed tests/CI and Android/PDF/print acceptance remain separate evidence gates. Specific open items are captured in the analysis artifact.- **Shared-system maturity reconciliation:** Bounded audits are closed for all five systems, but technical states remain distinct: Document Core OPEN / L1-L2 NOT MET; Command & History PHASE HOLD with IG-01…IG-08 open; Persistence production conformance not established; Page Flow L1 PARTIAL/L2 NOT MET with PF-CF-01…09 open and PF-E6 provisional; PDF & Print L1 PARTIAL/L2 NOT MET and NOT READY / NOT ACCEPTED.- **Dependency/ownership crosswalk:** Confirmed Core as sole final candidate-admission authority; engines retain domain validation; Command & History coordinates logical mutation/history; Persistence owns exact admitted-candidate durable commit and outer backup container; E6 owns asset identity/lifecycle; Page Flow owns derived pagination/reflow; PDF & Print owns output composition and acceptance.
- **History-ordering ambiguity investigated:** V5's session-scoped History commitment and its separate durable post-commit History Publication are explicitly distinguished in V5 §12.3. The functional register's owner-approved policy and §18.3 corroborate this. The apparent ordering difference is not a demonstrated conflict and does not require a V5 correction.
- **Historical status handling:** Earlier E1–E4 status labels are superseded by functional-register §54; E7 by §55; E5 by §8.0/§8.14.9; E6 by §9.11; shared systems by §18.1. These are internal supersession rules, not active conflicts.
- **Correction stop-rule result:** No specific substantive V5 architectural decision requiring correction was established within this bounded cross-reference. This is not a comprehensive V5 re-review or proof of implementation conformance. Any different specific decision found later to require correction must still be presented to the user before action.
- **Output artifact created:** `docs/roadmap-preparation/ARCHITECTURE_FUNCTIONAL_REFERENCE_ANALYSIS.md`; content blob SHA `d9048508fa974769e773b4b4be48e59be73729a0`. It contains the source register, layer/feature/engine/system crosswalk, current maturity/evidence classifications, dependency/ownership map, historical wording/supersession treatment, open carry-forwards, supporting-source needs and Phase B gate assessment.
- **Supporting-source needs recorded:** Specialist cross-boundary ledger, three-level audit plan, Document Core definition/adjudication records, Command & History/Persistence/Page Flow/PDF & Print execution plans, E6 source research and E2 research are identified for targeted later use where detailed traceability or evidence is required. Their contents were not inferred from filenames.
- **Gate:** **PHASE B COMPLETE — PASS WITH DOCUMENTED OPEN CARRY-FORWARDS; AWAITING USER REVIEW.** Phase C remains blocked until explicit user approval.
- **Scope compliance:** No V5 edit, functional-register edit, methodology edit, roadmap construction, phase distribution, code/test/CI/build/APK/device work, merge, or base-branch mutation.


## Round 008 — User approval of Phase B and opening Phase C (2026-12-24)

- **User decision:** The user explicitly approved the Phase B Architecture & Functional Reference Analysis presented in Round 007.
- **Phase B gate:** APPROVED. The documented result remains PASS WITH DOCUMENTED OPEN CARRY-FORWARDS; approval accepts the analysis and does not close the underlying technical/evidence gaps.
- **Phase C authorization:** OPENED / IN PROGRESS under the approved methodology. No authorization is implied for Phase D or later stages.
- **Phase C required work:** Read the existing Phase 2 and Phase 3 roadmap/scope sources; extract all work items, entry/exit/acceptance gates, decisions and constraints; identify duplicates, overlaps and gaps; record completed, blocked and unresolved items; preserve source history without treating old phase ordering as binding; cite exact source path and location; verify claimed implementation status against available evidence using the five methodology states.
- **Initial controlling scope sources identified for inspection:**
  - `docs/architecture/PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md` on `phase-2-engine-map`, blob SHA `561d3886b851bf27df75300a8cf23fc81b6f763a`.
  - `docs/architecture/PHASE-3_EXECUTION_ROADMAP.md` on `phase-2-engine-map`, blob SHA `2a0729819c912e8411d0473b2c5a0de59b67e438`.
  - `docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md` on `phase-2-engine-map`, blob SHA `72104d7db78a3a85293ac8401b9063de4c817ab8`.
  - `docs/architecture/PHASE-2_3_COMPREHENSIVE_DECISION_FEATURE_INVENTORY.md` on `phase-2-engine-map`, blob SHA `bd77d0f13f2d37a63444d23ced0c84528b096ec6`; this source labels itself OPEN / inventory in progress and explicitly requires both repositories, so its completeness cannot be presumed.
- **Important source caveat:** The four sources above are an initial verified set, not yet a declaration that all historical Phase 2/3 scope sources have been found. Phase C must identify additional authoritative or supporting scope records and the inventory's stated legacy-repository coverage requirement before claiming completeness.
- **Phase C status:** IN PROGRESS. No extraction artifact is declared complete yet. Phase D remains blocked.
- **Scope compliance:** No V5, functional register, methodology, code, tests, CI, build, APK, device, merge, or base-branch changes. No final roadmap or phase redistribution was created.


## Round 009 — Phase C initial roadmap-source extraction (2026-12-24)

- **Stage status:** C remains IN PROGRESS. The working output is not a completed Phase C gate; Phase D remains blocked.
- **Output created:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md`. Current blob SHA after evidence qualification: `ef070263bcde7793624ff59b663f8323a9f14def`.
- **Build baseline:** current `phase-2-engine-map` branch head verified as `aa840c9237ff3f835b831c472c9efaf474b9590e`, dated 2026-12-23. The principal Phase 2/Phase 3 roadmap documents were fetched from that branch; their latest path commits are 2026-11-30 through 2026-12-03, so they predate the current branch head.
- **Primary roadmap extraction:** read the full 205-line Phase 2 schedule and 236-line current Build Phase 3 roadmap; reviewed the Phase 2 progress audit's baseline, closure checklist, source-audit updates and latest status; reviewed the 1,519-line three-level/cross-boundary audit plan and the 419-line future-compatibility matrix for phase boundaries and carry-forwards.
- **Phase 2 baseline retained:** minimum real integrated E1 implementation and acceptance in Phase 2; E2–E7 research/specification/contracts/PoCs/technology evidence in Phase 2, with full production implementation assigned to Phase 3; five shared systems and PDF & Print preparation/architecture in Phase 2; Remote Release & Update Gate as a hard pre-public-APK prerequisite; Legacy Checkpoint Level 1; three teacher-feature architecture preparations; eight YouTube Source 01 architecture preparations; mandatory E3/E5 technology gates; and future-compatibility foundations.
- **Phase 3 scope extracted:** remaining full engine implementation scope inherited from the approved baseline; Legacy Checkpoint Level 2 parity/teacher acceptance; three teacher features; eight YouTube Source 01 packages; Source 02 table/column/matching workflows; Source 03 common editing controls/page workflow; License Center/commercialization; and the separately held GRADING_AND_MULTI_PAGE_TOTAL package. Phase 3 remains a closed planning document and is not opened by this stage.
- **Status evidence reconciled:** Phase 2 remains OPEN. The three-level/cross-boundary audit is COMPLETE at audit/planning scope (R7B), but that does not close Phase 2 or any technical system. The five-system architecture reconciliation is complete as a bounded audit, while all five technical dispositions remain open/partial. The future-compatibility matrix is initial/authored with owner review and contract traceability still open.
- **Implementation snapshot:** used the 2026-11-30 source-audit findings as bounded evidence for E1–E7 and shared systems, explicitly marked stale pending current-head refresh. No fresh full code audit was performed. The 12-item grade-grid branch was separately checked: PR #2 remains OPEN/DRAFT/UNMERGED; three recorded exact-commit CI runs were fetched and confirmed success; this is not current-main or handset acceptance.
- **Supersession/conflict findings recorded:** Phase 2.5 abolished; 7–10-day License Center estimate withdrawn; old Q14/Q21 replacement wording superseded by the 2026-11-26 owner-approved 12-item grade-grid matrix; JSME excluded from current E5 release-one; Legacy Checkpoint L1/L2 distinguished from engine/shared-system L1/L2/L3; phase mapping separated from functional maturity levels; Phase 2 Progress Audit's pointer to the three-level audit remains stale after the separate plan reached R7B closure.
- **Traceability gap:** the current Build Phase 3 roadmap does not enumerate full E1–E7 and five-system production responsibilities as distinct workstreams, although the owner-approved Phase 2 baseline assigns full E2–E7 production implementation to Phase 3. This is retained as a cross-reference gap, not interpreted as scope exclusion.
- **Cumulative inventory limitation:** the dual-repository Comprehensive Decision & Feature Inventory remains OPEN; latest Round 55 (2026-12-03) reports 322 INV records, 294 SRC identifiers and 85% overall progress. Its older §7.2/§10 roll-up counts are stale. R0/R1/R2 remain IN PROGRESS and R3–R9 PARTIAL; source/branch/issue/PR omission review is not closed.
- **Current owner sequencing instruction preserved:** the user's later 2026-12-15 direction to prioritize UI work first, then return to the seven engines and five shared systems, is noted as a current execution-priority constraint. This round does not silently convert it into a revised formal Phase 2/Phase 3 allocation.
- **Remaining Stage C work:** complete the dual-repository source/branch/issue/PR coverage crosswalk; refresh implementation-state evidence against the relevant current source head(s); reconcile the explicit E1–E7/shared-system Phase 3 execution trace; and verify no existing Phase 2/Phase 3 requirement has been omitted. Only then can the Phase C gate be presented.
- **Scope compliance:** no Phase 2/Phase 3 source roadmap, V5, functional register or methodology was edited. No final roadmap/phase distribution, code, tests, CI, build, APK, device, schema/API, migration, merge or production change was performed.


## Round 010 — Current branch census and unapproved roadmap-candidate reconciliation (2026-12-24)

- **Stage status:** C remains IN PROGRESS. No Stage C gate is declared complete; Phase D remains blocked.
- **Output addendum:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` updated; blob SHA `9ab6321fd5324461f12f997152bcb9ea667e6ee8`.
- **Current branch census:** Build repository returned 101 branches (100 on first API page, 1 on second); Legacy repository returned 35 branches. The Comprehensive Inventory's latest Round 55 did not perform a full current Build branch census. Its R0–R9 workstreams remain open/partial, so Stage C source completeness is not established.
- **New relevant candidate located:** branch `docs/noon-dependency-priority-matrix-v0.3`, file `docs/architecture/NOON_PHASE_2_TO_4_COMPREHENSIVE_EXECUTION_ROADMAP.md`, blob `cfbdb81fb72c0b5fad41e24df8d9c7a1ba39edb5`, branch commit `d55eb7ce03ce9c3b69510792cc3bd91ed30f81a7` (2026-12-24 17:34 UTC). Its own header labels it cumulative V0.3 draft — NOT APPROVED. It is recorded as a proposal candidate only, not a governing roadmap or approved phase allocation.
- **Draft conflicts recorded:** its §6.2 says Legacy Feature Parity is cancelled, conflicting with the current Build Phase 3 roadmap's Legacy Checkpoint Level 2; its V5 source pin differs from the user-designated V5 source; it retains internal V4.9 pending-approval wording; and it proposes Phase 4 integration and limiting further source inventory. None is adopted. The Legacy Feature Parity cancellation is an unresolved owner-level scope conflict because no approval evidence was established in this extraction.
- **Phase 3 branch variants reconciled:** current `phase-2-engine-map` roadmap blob `2a0729819c912e8411d0473b2c5a0de59b67e438` is distinct from the older 236-line variant on `g3-closeout-work-2026-12-01` / `exception/document-core-g3-unblock-2026-12-02` (blob `f780fa2a2b4250653e2c7bfd6b74eda3b85aba62`) and the older 283-line full-workstream variant on `feature/purple-template-programmatic` / `release/initial-exam-ready-2026-12-03` (blob `53bedbf6406302a4fa174cde322acffeb730f389`). The older variants retain Phase 2.5/monetization entry gates and are historical; the 283-line version contains explicit E1–E7/shared/PDF workstreams not enumerated in the current canonical Build Phase 3 roadmap.
- **Additional traceability gap:** the current Phase 3 roadmap's absence of explicit E1–E7 and five-system production workstreams is confirmed against the older variant and the Phase 2 owner-approved baseline. This is not treated as scope removal; the explicit execution crosswalk remains open.
- **No authority changes:** the unapproved V0.3 draft does not supersede V5, the functional audit register, the current Build Phase 2/Phase 3 records or the approved A–J methodology. Phase 4 is not approved. No original source document was edited.
- **Next bounded Stage C work:** continue the current two-repository branch/source census only to the extent needed to identify unreviewed Phase 2/Phase 3 scope-bearing deltas; reconcile the Legacy Feature Parity conflict and current Phase 3 workstream crosswalk; refresh relevant current-head implementation evidence before the final Stage C gate. Do not start Stage D.
- **Scope compliance:** documentation-only updates to the Stage C working extraction and the single progress log. No V5, functional register, Phase 2/Phase 3 source roadmap, methodology, code, tests, CI, build, APK, device, schema/API, migration, merge or production change.


## Round 011 — Stage C source-location index and methodology cross-check (2026-12-24)

- **Stage status:** C remains IN PROGRESS; no Stage C gate or Stage D authorization is claimed.
- **Methodology re-read:** exact Phase C requirements were re-fetched from `NOON_ROADMAP_PREPARATION.md` lines 193–218. They require all Phase 2/3 work, gates/decisions/constraints, duplicates/overlaps/gaps, completed/stopped/unresolved status, exact source location, and evidence-based implementation-state classification. The output name is `Existing Phase Scope Extraction`; the gate is no omitted requirement with source and evidence-backed state.
- **Source-location index added:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` now includes exact line ranges for the Phase 2 schedule, Phase 2 progress audit, current Phase 3 roadmap, three-level audit, future-compatibility matrix, comprehensive inventory, grade-grid matrix, Legacy historical variants and unapproved V0.3 candidate. Current blob SHA: `f1981a50ba421a115891fba84d55edf06d24288c`.
- **Methodology guardrail:** the five implementation-state classifications are used as required; old source-audit observations are explicitly dated and not promoted to current-head facts. The source-location index points to the detailed acceptance records without duplicating them or elevating historical/unapproved documents.
- **Unapproved V0.3 branch check:** GitHub pull-request query returned no PR for `docs/noon-dependency-priority-matrix-v0.3`. Its comprehensive roadmap remains an isolated, explicitly NOT APPROVED draft. Its proposed cancellation of Legacy Feature Parity remains unadopted and conflicts with the current Build Phase 3 roadmap.
- **Current limitation:** although all currently identified approved Phase 2/Phase 3 roadmap sections have been extracted and indexed, the dual-repository inventory/source-omission work remains open (Round 55 says 85% overall; current branch census is 101 Build / 35 Legacy). The no-omission gate cannot yet be certified from the current evidence set.
- **Next bounded Stage C action:** continue source-coverage reconciliation only for additional Phase 2/Phase 3 scope-bearing records, and refresh implementation status where later branch evidence materially changes the dated 2026-11-30 snapshot. Preserve the unresolved Legacy Feature Parity decision for the final Stage C gate; do not adopt the unapproved V0.3 proposal or start Phase D.
- **Scope compliance:** no source roadmap, V5, functional register or methodology was modified; no Phase 4 approval, final roadmap, phase redistribution, code, tests, CI, build, APK, device, schema/API, migration, merge or production change occurred.


## Round 012 — Legacy Feature Parity approval-status check (2026-12-24)

- **Stage status:** C remains IN PROGRESS; no Phase C gate is declared complete.
- **Question checked:** whether the unapproved V0.3 draft's statement cancelling Legacy Feature Parity has an explicit prior Project Owner approval that would supersede the current Build Phase 3 roadmap's Level 2 parity/teacher-acceptance workstream.
- **Retrieval result:** no explicit approval to cancel Legacy Feature Parity was found in the retrieved prior user-conversation context. The retrieved 2026-12-14 approval concerned the Route Snapshotting rollback/production fix, not Phase 3 or Legacy Feature Parity.
- **Disposition:** the V0.3 cancellation remains unapproved and does not supersede the current Build Phase 3 roadmap. Legacy Checkpoint Level 2 remains part of the extracted current Phase 3 scope unless the Project Owner explicitly changes it. This is a bounded retrieval result, not proof about all possible historical sources.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md`; current blob SHA `5277b93317458fdfbc5fc8d1679758d50caefbf2`.
- **Scope compliance:** no source roadmap was edited; no phase allocation, Phase 3 opening, code, tests, CI, build, APK, device, schema/API, migration, merge or production change occurred.


## Round 013 — Phase 2 closure and shared-system corroboration (2026-12-24)

- **Stage status:** C remains IN PROGRESS; no Stage C gate or Phase D authorization is claimed.
- **Additional supporting sources inspected:**
  - `PHASE-2_FINAL_CLOSURE_REVIEW.md`, blob `920c3f188407ae650f25d08bd9207f04c66d465f`: §9–10 explicitly state Phase 2 NOT CLOSED and Phase 3 NOT STARTED / DEFERRED; 2026-11-24 addendum repeats Remote Release & Update Gate and owner-approved Phase 2 scope.
  - `PHASE-2_FIVE_SHARED_SYSTEMS_ARCHITECTURE_RECONCILIATION.md`, blob `0354b730e442b56075f0b21278830640ce0f3e8a`: §6 and §13.4–13.7 corroborate bounded architecture-audit closure, CF-01…CF-12 and the no-execution boundary; technical system states remain open/partial.
  - `PHASE-2_OWNERSHIP_AND_ARCHITECTURE_AUDIT_CLOSURE_RECORD.md`, blob `65917a8e888276ba0915380629586b1e270ae9fa`: G2 is closed only for ownership/architecture audit; it does not close Phase 2 or authorize implementation/Phase 3.
- **Extraction updated:** added exact source locations and the distinction between G2 closure, five-system architecture reconciliation, bounded functional audit closure and full Phase 2 closure. Current extraction blob SHA `52c811a5da7ebd1ef3e9422ba574b47310f3d9d5`.
- **Disposition unchanged:** Phase 2 remains OPEN; Phase 3 remains a closed planning document and has not been opened. The current Build Phase 3 workstream traceability gap and all technical carry-forwards remain visible.
- **Next bounded Stage C action:** continue checking whether any additional approved Phase 2/Phase 3 scope-bearing source records or later evidence materially change the extracted scope/status; then revalidate the extraction's no-omission gate. Do not begin Phase D.
- **Scope compliance:** supporting records were read-only; no source roadmap, V5, functional register or methodology was modified. No code, tests, CI, build, APK, device, schema/API, migration, merge or production change occurred.


## Round 014 — Test/Exam creation-flow supersession and Issue #26 identity (2026-12-24)

- **Stage status:** C remains IN PROGRESS; no Phase C gate or Stage D authorization is claimed.
- **Supersession found:** current Phase 3 roadmap §10.3 (PDF filename only) is superseded by owner-confirmed Unified Functional Audit Register §10.1 (lines 3930–3974) and inventory INV-NEW-097. The controlling creation flow is Test/Exam → grade → grade-filtered subject → month/year or semester/academic year → unique name; editable project and exported PDF are separate deliverables.
- **Implementation evidence checked:** frozen baseline branch `feature/purple-template-programmatic` exact HEAD `217a9cb4169d6d64522e8ecfdbcd16417408a039`; source `lib/features/exams/exam_home_page.dart` blob `96ac3d113b2e975f2dd6fcf071e13aff91fab50d`, lines 73–100 and 257–465, implements Test/Exam selection, grade-filtered subject, period/year and structured document metadata. Exact-head Run #1967 / ID `49396762311` was fetched and confirmed completed-success on the same SHA. Classification: PARTIALLY IMPLEMENTED; full §10.1 deletion retention/permanent deletion/PDF-independence lifecycle is not established by this source excerpt.
- **Pending grade-range conflict:** owner-confirmed Unified Register §10.1.2 says first primary through third secondary; Build Issue #26 and the frozen source code limit initial grades to basic 1–9. The issue is owner-authored, OPEN, last updated 2026-12-05, no comments. Retrieved prior user context did not locate explicit approval for narrowing §10.1; the 2026-12-14 release-baseline instruction listed only home-page images and carrying over the current fix as missing items, not a grade-range change. Keep §10.1 as current controlling scope; grade-range discrepancy is PENDING DECISION.
- **Issue identity corrected:** Legacy repository Issue #26 is the old Gate A–D roadmap tracker; Build repository Issue #26 is a separate question-editor/home-layout and Test/Exam creation task. Both are OPEN with zero comments. Do not conflate them.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md`; current blob SHA `e78d87b0147fab4c37f9cd26203bdf79d92fe341`. Added §4.6.1, conflicts C-09…C-11, implementation-state row, exact source index and Round 014 evidence.
- **Scope compliance:** no Phase 3 opening, grade-range change, source-roadmap edit, V5 edit, methodology edit, code/test/CI/build/APK/device change, schema/API, migration, merge or production change. CI run #1967 was read as existing evidence; no new run was started.


## Round 015 — Latest Phase 2/Phase 3 inventory crosswalk (2026-12-24)

- **Stage status:** C remains IN PROGRESS; the no-omission gate is not yet certified.
- **Inventory reconciliation:** the current Comprehensive Decision & Feature Inventory was parsed by unique INV identifier, retaining the latest row occurrence. It contains 322 unique INV IDs; 27 latest records explicitly retain Phase 2/Phase 3 or P2/P3 references.
- **Output update:** added all 27 latest phase-tagged record IDs with exact source row lines and short excerpts, plus carry-forward details for E1 coordinate/output contracts, E3 symbol catalogue/search, multi-page footer/continuation and precision acceptance, question-kind coverage, legacy media/parity evidence, protected-template provenance, E1 Workspace entry, remote release control and Phase 2 closure governance. Current extraction blob SHA `b22c4f3a49a3ff2b1a23f850b88caafc31a4ab46`.
- **Specific additions:** INV-OLD-035 (E3 symbol catalogue/search), INV-OLD-054 (multi-page footer/continuation labels), INV-OLD-062 (global precision thresholds), INV-OLD-151 (question-kind inventory), INV-OLD-138 (historical multi-image parity candidate), INV-OLD-165 (legacy XML/Java versus current protected PNG provenance), and INV-NEW-153 (owner-approved E1 Workspace entry; inventory says implementation not started).
- **Interpretation:** the 27-record crosswalk is a phase-tagged subset of the current inventory, not a claim that all 322 records are Phase 2/Phase 3. The complete dual-repository source inventory remains open; other records may be supplementary or require later phase classification.
- **Scope compliance:** no original inventory, roadmap, V5, functional register or methodology was edited. No implementation, code, tests, CI, build, APK, device, schema/API, migration, merge or production change occurred.


## Round 016 — Full Phase 2/Phase 3 inventory lineage crosswalk (2026-12-24)

- **Stage status:** C remains IN PROGRESS; no-omission gate is still not certified.
- **Expanded inventory pass:** parsed all 322 unique INV IDs and retained the first occurrence containing a Phase 2/Phase 3 or P2/P3 reference plus the latest occurrence for each ID. 101 unique inventory records have Phase 2/Phase 3 lineage somewhere in their history.
- **Output update:** added §15 with all 101 IDs, first phase-tagged source row, latest row and latest disposition excerpt. The table distinguishes independent scope from MATCH/provenance/consolidated/superseded/historical records to avoid double-counting. Current extraction blob SHA `21c847e9bd6116b92d83f4a8d386726c454e002d`.
- **New carry-forwards made explicit:** E3 symbol catalogue/search; multi-page footer/continuation labels; global precision/rounding thresholds; future PDF-point schema with frozen legacy v1; non-destructive legacy preservation; open question-kind inventory; E1 dedicated Workspace entry; legacy media/parity candidates; PDF current-baseline raster/editable payload distinction; and remote release control as a hard Phase 2 prerequisite.
- **Inventory limit remains:** 101 is the phase-lineage count in the current 322-record inventory, not a complete project scope count. Round 55 still reports 85% overall source/inventory progress; R0/R1/R2 remain IN PROGRESS and R3–R9 PARTIAL. Later source/branch/issue/PR deltas may add or revise phase scope.
- **Scope compliance:** read-only analysis of the inventory; no original source file was changed. No code, tests, CI, build, APK, device, schema/API, migration, merge or production change occurred.


## Round 017 — E1 minimum-core branch and acceptance evidence (2026-12-24)

- **Stage status:** C remains IN PROGRESS; E1 evidence is reconciled, but Phase 2 closure and the Stage C no-omission gate remain open.
- **Controlling E1 contract/handoff inspected:**
  - `E1_MINIMUM_CORE_CONTRACT.md` on `feature/e1-minimum-core`, blob `47db6d70f0b6a189b9fd30cee94b4138403ac159`.
  - `E1_MINIMUM_CORE_HANDOFF.md` on `feature/e1-minimum-core`, blob `1f195e8cee0761474b9b464de119825d08be98ef`.
  - `E1_MINIMUM_CORE_EXECUTION_CHECKLIST_DRAFT.md` on `docs/e1-minimum-core-review`, blob `6a321748e7f0ed449b7baa856ed909badb96374c`; explicitly DRAFT / NOT APPROVED FOR EXECUTION.
- **Current E1 implementation branch verified:** `feature/e1-minimum-core` head `fb91be3670de059308895f881663fa6d9fd0a69e`. Exact-head Run #34 / ID `45694447757` was fetched and its verify job completed SUCCESS, including dependency resolution, Analyze, Test, Build APK and Upload APK.
- **Integration/acceptance state:** no PR exists for the branch; current Actions artifacts API returned no artifact for Run #34; the E1 handoff still requires PDF regression, physical Android interaction and explicit E1→E2 interface approval. Therefore classify the isolated implementation as IMPLEMENTED BUT UNVERIFIED, not accepted Phase 2 delivery. E2 integration remains gated.
- **Stale E1 documents:** contract status text still says automated CI pending; handoff cites Run #9 as latest. Both are superseded by exact-head Run #34 for CI only. The E1 checklist draft refers to older head/run and retains Phase 2.5/Monetization-Ready Phase 3 gates; these are historical and not adopted.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §16 and E1 status table; current blob SHA `16edecd13158affa9edab8c6afa92111c5d85af0`.
- **Scope compliance:** read-only source/CI inspection; no PR, merge, new CI run, build, APK, device test or source modification was performed.


## Round 018 — E1 branch divergence and scope-contamination verification (2026-12-24)

- **Stage status:** C remains IN PROGRESS; E1 Phase 2 acceptance is still open.
- **Live read-only compare:** Build main HEAD `87141e2c6b0577862641814f5d233117b529d7ed` versus `feature/e1-minimum-core` HEAD `fb91be3670de059308895f881663fa6d9fd0a69e` returned DIVERGED, 65 commits ahead / 79 behind, 65 branch-only commits.
- **Changed-file scope verified:** besides E1 canvas code/contract/tests, the branch changes Flutter CI workflow, Phase 3 roadmap, project handoff/audit register, editor host, exam management pages, exam document model, grade grid, paper template and grade-grid/document tests. These are not automatically E1 scope and require separate ownership/trigger review. This corroborates the scope-contamination warning in the unapproved E1 checklist, but the compare is the direct evidence.
- **Correction to stale branch metadata:** the E1 checklist's 46-ahead/9-behind snapshot is stale; current compare is 65-ahead/79-behind. No PR exists for the branch. No hunk-level review, merge, cherry-pick or branch mutation was performed.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §16.4; current blob SHA `c8de368763b2a99f01ebef71a4bcd4ed4884c75b`.
- **Scope compliance:** read-only compare only; no source file, code, tests, CI, build, APK, device, schema/API, migration, merge or production change occurred.


## Round 019 — Issue/PR gate and work-item crosswalk (2026-12-24)

- **Stage status:** C remains IN PROGRESS; issue/PR traceability has been extended, but source-coverage and no-omission gates remain open.
- **Issue identity verified:**
  - Legacy Issue #26 (Xhdkxnnd/exam-editor-pro): OPEN, last updated 2026-11-21, zero comments; historical Gate A–D cross-domain tracker. Gate C's JSME wording is superseded for current E5 release one; Phase 2.5/Monetization-Ready gates are not revived.
  - Legacy Issue #22 (Xhdkxnnd/exam-editor-pro): OPEN, last updated 2026-11-21, zero comments; old Q14/Q21 rule superseded by the owner-approved 12-item matrix. PR #2 remains OPEN/DRAFT/UNMERGED; three exact-commit CI runs pass, but no current-main/handset/physical-print acceptance is established. Package remains held for first upcoming handset build and explicit owner notice.
  - Build Issue #26 (mmnmmn3232-stack/exam-editor-pro-build): OPEN, last updated 2026-12-05, zero comments; distinct UI layout/Test/Exam creation task. Frozen baseline code and Run #1967 provide implementation/CI evidence; phone verification is still only listed as pending in the issue body, with no newer issue comment.
- **Scope conflict retained:** Build Issue #26 and frozen code use basic grades 1–9; owner-confirmed Unified Register §10.1.2 covers first primary through third secondary. No explicit prior approval for narrowing was found; keep the wider approved catalog pending owner decision.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §17; current blob SHA `ac86477d99f3e1b4b12e9a31ea3dc155d4564d01`.
- **Scope compliance:** issues/PRs were read-only; no issue closure, PR merge, branch change, new CI, build, APK, device test or production change occurred.


## Round 020 — Current owner sequencing and semester target preserved (2026-12-24)

- **Stage status:** C remains IN PROGRESS; no Phase C gate or Stage D authorization is claimed.
- **Owner direction made explicit in the extraction:** the user's 2026-12-15 direction is that exams have started, the target is the first real tests in semester 2 (not a preliminary-version framing), and the immediate work order is UI first, then return to the seven engines and five shared systems.
- **Boundary:** this is a current owner sequencing/target constraint. It does not, by itself, reallocate formal Phase 2/Phase 3 scope or authorize Phase 4. The existing phase documents predate this instruction and must be reconciled during later roadmap stages.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §7.3; current blob SHA `8a71fc1e87e7f7e409439e0abea1c7d0ad5ef7a9`.
- **Scope compliance:** documentation-only update to the Stage C extraction; no roadmap source, code, tests, CI, build, APK, device, schema/API, migration, merge or production change.


## Round 021 — Bounded non-E1 branch-delta evidence (2026-12-24)

- **Stage status:** C remains IN PROGRESS; the non-E1 branch sweep is bounded and incomplete.
- **Branches compared against current Build main:**
  - E2 text contract `phase-2/text-engine-v1.2`: 3 ahead / 214 behind, no PR; exact-head Run #5 / 45608019567 SUCCESS. This is draft contract evidence, not production implementation.
  - E2 shared text corpus `phase-2/shared-text-test-corpus`: 11 ahead / 214 behind, no PR; exact-head Run #4 / 45608012592 FAILURE at Analyze.
  - E3 math symbol picker `feature/legacy-math-symbol-picker`: 17 ahead / 284 behind, no PR/CI.
  - Page Flow pagination `feature/automatic-question-pagination`: 16 ahead / 286 behind, no PR/CI.
  - PDF & Print vector export `feature/vector-pdf-export`: 22 ahead / 358 behind, no PR/CI.
  - E6 legacy import `feature/legacy-data-import`: 31 ahead / 284 behind, no PR/CI.
  - Persistence/storage `fix/storage-separation-initial-release`: 1,642 ahead / 251 behind; PR #31 OPEN/DRAFT/UNMERGED against a feature branch, not main; latest exact-head Run #1537 / 47666841235 FAILURE at Test (earlier Run #1534 success is on a different commit).
  - Legacy parity `rebuild/feature-parity-audit`: 14 ahead / 282 behind, no PR/CI.
- **Interpretation:** source/test files on isolated branches are implementation candidates only. No branch is integrated production evidence; failed or absent CI is not acceptance. The storage branch is highly divergent and its current head fails tests.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §18; current blob SHA `a228b280a3612312df7b35a1a5454473f3008e8c`.
- **Remaining non-E1 sweep:** question formatting/numbering, geometry/template, grade-grid, backup/restore and UI foundations remain to be classified against the current 101-branch census and inventory before the no-omission gate can pass.
- **Scope compliance:** read-only compare/PR/CI metadata; no new CI, build, APK, device, code change, PR, merge or production action.


## Round 022 — Grade, numbering and template branch/PR status (2026-12-24)

- **Stage status:** C remains IN PROGRESS; remaining non-E1 branch families are not fully reconciled.
- **Grade branch evidence:**
  - PR #3 / fix/grades-language-fixed-total is MERGED to main (2026-11-26); exact Run #216 / 45846242134 passed. Scope is only grade-capsule wording, Arabic headings/ordinals and fixed final-page total-cell layout; it does not close the later 12-item grade-grid matrix.
  - PR #24 / fix/arabic-grade-total-words is OPEN, non-draft, UNMERGED against release/initial-exam-ready-2026-12-03; branch is 1,341 ahead / 251 behind main. Run #1306 / 47209540860 passed on exact head; Run #1307 was cancelled. PR body says no merge authorized.
  - PR #23 / fix/question-grade-persistence-from-216 is OPEN/DRAFT/UNMERGED; exact Run #1296 / 47175763879 passed Analyze/Test/Build APK despite stale PR text saying CI pending.
  - PR #2 / fix/e1-grade-grid-12-requirements remains OPEN/DRAFT/UNMERGED; package remains held for first upcoming handset build and owner notice.
  - fix/grade-grid-five-cases has no unique diff against current main (0 ahead / 61 behind), no PR/CI.
- **Other branch deltas:** automatic numbering/side-dividers branch is 12 ahead / 229 behind with source/tests but no PR/CI; vector A4 template branch is 10 ahead / 282 behind with docs/source/tests but no PR/CI; exact official template branch is 12 ahead / 281 behind, no PR/CI; official template branch is 17 ahead / 322 behind, no PR/CI; question-formatting-controls is 0 ahead / 286 behind with no diff/PR/CI.- **Interpretation:** only the PR #3 sub-feature is merged. The other grade, numbering and template branches are isolated or unverified. Do not collapse them into a claim that grade grid, numbering or PDF/template work is complete.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §19; current blob SHA `beb88e553c1634bbb065b6f125290ca66d8d5258`.- **Scope compliance:** read-only branch/PR/CI inspection; no PR closure/merge, branch modification, new CI, build, APK, device test or production change.

## Round 023 — Approved UI-first workstream and project-phase boundary (2026-12-24)
- **Stage status:** C remains IN PROGRESS; current owner sequencing is now cross-referenced to its approved execution plan.
- **Approved Central Theme System plan verified:** `CENTRAL_THEME_SYSTEM_EXECUTION_PLAN.md` on `feature/central-theme-system`, blob `f22d36f8fa55da938ebc12154ae558eb11572916`, approved final 2026-12-19. Progress register blob `3d67d767c7770b143c6508b751f493a5a3b607a7` records Central Theme Phase 1 closed and Central Theme Phase 2 UX/accessibility audit in progress.
- **Phase distinction:** the Central Theme plan's internal Phases 0–8 are not Project Phase 2/Phase 3. It freezes seven engines/five systems, protects navigation, template/PDF/print, assets, storage/database and document contracts, and requires explicit approval before implementation/phase transitions.
- **UI branch evidence:** `feature/central-theme-system` head `30eea9982a026980f4d8dc1d2cd5e16caf60fe23`, no PR, 2,125 ahead / 251 behind main. Latest commit is documentation-only (Round 024 visual-audit record). Exact-head Run #2176 / ID `50500855867` SUCCESS through Analyze, Test, Build APK and artifact upload; it is not evidence that the UI audit findings have been fixed.
- **Previous One UI 8 / Material preparation:** target architecture blob `66623a57d7fe894cda515193c80f2ed41fe7f7ff` approved 2026-12-09; Material UI tracker blob `5a23f83ec280338da4651263d613e10eeae65394` records Batch 5 closure and user-reported 37/37 device checklist. Branch `feature/settings-oneui8-batch-2` exact-head Run #1951 / ID `49227768136` SUCCESS; no PR. Delayed home-image/template appearance remained a separately deferred issue.
- **Visual boundary:** One UI 8 remains the user's UI/settings design inspiration; the approved Central Theme plan uses the existing Home screen as the visual identity reference and does not authorize redesigning Home or protected exam-document/PDF/print surfaces. Later stages must reconcile patterns and protected boundaries without assuming a redesign mandate.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §20; current blob SHA `a0f6e6be5825a27fb7d88b37045cf3f51649a9a1`.
- **Scope compliance:** read-only plan/register/branch/CI inspection; no UI source, test, asset, font, dependency, lockfile, workflow, build, APK, device test, merge or production change.


## Round 024 — Central Theme baseline comparison correction (2026-12-24)

- **Stage status:** C remains IN PROGRESS.
- **Correction:** the earlier raw comparison of `feature/central-theme-system` against current main (2,125 ahead / 251 behind) is not the approved workstream baseline and is misleading for readiness. The Central Theme plan explicitly pins `feature/purple-template-programmatic` at `217a9cb4169d6d64522e8ecfdbcd16417408a039`.
- **Controlling compare re-run:** `feature/central-theme-system` is 91 commits ahead / 0 behind the exact frozen baseline. Changed files relative to that baseline are Central Theme documentation and `.github/workflows/flutter-ci.yml` (2 additions / 2 deletions); no application source files changed.
- **Branch relationship:** `feature/settings-oneui8-batch-2` and `feature/central-theme-system` diverge from an earlier common ancestor; the latter is not a descendant of the settings batch branch. Do not infer that all settings-batch changes are present in Central Theme until an explicit integration map exists.
- **Output corrected:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §20.2 and §20.5; current blob SHA `2f71a6e436df0f1d0b237ee502599bca0c88e754`.
- **Scope compliance:** read-only compare; no code, workflow, branch, PR, merge, CI run, build, APK, device or production change.


## Round 025 — Material UI/settings branch lineage and integration gap (2026-12-24)

- **Stage status:** C remains IN PROGRESS; current UI-first workstream is approved, but the implementation branch lineage is not fully reconciled.
- **Settings batch branch evidence:**
  - `feature/settings-structure-batch-1` head `0d4d2d7c2b0b3b6c25c5d80bb7edb55d35bce8ef`; exact-head Run #1661 / ID `48790450722` SUCCESS; no PR.
  - `feature/settings-oneui8-batch-2` head `d98f8fc9d8e41d1e9e8654ecf70ef4cb1586aa9f`; exact-head Run #1951 / ID `49227768136` SUCCESS; no PR. It is 218 commits ahead / 0 behind settings-structure-batch-1 and contains app/theme/settings/home/database/test and Material UI governance changes.
- **Central Theme relationship:** `feature/central-theme-system` is 91 ahead / 0 behind frozen baseline `217a9cb`, but it is 159 ahead / 8 behind settings-oneui8-batch-2 from a common ancestor; it is not a descendant of the settings branch. Do not assume all approved settings-batch changes are present in Central Theme or production.
- **Approval/evidence distinction:** Material UI tracker records batches 1–5 as user-approved/closed and a user-reported 37/37 device checklist. This does not prove source integration into the current Central Theme branch. Central Theme Phase 2 remains audit-only; an explicit branch-level selection/integration map is still needed before claiming the settings implementation is part of the active UI workstream.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §20.6; current blob SHA `6ffa1a7467b2449f3c7a9f0ae2b2b84db86d5bd4`.
- **Scope compliance:** read-only branch/CI/compare inspection; no merge, cherry-pick, code, workflow, test, build, APK, device or production change.


## Round 026 — Settings branch lineage interpretation correction (2026-12-24)

- **Stage status:** C remains IN PROGRESS.
- **Correction to Round 025 interpretation:** a live compare of `feature/purple-template-programmatic` (frozen baseline 217a9cb) against `feature/settings-oneui8-batch-2` shows the settings branch is 8 commits ahead / 68 behind, with merge base `a989416598cef430f9240ae85f850f6f87bb2e42`. Its eight branch-only commits modify only `TEMP_PURPLE_TEMPLATE_FRAME_DELAY_INVESTIGATION.md`.
- **Corrected conclusion:** the settings branch's application-source state is in the common ancestor and therefore already present in the frozen baseline and Central Theme branch. The previously stated app-source integration gap was not supported; the demonstrated branch-only delta is the investigation document. Run #1951 remains historical CI on the settings branch and does not replace current-baseline device acceptance.
- **Current Central Theme relation:** 91 commits ahead / 0 behind the frozen baseline. The 159-ahead/8-behind compare against settings-batch2 includes the 68 frozen-baseline commits plus the 91 Central Theme commits; the eight settings-branch-only commits are documentation-only.
- **Output corrected:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §§20.5–20.6; current blob SHA `b1f8bddebac77e744ce5b0e3c5054c458e58028f`.
- **Scope compliance:** read-only compare; no branch, source, CI, PR, merge, build, APK, device or production action.


## Round 027 — Storage isolation and backup-control branch states (2026-12-24)

- **Stage status:** C remains IN PROGRESS; Persistence/backup branch evidence is now recorded, but not accepted as integrated production work.
- **Observed branch/PR states:**
  - `fix/storage-isolation-layout`: 1,641 ahead / 251 behind main, no PR, Run #1529 / 47593476111 FAILURE; changes DB/management/test files.
  - `merge/freeze-backup-controls-initial-release` / PR #30: PR closed/merged into `fix/question-reflow-grade-grid-drag-drop` on 2026-12-06, not main; Run #1531 / 47608513379 SUCCESS.
  - `fix/disable-backup-in-initial-release` / PR #29: closed, not merged, base `fix/zoom-fit-bounds-centering`, no CI run.
  - `fix/storage-separation-initial-release` / PR #31: open/draft/unmerged against a feature branch; current exact-head Run #1537 failed Test; prior Run #1534 passed on a different commit.
- **Interpretation:** no branch proves current-main production acceptance. A PR merged into another feature branch is not a production merge. All remain isolated evidence candidates; current storage target remains Android/data for DB and Android/media for media/backups.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §21; current blob SHA `ede1644e346d701c0a0545423f25bbe1dc588bea`.
- **Scope compliance:** read-only branch/PR/CI inspection; no branch changes, PR actions, code, tests, CI, build, APK, device or production changes.


## Round 028 — E2 text-corpus branches and test-infrastructure boundary (2026-12-24)

- **Stage status:** C remains IN PROGRESS.
- **Additional branch evidence:**
  - `phase-2/native-flutter-test-starter`: 4 ahead / 210 behind main; no PR/CI; same text-corpus, draft contract and corpus test files.
  - `phase-2/native-flutter-test-starter-verify`: 9 ahead / 210 behind main; no PR/CI; same three files.
  - `phase-2/shared-text-test-corpus`: exact-head Run #4 fails at Analyze (Round 021).
- **Disposition:** these are overlapping E2 text-corpus candidates, not separate work packages. They do not prove a generic Flutter test-infrastructure system is complete. Test Infrastructure is not a sixth shared system; the owner-approved five remain Document Core, Command & History, Persistence, Page Flow, PDF & Print.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §22; current blob SHA `d4ca4a603369dc73fbe98927f8ca7e492b8f200b`.
- **Scope compliance:** read-only branch/PR/CI inspection; no new CI, code, test, build, APK, device, branch, merge or production change.


## Round 029 — Bilingual layout, side panels and alternate editor branches (2026-12-24)

- **Stage status:** C remains IN PROGRESS; branch review remains bounded and does not close the 101-branch source sweep.
- **Additional branch findings:**
  - `experiment/bilingual-exam-layout`: 23 ahead / 229 behind; no PR/CI; editor, side-panel, home/model and bilingual tests.
  - `fix/dynamic-side-panels-audit`: 15 ahead / 229 behind; no PR/CI; dynamic side-panel doc/code/tests.
  - `fix/preserve-side-panels-per-question`: 3 ahead / 229 behind; no PR/CI; editor/side-panel code/tests.
  - `fix/arabic-template-overflow`: 0 ahead / 289 behind; no diff/PR/CI.
  - `work/header-reference-alignment`: 6 ahead / 275 behind; no PR; exact-head Run #1 / 45608053610 FAILURE.
  - `fix/question-reflow-grade-grid-drag-drop`: exact Run #1622 success, but compared with frozen baseline 217a9cb it is diverged (25 ahead / 407 behind); it is an alternate historical branch and the base of PR #30/#31, not current production.
  - `fix/zoom-fit-bounds-centering` / PR #28: merged only into the alternate feature branch on 2026-12-06; Runs #1527/#1528 success; not merged to main/current frozen baseline.
- **Interpretation:** these are isolated or historical implementation candidates, not current-main acceptance. Feature-branch CI or PR merge into another feature branch does not establish production integration.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §23; current blob SHA `408d368fdbd41c2042b81b745376c4a9cb1c2adf`.
- **Scope compliance:** read-only branch/PR/CI/compare checks; no merge, branch mutation, code, test, CI run, build, APK, device or production change.


## Round 030 — PDF import ownership reconciliation (2026-12-24)

- **Stage status:** C remains IN PROGRESS.
- **Historical sources inspected:**
  - `MODULAR_EDITOR_ARCHITECTURE.md` on `architecture/modular-editor-foundation`, blob `024d5a8e7ab9ab6956e44bee5862ec9f3bbc8b07`, older standalone PDF module taxonomy.
  - `PDF_RESPONSIBILITY_TRANSFER_DRAFT.md` on `docs/pdf-responsibility-transfer-draft`, blob `d90cb71ab564ef08036028bb85508c555b743cee`, explicitly NOT APPROVED, 2026-11-28; no PR.
  - No PR exists for either historical branch.
- **Current owner assignment verified:** Unified Functional Audit Register §9.2.3 lines 2940–2943 and §9.3.1/§9.3.4 lines 2991–3049 explicitly assign PDF selection/parsing/page extraction/rasterization to shared PDF & Print; E6 owns lifecycle of generated page-image resources. PDF output/print is also PDF & Print. No eighth engine and no unassigned top-level PDF importer.
- **Remaining technical gaps:** source-PDF/derived-image identity/provenance, exact contracts, snapshot/revision binding, resource integrity, renderer, vector/semantic output and physical print acceptance remain open as recorded. The vector-export branch has no PR/CI and is not accepted.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §24; current blob SHA `926ea5c442a4e8d1f94f541f87e330377b677ef2`.
- **Scope compliance:** read-only source/PR review; no architecture edit, branch/PR action, code, test, CI, build, APK, device, schema/API, migration, merge or production change.


## Round 031 — Standalone audit-register supersession (2026-12-24)

- **Stage status:** C remains IN PROGRESS.
- **Standalone seven-engine register:** `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md`, blob `0d691edac9da4f7ffeaa2c4a5648328582fe5fa9`, is a 12-line pointer to the consolidated register; it is not a separate scope authority.
- **Standalone shared-system register:** `PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md`, blob `0d290c77d80d9ec4a3adfb3affea30597d7f4d30`, is a preserved history copy. Its header/§2 say all five bounded audits are closed, while early §6.4 still says PDF & Print NOT OPENED. This is an internal historical snapshot inconsistency.
- **Current controlling disposition:** consolidated register §18.1 says all five bounded audits closed; PDF & Print remains technically L1 PARTIAL / L2 NOT MET / NOT READY / NOT ACCEPTED. Do not use the old §6.4 wording to reopen the audit or erase its later closure.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §25; current blob SHA `5919ad738afe509d48fd796db45af59f2204a46c`.
- **Scope compliance:** read-only source comparison; no audit register, source roadmap, V5, methodology, code, tests, CI, build, APK, device, merge or production change.


## Round 032 — Restore Concurrency Axis 3 review artifact classification (2026-12-24)

- **Stage status:** C remains IN PROGRESS.
- **Branch reviewed:** `review/restore-concurrency-policy-final-review`, 4 ahead / 229 behind main, no PR/CI; its only branch-specific change is the review tracker, not application code.
- **Tracker:** `PHASE-2_RESTORE_CONCURRENCY_POLICY_REVIEW_TRACKER.md`, blob `faa4582bb4947c59e5b2d76139036d0767ed6458`, 657 lines; reports technical review complete with open items but explicitly separates owner adoption, architecture issuance and implementation.
- **Axis 3 source:** `PHASE-2_RESTORE_CONCURRENCY_POLICY_AXIS_3_SOURCE.md`, blob `3649a408d08462f3b5a47855c6936b1238cdd172`, 1,848 lines; technology-neutral draft, no implementation authorization.
- **Provenance mismatch:** tracker cites corrected source blob `0183287d7e713b0ce91d1e8b5a666a7bf12e1357` (1,583 lines), while the actual same-path file at the reviewed branch ref is blob `3649a408d08462f3b5a47855c6936b1238cdd172` (1,848 lines). This is a tracker/source mismatch.
- **Authority mismatch:** tracker mandates V4.9.2 review, while current preparation is governed by user-approved V5. Axis 3 is not owner-adopted and does not close current Document Core/Command & History/Persistence gates.
- **Disposition:** retain as a reviewed-but-unadopted policy draft, not current roadmap scope authority. Do not promote its normative statements or G9 review into Phase 2 closure. No V5 re-review/edit, policy adoption or implementation occurred.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §26; current blob SHA `caf70229e6ca2757dc2c827a77edbfc6d8c50d23`.


## Round 033 — Document Core G3 exceptional-scope status (2026-12-24)

- **Stage status:** C remains IN PROGRESS; Document Core/G3 remains a Phase 2 blocker and is not closed.
- **Owner-authorized exception inspected:** `EXCEPTIONAL_DOCUMENT_CORE_G3_UNBLOCK_SCOPE.md` on `exception/document-core-g3-unblock-2026-12-02`, blob `3b562356c1da31cb92550ee96e709a4ae0a2e87a`. It authorizes only bounded Core contract reconciliation, smallest exact-candidate admission/receipt/Persistence slice, all producer ingress routes and focused executable tests. It explicitly excludes bypass, CH implementation, API/schema/migration assumptions and closure claims without evidence.
- **g3-closeout branch:** `g3-closeout-work-2026-12-01` head `36471f6a8fdd8cca6a8673e2e4c761a9016f1cdd`, 916 ahead / 251 behind main, no PR; exact Run #934 / 46749009481 SUCCESS. It contains Core/audit docs and database/PDF/editor code changes but remains isolated; CI success does not prove Core closure.
- **Exception branch:** `exception/document-core-g3-unblock-2026-12-02` head `2d8031babb045acb15ce58fdf50975f7f4a4eba8`, 918 ahead / 251 behind main; PR #22 OPEN/DRAFT/UNMERGED against g3-closeout-work; no CI run.
- **Controlling status:** Core OPEN, L1/L2 NOT MET; Command & History PHASE HOLD; G3 NOT MET. The exceptional track is bounded and owner-authorized, but it is not implementation acceptance, Core closure, or Phase 3 authorization.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §27; current blob SHA `2da8d0da5ec0c751faad602aab1be2fd25ddd58f`.
- **Scope compliance:** read-only branch/PR/CI/document review; no code, tests, CI, build, APK, device, PR action, merge or production change.


## Round 034 — Owner-approved E1 Workspace production scope (2026-12-24)

- **Stage status:** C remains IN PROGRESS; E1 production scope is now cross-referenced separately from Phase 2 minimum E1.
- **Owner-approved documents inspected:**
  - `E1_WORKSPACE_SCOPE_AMENDMENT.md`, blob `f159aa22ac84b1359a9279a5dc287278f9673984`, header OWNER-APPROVED REQUIREMENTS; IMPLEMENTATION NOT STARTED.
  - `E1_WORKSPACE_INTERACTION_CONTRACT.md`, blob `c94580fb2cea62d4e0e9f7a8b461e28f40a8d47`, header OWNER-APPROVED DESIGN CONTRACT; IMPLEMENTATION NOT STARTED.
- **Scope captured:** dedicated Workspace entry; bounded camera; fixed question containers; inner-content-only interaction; atomic question reorder; immutable ownership; fixed header/grade-grid/footer; Android Photo Picker multi-image and separate camera flow; E6-managed assets; locked image/edit mode; E1/E6/E7/PDF&Print responsibility boundaries.
- **Phase boundary:** the approved contracts explicitly place full Workspace and E6 production image lifecycle in Phase 3; they do not expand Phase 2 minimum E1 or move E6 production into Phase 2. Current UI-first sequencing keeps this production work paused until the Central Theme gate.
- **Branch evidence:** `feature/e1-workspace-clean` head `1bd7f06536edd456a2bfc0148328fd9c1c8859bb`, no PR/CI; 230 ahead / 2,034 behind frozen baseline. `work/e1-three-tracks-clean` PR #1 merged to main and Run #15 passed, but branch is 186 ahead / 2,034 behind frozen baseline; it is historical, not current acceptance. Other E1 camera/safe-area variants have no PR/CI.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §28; current blob SHA `a546e102cb8ef6624d9237a10cfb34992a76bdcb`.
- **Scope compliance:** read-only source/branch/PR/CI review; no implementation, branch merge, code, tests, CI run, build, APK, device, schema/API or production change.


## Round 035 — User-directed Settings and bottom-navigation constraints (2026-12-24)

- **Stage status:** C remains IN PROGRESS; UI requirements are captured as current product constraints without phase reassignment.
- **Requirements recorded:** Settings is a primary bottom-navigation destination with nav bar visible; Complaints/Feedback remains between Home and Settings; Settings must not duplicate controls owned by Paper Formatting, Question Management or Editor; future engine/system settings may be non-operative placeholders without implying implementation; One UI 8 is the design inspiration while preserving NOON's current visual identity and protected exam/PDF/print surfaces.
- **Boundary:** these are UI/product constraints for the Central Theme UX/accessibility review and later package mapping. They do not authorize implementation before the Central Theme gate and explicit batch approval; they do not change engine/system ownership or formal Phase 2/3 allocation.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §20.7; current blob SHA `edcebffcb14831f0b64f91c5be43775774246d27`.
- **Scope compliance:** documentation-only; no source/UI/asset/font/CI/test/build/APK/device/merge or production change.


## Round 036 — remaining non-E1 branch candidates: BiDi/TextPainter and PDF import navigation (2026-12-25)

- **Stage status:** C remains IN PROGRESS; no-omission gate remains open.
- **Branches inspected read-only:**
  - `phase-2/production-bidi-wrap-reproduction`, head `bea8f7cc15ccb48d904c3723009518712811ccc8`; 9 ahead / 164 behind main. Its only branch-specific file is the 188-line diagnostic test `test/engine_poc/production_bidi_wrap_reproduction_test.dart`, blob `b2abcd0dbf6f7412619b00ceb7b7ee6e7e09ee6d`. No Build PR or exact-head push run found.
  - `phase-2/textpainter-parity-isolation`, head `baa5d809fca8b3485f2169b48f5b641d0010853f`; 199 ahead / 164 behind main. Its changed files are investigation/project docs, diagnostic tests and a workflow adjustment; no production application source file appears in the compare. Investigation doc blob `dc0cbc968e9f157812b7ba97746f916d4fee69d6`; production-mirror test blob `4fcf989242eda4345875d6d45157de897e6a49d6`. Exact-head Run #6 / `45608027618` FAILURE; no Build PR found. The investigation explicitly records root cause UNCONFIRMED.
  - `fix/1596-pdf-import-navigation`, head `96bf8ba6c5b2acaefe4dd1e9b2db25b57ea4396e`; compared with frozen baseline `217a9cb4169d6d64522e8ecfdbcd16417408a039`: 12 ahead / 407 behind. Eight changed paths span app/editor/home/settings/workflow/package/icon, so the branch is not PDF-only. Its latest commit changes only the PDF-import loading presentation in `exam_editor_page.dart`. Exact-head Run #1627 / `47850030039` FAILURE; no Build PR found.
- **Disposition:** these branches add no accepted current-production capability. The two E2 branches are overlapping diagnostic evidence, not production Text Engine completion or test-infrastructure acceptance. The PDF branch does not change PDF & Print/E6 ownership and does not prove PDF import/output acceptance.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §29.
- **Scope compliance:** read-only branch/compare/file/CI inspection; only the two preparation documents were updated. No source code, tests, CI run, build, APK, device, V5, source roadmap, base branch, PR, merge or production changes.


## Round 037 — template, pagination, legacy-import and layout branch variants (2026-12-25)

- **Stage status:** C remains IN PROGRESS; no-omission gate remains open.
- **Branches inspected read-only:**
  - `feature/rebuild-template-text-layer`: head `044da47398b6f123cd5ca4604c619584af0aa043`; 6 ahead / 2,065 behind frozen baseline; template background plus editable text-layer implementation; no PR/CI.
  - `feature/rebuild-template-text-layer-main`: head `248efa390a4cd5896d546529cebcd041082edf74`; 19 ahead / 2,065 behind; programmatic A4 template strategy and incomplete physical PDF/print fidelity; no PR/CI.
  - `feature/v2-background-on-44305341359`: head `9b1b11dceb4bfc8635010bc27bd0bbc314d80061`; 28 ahead / 2,064 behind; V2 template artwork/emblem changes; exact Run #2 / `45607904681` SUCCESS, no PR or device/print acceptance.
  - `fix/core-question-pagination`: head `d7515b4bfffd7d5d9c2c4464a8055a7bf83f3222`; 4 ahead / 2,064 behind; implements `splitToFit` and editor question segmentation with lossless-fragment test; no PR/CI.
  - `fix/xml-dependency-resolution`: head `03f26582dcef8da3479080d2320f1f63b90a3e44`; 2 ahead / 2,065 behind; isolated legacy DB/XML importer and package changes; no PR/CI.
  - `experiment/english-layout-and-purple-rules`: head `a165b0d6cd770ba29f3580477af1a9a0db004008`; 107 ahead / 2,034 behind; bilingual editor/template/grade-grid/side-panel code, tests and measurement docs; no PR/CI. Its documents are historical source/measurement evidence and overlap previously reviewed branch families.
  - Stale/no-delta refs against frozen baseline: `feature/noon-phosphor-icons` (0 ahead / 322 behind), `fix/original-bottom-nav-settings-stage-2` (0 / 285), and `fix/question-editor-layout-and-home-actions` (0 / 474); no changed files.
- **Disposition:** none of these candidates establishes accepted current production behavior. The V2 branch's green CI is isolated and does not approve template replacement. Pagination, XML import and side-panel work remain unaccepted candidates; no ownership or engine/system count changes.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §30.
- **Scope compliance:** read-only branch/compare/source/CI inspection; only the two preparation documents were updated. No source code, tests, CI run, build, APK, device, V5, source roadmap, base branch, PR, merge or production changes.


## Round 038 — E6 accepted contract authority and SQLite diagnostic branch (2026-12-25)

- **Stage status:** C remains IN PROGRESS; no-omission gate remains open.
- **E6 authority verified:** `PHASE-2_E6_ASSETS_ENGINE_ACCEPTED_CONTRACT.md` on `main`, blob `20eda9c1c6d928f11628b6cff5772b383fd17ff6`; identical blob on `fix/ci-isolate-root-analysis-2026-12-01`. The current consolidated functional register (blob `9b03b6507059254298ce3b4666e7192ed2a541d5`) §9.11.9 explicitly records owner approval dated 2026-11-30 for E6 L1/L2/L3 allocation and the three safeguards: real L1 backup/restore round-trip, limited approved-scope L2 image editing, and no unjustified duplication of PDF-derived images.
- **E6 disposition captured:** L1 integrated managed-asset foundation; L2 complete release-one categories/workflows and output/portability evidence; L3 production maturity. L3-A cloud/OCR/AI/new-media candidates remain unapproved. Specification approval does not authorize implementation or close runtime/device/backup/PDF/print/release gates. E7 owns question-level image count/order; PDF & Print owns PDF extraction/composition.
- **SQLite diagnostic branch:** `diagnostic/isolate-sqlite-close-reopen`, head `e0161e4bbcd1845bdf8e456e7a573be25edb1299`, 97 commits ahead of E1 minimum-core. Its dedicated workflow runs only `exam_database_totals_integration_test.dart`; exact-head Run #1 / `45775519415` SUCCESS. No PR. This is narrow SQLite diagnostic evidence, not full branch CI or Persistence/Page Flow acceptance.
- **Other branch classification:** letter-spacing source capture is E2 diagnostic-only; image lifecycle/route-return branches are transient rendering/navigation diagnostics, not E6 managed-asset lifecycle scope; CI/artifact branches are workflow/maintenance work; UI-only refs remain in the separately approved Central Theme stream. PR #21 on the CI-isolation branch remains OPEN/DRAFT/UNMERGED and is not treated as E6 contract approval.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §31.
- **Scope compliance:** read-only source/branch/PR/CI inspection; only the two preparation documents were updated. No code, tests, CI run, build, APK, device, V5, source roadmap, base branch, PR action, merge or production change.


## Round 039 — historical UI/theme branches and current sequencing boundary (2026-12-25)

- **Stage status:** C remains IN PROGRESS; no-omission gate remains open.- **UI/theme refs inspected:** `experiment/replay-batch-1` (2 ahead / 193 behind; Home/Settings/theme changes; no PR/CI); `work/material-ui-batch-3` (10 ahead / 151 behind; small UI/tool changes; no PR/CI); `prototype/initial-version-ui-fixes` (243 ahead / 2,034 behind; broad historical prototype; exact Run #1389 / `47386600088` CANCELLED; no PR); `restore/exam-language-dialog-from-run-1306` (one-file Home dialog change; PR #27 CLOSED / UNMERGED, no CI); and `design/noon-home-screen` (0 ahead / 348 behind; no diff).
- **Disposition:** these are UI/theme/navigation candidates, not additional engine/shared-system work packages. Keep them inside the approved Central Theme/UI-first stream; do not merge or cherry-pick them during Stage C. The approved Material UI batches 1–5 remain governed by their separate tracker; this old branch does not reopen them.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §32.- **Scope compliance:** read-only branch/compare/PR/CI inspection; only the two preparation documents were updated. No code, tests, CI run, build, APK, device, V5, source roadmap, base branch, PR action, merge or production change.

## Round 040 — classification of remaining snapshot, UI-diagnostic and route-return refs (2026-12-25)

- **Stage status:** C remains IN PROGRESS; no-omission gate remains open.- **Remaining branch refs classified by read-only compare against frozen baseline:**
  - Historical snapshots/source refs: `backup/last-known-good-run-216-2026-11-26`, `backup/main-before-grade-fix-2026-12-03`, `reference/baseline-2026-11-20`, `source/main`, and `recovery/base-1594-selective-1622-fixes`.
  - Material UI/root diagnostics: `diagnostic/ab-flutter-material`, `diagnostic/ab-material-ui`, `diagnostic/c-material-ui-gapless-artwork`, `diagnostic/isolate-material-app-root`, `diagnostic/isolate-material-ui-bridge`, `diagnostic/runtime-isolation-panel`.
  - Route-return/image diagnostics: `diagnostic/disable-route-snapshotting-test`, `diagnostic/home-artwork-ab`, `diagnostic/three-images-removed`, `fix/image-route-snapshotting-current`, `fix/image-route-snapshotting-from-1965`, `fix/static-image-delay-route-snapshotting`, `investigation/noon-background-return-scope-correction`, `investigation/route-snapshotting-flutter-3.50.3`, `investigation/static-image-delay-root-cause`, `work/android-route-snapshotting-fix`, `work/android-route-snapshotting-release`, `work/snapshot-root-cause-1965-clean`.
  - CI/artifact maintenance: `fix/ci-trigger-release-prs` and `maintenance/artifact-audit-2026-11-24`.
- **Disposition:** no new engine/shared-system work package was found. These refs are historical snapshots, UI diagnostics, route/image diagnostics or CI/artifact maintenance; no diagnostic tests were repeated and no route investigation was reopened.
- **Output updated:** `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` §33.
- **Scope compliance:** read-only branch compare/source classification; only the two preparation documents were updated. No code, tests, CI run, build, APK, device, V5, source roadmap, base branch, PR action, merge or production change.


## Round 041 — Owner decision: first-release long-question pagination (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS.
- **User decision recorded:** The first release uses the following bounded pagination rule:
  1. If a question does not fit in the remaining printable area at the bottom of the current page, move the **entire question** to the next page. Do not split it merely to consume the remaining space.
  2. Split a question only when its full height exceeds the complete printable area of one page.
  3. When such a split is necessary, make a clean split that respects paragraph boundaries where possible. If an individual paragraph itself exceeds the available page area, split it at a suitable line boundary.
  4. Preserve the question's identity/number and content order; do not lose or duplicate content.
- **Release-scope boundary:** This is the practical first-release requirement. Perfection-oriented pagination, rare complex-element cases and advanced typographic optimization are not prerequisites for the first release. Post-release support reports may inform later improvements.
- **Conflict resolution:** This owner decision supersedes the exploratory recommendation in the preceding discussion to use the remaining space by splitting any question that does not fit there. It also clarifies the required behavior against the unaccepted `fix/core-question-pagination` candidate: that branch's existence and lossless-fragment test do not establish owner acceptance or current production behavior.
- **Evidence classification:** Owner requirement — confirmed by the user's explicit instruction in this conversation. Implementation status — not verified by this round. No claim is made that the current production code or the isolated candidate implements the complete rule.
- **Scope:** Record the requirement only. Do not modify V5, functional contracts, source roadmaps, application code, tests, CI, build, APK, device state, branches other than this documentation branch, or production baseline. No implementation or merge is authorized.
- **Outputs:** Updated this progress log and `EXISTING_PHASE_SCOPE_EXTRACTION.md` §34 on `docs/roadmap-preparation-package`.
- **Gate:** C remains IN PROGRESS; no-omission gate remains open. This decision resolves the pagination requirement conflict only; it does not close Stage C or authorize Stage D.
- **Next permitted action:** Continue the already-approved Stage C source/inventory reconciliation without expanding pagination scope or reopening settled investigations.


## Round 042 — non-E1 branch delta and cross-repository source identity tranche (2026-12-25)

- **Stage:** C remains IN PROGRESS; no-omission gate remains open.
- **Scope:** Eight non-E1 branch families were compared against `phase-2-engine-map` in both Build and Legacy repositories: `feature/automatic-question-pagination`, `feature/legacy-math-symbol-picker`, `feat/automatic-question-numbering-and-side-dividers`, `fix/dynamic-side-panels-audit`, `fix/preserve-side-panels-per-question`, `fix/xml-dependency-resolution`, `feature/rebuild-template-text-layer`, and `feature/vector-a4-template-engine`.
- **Branch-delta fact:** For each of the eight names, Build and Legacy returned the same path-level changed-file set and the same ahead/behind counts relative to their respective `phase-2-engine-map` refs. These are branch-lineage/path comparisons, not merge or acceptance evidence.
- **Exact source identity checks:** The following inspected source blobs matched exactly across both repositories:
  - `feature/automatic-question-pagination/lib/features/editor/question_layout.dart` — `7d6f41fdc2eb3576cd9f5d779e0270456dded05b` (existing SRC-OLD-078).
  - `feature/legacy-math-symbol-picker/lib/features/editor/math_symbol_picker.dart` — `8c497d6ada084b97a12c49231e0fa29396b2f8e0` (existing SRC-OLD-076); its question-template picker is `891b4b20fbca5de8e74844335e2255e0bed7a8d2` (existing SRC-OLD-077).
  - `feat/automatic-question-numbering-and-side-dividers/lib/features/editor/question_side_panels.dart` — `798146c2ea7dd669c7f83c6d6044afe305d30a94` (existing SRC-OLD-088).
  - `fix/dynamic-side-panels-audit/lib/features/editor/question_side_panels.dart` — `8330681ac8ccb951434d9dd87c9b72fb401d353f`; audit document — `595cc0d673f254c92e747fd9305eb1b145a5dce6` (existing SRC-OLD-069 for the document).
  - `fix/preserve-side-panels-per-question/lib/features/editor/question_side_panels.dart` — `f71e5f46da51e585d6515c2670a31dfd925fd55a`; its test — `366bd46574b5f195f52247e1788eb55ef4c8d32e`.
  - `fix/xml-dependency-resolution/lib/data/legacy_import_service.dart` — `d1f9eed90a67d7d2ba7394e17ee1c5b7ef3c30d9` (existing SRC-OLD-084).
  - `feature/rebuild-template-text-layer/lib/widgets/exam_paper_template.dart` — `35cc5b7781766b120d93acf15cf0685675bd94bd`.
  - `feature/vector-a4-template-engine/docs/rebuild/VECTOR_A4_TEMPLATE_ENGINE.md` — `05f196e3865ccb545ca4bfaaff7c3769ffb57e92` (existing SRC-OLD-081).
- **Semantic disposition:**
  - The branch called `automatic-question-pagination` contains a `TextPainter` question-height measurement helper and tests for measurement only; the inspected file does not implement page assignment or question fragmentation. It is not evidence that the approved first-release pagination rule is implemented.
  - The `fix/preserve-side-panels-per-question` painter coalesces existing visual fragments by `questionGroupId` for side-panel rendering and has tests for fragment display across pages. This is a branch-local presentation helper, not a verified pagination producer and not owner acceptance of arbitrary question splitting.
  - The other side-panel variants are alternative painters/calibration approaches; they do not establish a production merge or acceptance.
  - The legacy math symbol/template pickers are UI insertion candidates, not evidence of a production-integrated math engine.
  - The vector A4 and editable template text-layer branches are competing template/rendering candidates, not approved replacements for the protected template or proof of PDF/print acceptance.
  - The XML branch is an alternate historical importer dependency/source revision; it does not change the partial-migration classification or establish accepted migration behavior.
- **Inventory reconciliation:** Existing canonical records/pins were reused where present. No new feature requirement or INV record was justified by this tranche. Newly observed exact blob identities are recorded here as branch provenance only; they are not silently promoted to canonical inventory records or acceptance evidence.
- **Limits:** This is an eight-family bounded tranche, not a claim that every non-E1 branch/commit delta has now received full semantic review. No CI, tests, builds, APKs, device checks, PR actions, merges, implementation, level allocation, phase transition, Core closure or Command & History unhold occurred.
- **Outputs:** Updated this progress log and `EXISTING_PHASE_SCOPE_EXTRACTION.md` §35 only on `docs/roadmap-preparation-package`.
- **Next permitted action:** Continue the remaining non-E1 branch/commit semantic reconciliation and provenance checks within Stage C, without reopening settled investigations or expanding implementation scope.


## Round 043 — Owner instruction: frozen production baseline and tested APK (2026-12-25)

- **Owner instruction recorded:** The latest successful, owner-approved production run is Run #1967. Its resulting APK is the version the owner has tested on the phone.
- **Frozen production reference:** branch `feature/purple-template-programmatic`; commit `217a9cb4169d6d64522e8ecfdbcd16417408a039`; Run #1967.
- **Mandatory continuity rule:** Treat this commit and its phone-tested APK as the fixed production baseline/reference when continuing project work, comparing candidate changes, or needing a known-good return point. Do not silently replace it with a later run, branch head, diagnostic build, or documentation-branch state.
- **Change boundary:** Replacing/updating this production reference requires the owner's explicit approval. Stage C documentation work does not authorize a new build, APK, device test, source change, merge, or movement of the frozen branch.
- **Evidence classification:** Owner-confirmed baseline and phone-test status. This entry records the owner's instruction; it does not independently revalidate the historical CI run or APK artifact in this round.
- **Scope:** Updated this progress log only on `docs/roadmap-preparation-package`. No changes to source code, tests, CI, build, APK, device state, V5, source roadmaps, functional contracts, frozen production branch, or other branches.
- **Stage gate:** C remains IN PROGRESS; this baseline instruction does not close C or authorize Stage D.
- **Next permitted action:** Continue the approved Stage C source/inventory reconciliation while preserving Run #1967 and its tested APK as the fixed known-good production reference.


## Round 044 — Owner-approved correction: Document Core and durable commit ownership (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. The no-omission gate remains open.
- **Owner decision:** The user approved correcting the ambiguous historical principle recorded in the modular-editor architecture progress source: “Commit Coordinator: منسق واحد للاعتمادات النهائية داخل Document Core.”
- **Corrected responsibility boundary (approved):**
  1. **Document Core** is the sole authority to admit or reject a candidate state. Admission/rejection is not the durable database commit and does not make Core a transaction coordinator.
  2. **Command & History (CH)** coordinates the command lifecycle, including command execution and undo/redo/history responsibilities.
  3. **Persistence** performs the durable commit of the exact candidate admitted by Document Core and owns the durable revision.
- **Reason and evidence:** The current functional audit register, DC-PLAN-07 (around line 8305 on `phase-2-engine-map`), explicitly separates producer candidate construction, Core admission/rejection, CH command coordination, and Persistence durable commit. The current Document Core final implementation definition matrix (around line 96) repeats that Core is not a transaction coordinator, operation dispatcher, asset manager, or history owner. The current inventory also records this boundary. The older “Commit Coordinator” wording is therefore ambiguous against the current responsibility model and must not be interpreted as assigning durable commit/transaction coordination to Core.
- **Evidence classification:** The source wording and current functional-boundary statements were inspected in the ongoing Stage C review; the resolution above is an explicit owner-approved decision. This entry does not claim that any implementation or runtime behavior has been changed or verified.
- **Scope and output:** Updated **this progress document only** on `docs/roadmap-preparation-package`. No other document was changed. In particular, no edits were made to the modular-editor architecture source, the functional audit register, the Document Core matrix, the inventory/extraction document, V5, or any roadmap/source contract.
- **Unchanged boundaries:** No code, tests, CI, build, APK, device operation, merge, base-branch mutation, or production-baseline change. Run #1967 and its phone-tested APK remain the fixed production reference.
- **Stage gate:** C remains IN PROGRESS; this decision resolves the specific ownership ambiguity only. It does not close C or authorize Stage D.
- **Next permitted action:** Continue the already-approved Stage C reconciliation from its existing stop point, preserving all other scope and gate restrictions.



## Round 045 — Modular-editor roadmap and PDF responsibility source reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. The no-omission gate remains open.
- **Scope reviewed:** Remaining files on `architecture/modular-editor-foundation` and the separate PDF responsibility-transfer draft:
  - `docs/architecture/DOCUMENT_CORE_CONTRACT_ROADMAP.md` — blob `ca220006c25de755c3c451b0fcb9700210f86b9b`.
  - `docs/architecture/PROJECT_HANDOFF.md` — blob `88a22905ef0f3bc3432f9905818379ff223de284`.
  - `docs/architecture/PDF_RESPONSIBILITY_TRANSFER_DRAFT.md` on `docs/pdf-responsibility-transfer-draft` — blob `d90cb71ab564ef08036028bb85508c555b743cee`.
- **Document Core wording reconciliation:**
  - The older roadmap repeats the historical wording that Core controls Revision lifetime, creates the Revision, and contains the final-commit coordinator (§§3.10, 3.12 and 3.14).
  - These statements are superseded by the explicit owner-approved Round 044 boundary: Core admits/rejects candidates only; Command & History coordinates command lifecycle and undo/redo/history; Persistence performs durable commit and owns/assigns `DocumentRevision`.
  - The current functional audit register independently confirms the distinction: Core may bind the expected base revision into the admission context/receipt but must not mint or advance the durable revision; Persistence assigns it at commit. This is the same already-resolved ownership issue, not a new owner decision.
  - `PROJECT_HANDOFF.md` is a continuation note and adds no independent ownership decision.
- **PDF responsibility reconciliation:**
  - The separate PDF responsibility-transfer document explicitly identifies itself as a draft, not approved. Its historical “PDF-import ownership gap” is superseded by the current functional audit boundary: PDF & Print owns PDF selection/import parsing, page extraction, rasterization, composition, page geometry, output and printing; E6 owns the identity/lifecycle of managed generated page-image assets.
  - PDF remains outside the seven-engine count; this does not create an eighth engine or transfer PDF parsing to E6.
  - The vector-PDF exporter remains a candidate-only PoC already represented by SRC-OLD-079/080 and INV-OLD-166; exact Build/Legacy source identity was reconfirmed. No production acceptance or new inventory item is inferred.
- **Inventory disposition:** Existing canonical ownership and source records are sufficient for the reviewed material. No new canonical INV record or duplicate source pin is justified by this tranche.
- **Change boundary:** Updated this progress log only. No edits to the reviewed historical documents, V5, functional audit register, inventory, extraction document, source contracts, or any other branch.
- **Non-actions:** No application code, tests, CI dispatch, build, APK, device operation, PR action, merge, schema/API change, or production-baseline change. Run #1967 and its phone-tested APK remain the fixed production reference.
- **Gate:** C remains IN PROGRESS; this reconciliation does not close the no-omission gate or authorize Stage D.
- **Next permitted action:** Continue the remaining Stage C source/branch reconciliation from the next uncovered non-E1 source family; do not reopen the settled Core/Persistence or PDF/E6 ownership boundaries.



## Round 046 — Non-E1 diagnostic branch and text-measurement provenance (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This is a bounded source/evidence reconciliation within the Round 56 work direction, not closure of the remaining branch census.
- **Branch and source identity:**
  - Build and Legacy `diagnostic/letter-spacing-source-capture` both contain `test/letter_spacing_source_diagnostic_test.dart` at exact blob `1a9038aeb000877d8b530f6392605f679d107bc8` (existing SRC-NEW-146 / SRC-OLD-047 lineage).
  - The branch-head commit `712a1d8cc81817abcfd5b5f457e49cd8ee4af680` changes only two explanatory comments in that test; it does not change application source.
  - `lib/features/editor/question_layout.dart` is blob `e99aa2f3d90f2556bcd69f4720fd48674fbdbf29` on both this branch and the fixed Run #1967 production commit. Its `QuestionLayout.measureHeight` TextPainter style does not set `fontFamily` or `letterSpacing`.
- **Exact-head evidence:**
  - Legacy PR #28 is OPEN / DRAFT / UNMERGED, base `main`, with exact head `712a1d8...`.
  - Legacy Run #817 / ID `45193839027` ran on that exact head. Analyze, Test and Build APK succeeded; 37 tests passed. The overall job/run failed at artifact upload because the repository's artifact-storage quota was exhausted.
  - No matching Build-repository workflow run was returned for that exact head under either push or pull_request events. A Legacy-repository run is not Build-repository CI evidence.
- **Diagnostic meaning and limitation:**
  - The exact run log records inherited `DefaultTextStyle` and rendered `RenderParagraph` values with `fontFamily=Arial` and `letterSpacing=0.25`; the source-style mirror for the local TextPainter records both as null.
  - This supports the already-recorded measurement/render typography discrepancy in INV-OLD-112. The test logs the values but does not assert parity or the exact letter-spacing values; its TextPainter object is a source mirror rather than the private production instance. It therefore does not establish that this mismatch caused the BiDi punctuation defect or close the root-cause investigation.
  - INV-OLD-111 remains fixture-scoped with root cause unconfirmed; INV-OLD-112 remains a source-verified discrepancy, not a complete causal finding; INV-OLD-113 continues to govern evidence separation.
- **Inventory disposition:** Existing source pins SRC-OLD-047 / SRC-NEW-146 and canonical items INV-OLD-111…113 are sufficient. No new source ID or canonical INV item is justified.
- **Status map:** R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL; overall inventory remains 85% IN PROGRESS. This tranche does not justify recalculating percentages or closing a workstream.
- **Change boundary:** Updated this progress log only. No source, test, workflow, contract, inventory, extraction document, V5, or other historical document was edited.
- **Non-actions:** No test was dispatched or executed by this review; no CI rerun, build, APK, device operation, PR action, merge, schema/API change, or production-baseline change occurred.
- **Next permitted action:** Continue the remaining non-E1 branch-specific source/commit reconciliation under the Round 56 scope, then reassess R0–R9 closure readiness from explicit exit evidence. Do not claim closure or begin Stage D while the no-omission gate remains open.



## Round 047 — Classification of five previously unindexed image-diagnostic refs (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS.
- **Discovery:** Reconciled the current Build branch endpoint (101 refs: 100 on page 1 and 1 on page 2) against the preparation progress log and cumulative inventory. Five branch names were absent from both:
  - `diagnostic/image-lifecycle-trace` — head `3be88c77eadd464858cdba662a663ea073718d5f`; compare to frozen production baseline: 56 ahead / 68 behind. Paths include diagnostic workflows/probe, investigation document, and instrumentation touchpoints in app/editor/home/template.
  - `diagnostic/image-stream-resume-trace` — head `e82db3179e804140e983c5804ce403f25bd788b6`; 29 ahead / 68 behind. Paths include diagnostic workflows/probe, investigation document and home/template touchpoints.
  - `diagnostic/purple-template-lifecycle-trace` — head `756656832eaa9affede89f3b408c7d6e3b155e08`; 22 ahead / 83 behind. Paths include startup/database/template diagnostics and instrumentation touchpoints.
  - `investigation/image-lifecycle-circle-1-from-1965` — head `9dd716a18035bfe24f591c13e47b90028654ac66`; 102 ahead / 2 behind. Paths are diagnostic investigation maps/progress/probe matrix, candidate patch files and a diagnostic entry-point change.
  - `investigation/image-stream-lifecycle-predictive-back` — head `d981110ff53472f1235108ccd5dedbd7c6665187`; 111 ahead / 0 behind the frozen production baseline. Paths include the prior route-snapshotting investigation documents, route diagnostic probes, and app/editor/home/template touchpoints.
- **Classification boundary:** Branch names, changed-path sets and tip-commit messages identify these as image-lifecycle/template/route diagnostic or investigation references. This review did not inspect their probe internals, re-evaluate root-cause claims, rerun tests, or infer a new product requirement from instrumentation paths. In particular, the predictive-back branch is recorded as a separate investigation ref only; the already-settled route-snapshotting investigation is not reopened.
- **Inventory disposition:** No independent user-facing capability or owner-approved requirement was established by this bounded classification. Do not count these diagnostic refs as new product features or engine/system implementations. Their exact branch refs and classification are now recorded here to prevent omission or repeated investigation; no new canonical INV item is added.
- **Status map:** The cumulative inventory still explicitly reports R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% IN PROGRESS. No workstream meets its recorded closure status on the evidence currently available.
- **Change boundary:** Updated this progress log only. No diagnostic branch, frozen production branch, source document, inventory, extraction document, V5, functional audit register, or contract was modified.
- **Non-actions:** No root-cause analysis, probe execution, test, CI dispatch, build, APK, device operation, PR action, merge, schema/API change or production-baseline change occurred.
- **Next permitted action:** Reassess the explicit R0–R9 closure gaps and continue only those remaining source/decision reconciliations required by Stage C's no-omission gate. Do not close C or begin D while any required source or scope item remains unresolved.



## Round 048 — Owner confirmation of three independent theme modes (2026-12-25)

- **Owner decision:** Retain the existing three-mode theme model without change:
  1. **Automatic:** follows the device/system appearance.
  2. **Dark:** explicitly selects the dark theme, independently of the device appearance.
  3. **Light:** explicitly selects the light theme, independently of the device appearance.
- **Interpretation:** “Automatic + independent Dark + independent Light” is the approved product behavior. The earlier recorded constraint that dark mode must not activate merely because the device is dark applies to neither Automatic nor the explicit Dark choice; Automatic follows the system, while Dark and Light are explicit overrides.
- **Evidence boundary:** The Run #1967 source previously inspected contains `ThemeMode.system`, `ThemeMode.dark`, and `ThemeMode.light` modes and persists the selected mode. This round records the owner's intended behavior; it does not claim a fresh runtime/device test of all three selections.
- **Change boundary:** Updated this progress log only. No application code, settings UI, theme implementation, historical architecture document, V5, inventory, or other branch was modified.
- **Stage:** C remains IN PROGRESS. This decision resolves the specific theme-mode ambiguity found during source reconciliation; it does not close the Stage C no-omission gate or authorize Stage D.



## Round 049 — Legacy rollback-ref identity and dual-repository branch-name census reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. The no-omission gate remains open.
- **Current branch census:** Read-only GitHub branch enumeration returned 101 refs in the Build repository (100 on page 1 and 1 on page 2) and 35 refs in the Legacy repository.
- **Previously unindexed Legacy ref:** `rollback/version-492` points to commit `f9262d223f78e7f15d7898201ce00cb87fce2b2b`. The Build repository's `reference/baseline-2026-11-20` points to the exact same commit SHA. This is the same Git commit object, not an independent branch-specific source delta.
- **Census reconciliation:** All other current branch names from the two enumerations are already cross-referenced in the preparation extraction/progress record. The Legacy rollback alias is now classified as a historical baseline alias; it adds no independent feature, decision, source pin or implementation evidence.
- **Evidence boundary:** This round reconciles current branch names and exact commit identity only. It does not claim semantic review of every commit/file delta, complete Legacy source coverage, or closure of any R0–R9 workstream. The cumulative inventory remains OPEN at its last recorded 322 INV records / 294 SRC identifiers / 85% overall; those dated inventory figures were not recomputed by this census.
- **Scope and non-actions:** Read-only branch enumeration and commit-identity verification. No changes to source code, tests, CI, builds, APKs, device state, V5, methodology, source roadmaps, inventory, extraction document, base branch, PRs, merges or frozen production baseline. Run #1967 remains the fixed production reference.
- **Output:** Updated this progress log only on `docs/roadmap-preparation-package`.
- **Gate:** C remains IN PROGRESS; no-omission gate remains open. Phase D is not authorized.
- **Next permitted action:** Continue the remaining non-E1 branch/commit semantic reconciliation and provenance checks required by Stage C, then reassess R0–R9 closure readiness from explicit evidence. Do not reopen settled investigations or begin Stage D.


## Round 050 — Phase C inventory progress indicators clarified (2026-12-25)

- **User clarification:** The requested 0% / “لم يبدأ” indicator refers specifically to the remaining Phase C inventory work that has not yet been reached or reviewed, not to Phase C as a whole and not to Phases D–J.
- **Progress presentation:** Added visible progress bars and percentages distinguishing the previously covered inventory tranche (85%, using the last recorded snapshot) from the not-yet-reached remaining Phase C inventory tranche (0% — لم يبدأ).
- **Evidence boundary:** The 85% figure and 322 unique INV / 294 SRC counts are carried forward from the last recorded inventory snapshot; this round did not recalculate them or claim a precise remaining item count. The 0% indicator means that the not-yet-reached tranche has not started, not that all remaining Phase C work has been fully enumerated.
- **Gate:** Phase C remains IN PROGRESS; the no-omission gate remains OPEN. Phase D remains not started and blocked.
- **Change boundary:** Updated this progress log only on `docs/roadmap-preparation-package`. No inventory, extraction, methodology, V5, source, code, tests, CI, build, APK, device state, frozen production branch or Run #1967 was changed.


## Round 051 — Phase C remaining inventory grouped into R0–R9 workstreams (2026-12-25)

- **User request:** Divide the remaining Phase C inventory into groups and show a progress line for each group.
- **Grouping basis:** Used the inventory's original ten workstreams R0–R9 (§6 and §10), not a newly invented domain taxonomy. The map identifies each workstream's remaining closure work.
- **Numerical progress:** Retained only the explicitly recorded R0 91%, R1 99% and R2 99%. R3–R9 remain PARTIAL with no defensible numeric percentages in the source; they are deliberately shown as PARTIAL rather than assigned fabricated values or mislabeled 0% / “لم يبدأ”.
- **Cumulative boundary:** The last recorded 85% / 322 INV / 294 SRC snapshot is preserved without recalculation or an inferred remaining-item count.
- **Gate:** Phase C remains IN PROGRESS; the no-omission gate remains OPEN; Phase D remains blocked.
- **Change boundary:** Updated this progress log only on `docs/roadmap-preparation-package`. No inventory, extraction, methodology, V5, source roadmap, code, tests, CI, build, APK, device state, frozen production branch or Run #1967 was changed.

## Round 052 — Owner confirmation of the intentional Run #1967 template baseline (2026-12-25)
- **Owner decision:** Run #1967 is intentionally approved in its entirety, including the current programmatic exam-paper template. Its use is deliberate; it is not a temporary fallback or an unresolved deviation from the older official image template.
- **Future option boundary:** The owner may consider adding an optional switch to the older image-based official template later. This is a possible future feature only; it is not part of the current scope, does not change the present template authority, and does not authorize source or asset changes now.
- **Branch reconciliation:** feature/official-exam-template is classified as a historical implementation/reference for behavior that may inform a future optional template choice. It is not a required correction to Run #1967 and does not supersede the frozen production baseline. Its existing metadata/caption behavior remains represented by INV-OLD-139; no new canonical inventory item is inferred from this clarification.
- **Evidence boundary:** This records the owner's explicit intent. It does not claim visual equivalence between the historical JPG and PNG assets, nor does it claim fresh runtime validation of the historical branch.- **Change boundary:** Updated this progress log only on docs/roadmap-preparation-package. No source, assets, tests, CI, build, APK, device state, inventory, extraction document, methodology, V5, functional audit register, historical contract, or production branch was changed.
- **Production reference:** Run #1967 remains the fixed production reference: commit 217a9cb4169d6d64522e8ecfdbcd16417408a039; no later run or branch replaces it.
- **Gate:** Phase C remains IN PROGRESS; the no-omission gate remains OPEN; Phase D remains blocked.
- **Next permitted action:** Resume the remaining Phase C non-E1 branch/commit semantic reconciliation and provenance checks from the existing stop point. Do not reopen the resolved template-authority question or make any implementation change for the possible future optional switch.

## Round 053 — Source and CI provenance for the question-grade fallback candidate (2026-12-25)

- **Branch/PR identity:** Build branch fix/question-grade-persistence-from-216; PR #23 is OPEN, DRAFT and UNMERGED, base main, exact head f39b2195630859c5b1c219e6bd9f1c51387e94f1. PR metadata reports one changed file, one addition and zero deletions.
- **Verified source delta:** In lib/features/editor/exam_editor_page.dart, the candidate source copies result.sideLabelLeft into the reconstructed ExamElement in both the inserted and !inserted branches of _edit(). The frozen Run #1967 version of that file has no corresponding sideLabelLeft assignment in this method. This confirms a candidate change to the fallback path; it does not establish that the ordinary new-question flow reaches !inserted.
- **Exact-head CI evidence:** Build Run #1296 / ID 47175763879 is a completed successful Flutter CI run for the exact PR head. The PR remains unmerged and draft; CI success is not merge approval, product acceptance, or proof of the ordinary creation-path behavior.
- **Inventory disposition:** The underlying new-question grade omission and the uncertainty about the ordinary add path are already represented by INV-NEW-127 and related E7 records. This candidate is additional source/CI provenance for the fallback assignment, not a new independent feature or canonical defect; no new INV or SRC identifier is added.
- **Status and evidence boundary:** This bounded review does not validate persistence after app restart, prove typed canonical mark ownership, or close the wider grade/mark architecture gaps. Do not merge or cherry-pick this branch without explicit owner approval.
- **Change boundary:** Updated this progress log only on docs/roadmap-preparation-package. No source, tests, PR state, inventory, extraction document, methodology, V5, functional audit register, build, APK, device state, or frozen production baseline was changed.
- **Gate:** Phase C remains IN PROGRESS; the no-omission gate remains OPEN; Phase D remains blocked.
- **Next permitted action:** Continue the remaining Phase C non-E1 branch/commit semantic reconciliation and source-provenance checks. Do not treat this candidate or its CI run as accepted implementation evidence.

## Round 054 — Correction: duplicate re-check of an already reconciled vector A4 branch (2026-12-25)

- **Correction:** The preceding action selected `feature/vector-a4-template-engine` as though it were an uncovered branch. That was incorrect: Round 042 had already compared this branch in both repositories, recorded the same changed-path set/ahead-behind counts, and pinned its proposal as existing SRC-OLD-081.
- **Cause:** The Round 042 branch reconciliation entry was not checked before selecting the next branch. This violated the no-repeat instruction and the claim that this branch was the next uncovered source family was unsupported.
- **Limited additional observation:** A read-only re-fetch confirmed that the branch's template widget blob (`0b4ba65ae78e941bea3cac6372dae4a2d1677639`) is distinct from the Run #1967 template widget (`eb5af2c2c85ef9e1044b8dbc1ce9ab31c5639df9`). Run #1967 uses the separate `PurpleExamTemplatePainter` implementation. This reinforces the already-recorded historical-branch classification; it does not create a new feature, source requirement, or inventory item.
- **Disposition:** Do not count this re-check as new Round 56 coverage or as progress toward any R0–R9 percentage. Keep the branch's existing Round 042 / SRC-OLD-081 / INV-OLD-167 disposition. The owner's Run #1967 approval applies to the distinct production implementation and does not approve this historical branch.
- **Accountability:** The incorrect part was the selection and description of the branch as uncovered, not the underlying source hashes. The practical effect was redundant review effort and an inaccurate next-step claim. No settled test or implementation was changed.
- **Change boundary:** This correction updates this progress log only. No inventory, extraction document, methodology, V5, functional audit register, source, tests, workflows, PR, branch ref, build, APK, device state or production baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. All progress percentages remain unchanged.
- **Next permitted action:** Return to the Round 056 uncovered non-E1 source/branch reconciliation list and select only a branch family not already semantically reviewed or source-pinned. Do not repeat Round 042 or reopen the Run #1967 template decision.

## Round 055 — Current branch-name crosswalk and R0–R9 closure-readiness reassessment (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This is a bounded reassessment under the Round 56 direction; it does not close C or authorize D.
- **Current branch-name census:** A fresh read-only search returned 101 Build refs (100 on the first page and one continuation result) and 35 Legacy refs. The two repositories' current branch-name sets were cross-checked against the progress log and cumulative inventory.
- **Non-E1 branch-name disposition:** The remaining names not literally repeated in this progress log are already accounted for in the cumulative inventory or earlier branch rounds: `feature/exact-official-exam-template` is pinned as SRC-OLD-087 and was compared as a historical unmerged template alternative; `feature/question-formatting-controls` and `fix/arabic-template-overflow` were recorded in the Round 53/54 branch comparison as behind refs with no ahead-only delta. The two E1-only names `feature/e1-camera-system-acceptance` and `feature/e1-safe-area-grades` remain outside this non-E1 tranche. The newly reconciled `feature/official-exam-template` and `fix/question-grade-persistence-from-216` are already recorded in Rounds 052–053. The vector A4 branch is already covered by Round 042; the redundant re-check is explicitly excluded from progress in Round 054.
- **Coverage limitation:** This closes only the current branch-name cross-reference gap for the bounded non-E1 tranche. It does **not** prove semantic review of every commit/file delta across all 101/35 refs, complete source-tree coverage, or R0/R2/R7 closure. Branch names and path-level comparisons are not substitutes for commit/file semantic review.
- **R0 readiness:** NOT READY FOR CLOSURE. The branch-name census is current at 101/35, but the inventory's explicit exit gaps remain: exact default-branch/latest-commit/baseline identity for both repositories; exact relationship of Build `source/main` to Legacy `main`; complete file-tree/source-category census; unique decision-bearing branch disposition; issue/PR history-source coverage; and a complete source map.
- **R1 readiness:** NOT READY FOR CLOSURE. The legacy extraction remains at the carried-forward 99%; the final cross-repository source/provenance, omission, duplicate/conflict and supersession adjudication has not been issued as a completed R1 exit review.
- **R2 readiness:** NOT READY FOR CLOSURE. The legacy implementation/assets/tests/history/branch evidence remains at the carried-forward 99%; the remaining semantic source/commit review and complete provenance/acceptance crosswalk have not been demonstrated complete.
- **R3 readiness:** NOT READY FOR CLOSURE. New-repository roadmap, requirements and global architecture evidence is recorded, but final cross-source reconciliation remains pending.
- **R4 readiness:** NOT READY FOR CLOSURE. E1–E7 specifications/research/decisions/PoCs are inventoried, but the final engine-specific source/evidence reconciliation remains pending.
- **R5 readiness:** NOT READY FOR CLOSURE. The five shared systems and cross-boundary records are inventoried, but final integration/ownership/source reconciliation remains pending. Existing technical states (Document Core/Persistence OPEN, Command & History PHASE HOLD, G3 NOT MET) remain carry-forward facts; this inventory status does not imply technical closure.
- **R6 readiness:** NOT READY FOR CLOSURE. Feature requests, reference-derived capabilities, UI/template, curriculum, PDF/print, migration and deferred packages remain subject to the final omission/scope reconciliation.
- **R7 readiness:** NOT READY FOR CLOSURE. Source/test/workflow/branch/commit evidence has been reviewed in bounded tranches, but complete source-to-decision and exact evidence crosswalk is not established.
- **R8 readiness:** NOT READY FOR CLOSURE. Duplicate/supersession/conflict decisions are recorded, but the final semantic duplicate and omission adjudication remains open.
- **R9 readiness:** NOT READY FOR CLOSURE. No final completeness verdict against both repositories and all known project decision records has been issued.
- **Progress accounting:** Preserve R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% as carried-forward figures. This reassessment does not justify recalculation or a 100%/closed label for any workstream.
- **Change boundary:** Updated this progress log only on `docs/roadmap-preparation-package`. No inventory, extraction document, methodology, V5, functional audit register, source, tests, workflows, PR, branch ref, build, APK, device state or frozen production baseline was changed.
- **Gate:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. Run #1967 remains the fixed production reference.
- **Next permitted action:** Continue C by resolving the first still-open R0/R1/R2 source-baseline gap with direct repository evidence, without repeating already settled branch reviews. Do not begin D or recalculate progress until its evidence criteria are met.

## Round 056 — R0 default-branch, baseline-commit and source/main identity verification (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round resolves a bounded subset of R0's explicit exit gaps; it does not close R0 or Stage C.
- **Default branches:** Repository metadata confirms `main` as the default branch of Build `mmnmmn3232-stack/exam-editor-pro-build` and Legacy `Xhdkxnnd/exam-editor-pro`.
- **Exact current branch tips:** Read-only compare results and commit fetches establish:
  - Build `main`: `87141e2c6b0577862641814f5d233117b529d7ed`.
  - Legacy `main`: `c19c812240860829660ee26c32b1469bb970260c`.
  - Build `phase-2-engine-map`: `aa840c9237ff3f835b831c472c9efaf474b9590e`.
  - Legacy `phase-2-engine-map`: `27b93826711765e24bc46d777c784fb9f69f3b9f`.
- **Build source/main relationship:** Build `source/main` points to the exact same commit SHA as Legacy `main`: `c19c812240860829660ee26c32b1469bb970260c`. Comparing Build `source/main` with Build `main` shows Build `main` is 74 commits ahead and zero behind. This establishes `source/main` as the exact Legacy-main commit snapshot, with subsequent Build-main history beyond it; it is not an independently diverged legacy history.
- **Frozen production baseline identity:** Build `feature/purple-template-programmatic` currently points to `217a9cb4169d6d64522e8ecfdbcd16417408a039`. A direct comparison against that exact SHA returns IDENTICAL (0 ahead / 0 behind). This is the fixed Run #1967 production baseline and remains separate from Build `main` and `phase-2-engine-map`.
- **R0 exit-gap disposition:** The default-branch/latest-tip identities and the exact `source/main` ↔ Legacy `main` relationship are now verified. The remaining R0 gaps are still open: complete file-tree/source-category census; full disposition of decision-bearing branches and refs beyond the name census; complete issue/PR history-source map; and final repository/source map. No R0 percentage is recalculated.
- **Evidence boundary:** Branch comparisons establish exact ref tips, commit identity and ancestry counts. They do not constitute a complete semantic audit of all commits or a full file-tree census. No claim is made that every branch delta or issue/PR history has been inspected.
- **Change boundary:** Updated this progress log only on `docs/roadmap-preparation-package`. No inventory, extraction document, methodology, V5, functional audit register, source, tests, workflows, PR, branch ref, build, APK, device state or production baseline was changed.
- **Gate/status:** R0 remains IN PROGRESS at its carried-forward 91%; R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain unchanged. C remains IN PROGRESS; no-omission gate OPEN; D remains blocked.
- **Next permitted action:** Continue the R0 exit review with the complete repository file-tree/source-category census. If the available GitHub read interface cannot return a complete recursive tree, record that limitation and stop rather than infer completeness from sampled files.

## Round 057 — R0 recursive file-tree census capability check and blocker (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. The next R0 exit item was the complete file-tree/source-category census.
- **Capability check:** The available GitHub connector exposes per-path `fetch_file`, branch-name search, commit comparison and commit retrieval, but no recursive Git tree/list-directory action. A per-path fetch or code search cannot establish that every repository path has been enumerated.
- **Existing evidence limitation:** The inventory's earlier Build tree count of 153 paths was recorded for a bounded earlier snapshot/ref; it is not a current, dual-repository recursive census and does not establish complete Legacy tree coverage. The current branch-name counts (Build 101 / Legacy 35) are not file-tree counts.
- **Disposition:** R0's complete file-tree/source-category census is BLOCKED by the available read interface. No file count or completeness claim is inferred. Stop this subtask until a supported recursive tree source is available; do not substitute sampled `fetch_file` calls or public-web guesses for the missing repository tree evidence.
- **Remaining R0 gaps:** Complete recursive trees for both repositories; full source-category map; remaining decision-bearing ref/commit semantic reconciliation; complete issue/PR history-source map. The default-branch identities, exact branch tips and Build `source/main` ↔ Legacy `main` identity recorded in Round 056 remain verified.
- **Change boundary:** Updated this progress log only on `docs/roadmap-preparation-package`. No inventory, extraction document, methodology, V5, functional audit register, source, tests, workflows, PR, branch ref, build, APK, device state or production baseline was changed.
- **Gate/status:** R0 remains IN PROGRESS at 91%; R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain unchanged. C remains IN PROGRESS; no-omission gate OPEN; D remains blocked.
- **Next permitted action:** Do not continue the tree census through incomplete means. Resume C only when a complete recursive tree source becomes available, or proceed to another already-authorized R0/R1/R2 source task that does not depend on this missing tree evidence. Do not begin D.

## Round 058 — Correction of tree-access blocker and complete recursive tree census (2026-12-25)

- **Correction to Round 057:** The statement that the available GitHub read interface had no recursive Git-tree operation was incorrect. The GitHub connector's generic read-only `fetch` action accepts approved GitHub REST API URLs, including Git data endpoints. I had inspected the narrower named actions and failed to inspect this generic read action. The Round 057 blocker is superseded by the verified results below.
- **Permission evidence:** Repository metadata reports `pull: true` for Build and Legacy. The linked connection successfully read the Git commit and recursive tree endpoints for the exact commits below. No credential or permission change was needed.
- **Official API contract:** GitHub's Get a tree endpoint supports `?recursive=1`; a response with `truncated=false` is the complete returned tree for that commit. GitHub documents a 100,000-entry / 7 MB recursive response limit; if exceeded, subtrees must be fetched individually. This census did not return truncated results. (GitHub REST Git Trees documentation: https://docs.github.com/en/rest/git/trees)
- **Exact complete recursive census:**
  - Build frozen production baseline Run #1967, commit `217a9cb4169d6d64522e8ecfdbcd16417408a039`, tree `d9bbf886d60f1e95855263c6da7e6db95aaedf51`: `truncated=false`, 125 total tree entries = 99 files + 26 directories.
  - Build default `main`, commit `87141e2c6b0577862641814f5d233117b529d7ed`, tree `cbb1e6b76ba91bf014ff08dc4aaa5c4134d8bdf6`: `truncated=false`, 90 total entries = 69 files + 21 directories.
  - Legacy default `main`, commit `c19c812240860829660ee26c32b1469bb970260c`, tree `d0c42f3f1417caf1117779d8e2e72d7989f671b6`: `truncated=false`, 83 total entries = 62 files + 21 directories.
- **Default-branch path comparison:** Build main contains all 62 Legacy-main file paths plus seven Build-only paths. No Legacy-only path was found. Of the 62 shared paths, 49 have identical blob SHAs and 13 have different blob SHAs. The 13 differing paths are: `.github/workflows/flutter-ci.yml`, `docs/project/PROJECT_AUDIT_REGISTER.md`, `docs/project/PROJECT_HANDOFF_AND_AUDIT_REGISTER.md`, `lib/features/editor/exam_editor_page.dart`, `lib/features/editor/exam_management_pages.dart`, `lib/features/editor/question_side_panels.dart`, `lib/models/exam_document.dart`, `lib/widgets/exam_grade_grid.dart`, `lib/widgets/exam_paper_template.dart`, `test/exam_grade_grid_test.dart`, `test/models/exam_document_test.dart`, `test/question_side_panels_test.dart`, and `test/widget_test.dart`.
- **Seven Build-main-only file paths:** `.github/workflows/runner-diagnostic.yml`, `assets/images/noon_home_background.png`, `docs/BRANCHING_AND_MAIN_FREEZE_RULE.md`, `docs/architecture/PHASE-2_DOCUMENT_CORE_OWNER_DECISION_BRIEF.md`, `docs/architecture/PHASE-2_E6_ASSETS_ENGINE_ACCEPTED_CONTRACT.md`, `docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md`, and `docs/grades-investigation-document-core-handoff.md`.
- **Source-category count on Build main (69 files):** 29 Dart, 18 Markdown, 12 TTF fonts, 4 YAML workflow files, 2 YAML configuration files, 2 PNG, 1 JPG, and 1 .gitignore. Legacy main (62 files): 29 Dart, 13 Markdown, 12 TTF fonts, 3 YAML workflow files, 2 YAML configuration files, 1 PNG, 1 JPG, and 1 .gitignore. These are extension-based categories, not semantic completion judgments.
- **Scope boundary:** The census establishes complete path listings for the three exact commit trees above only. It does not establish recursive trees for every branch/ref, every historical commit, or all PR/issue attachments. It also does not prove semantic review of the 13 differing files or all commit deltas.
- **R0 disposition:** The previously blocked default-branch / frozen-production recursive tree census is now COMPLETE for the exact refs above. The broader R0 file-tree/source-category requirement remains PARTIAL until all decision-bearing refs and required historical source snapshots are mapped. The 13 shared differing files and seven Build-only files are concrete candidates for semantic provenance reconciliation, not automatically new features.
- **Accountability:** The earlier blocker resulted from inspecting only the named GitHub actions and overlooking the generic read-only `fetch` action. The error delayed the census and caused an unnecessary blocker entry; it did not reflect an actual repository permission denial. Round 057 remains in the log as a historical incorrect blocker, explicitly superseded here.
- **Change boundary:** Updated this progress log only on `docs/roadmap-preparation-package`. No inventory, extraction document, methodology, V5, functional audit register, source, tests, workflows, PR, branch ref, build, APK, device state or frozen production baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. Existing R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain unchanged pending denominator and remaining-source reconciliation.
- **Next permitted action:** Reconcile the 13 shared differing paths and seven Build-only paths against the existing source/decision inventory, one bounded group at a time, without re-reviewing already settled content or treating path differences as new requirements.


## Round 059 — Build/Legacy main Flutter CI workflow delta reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles one bounded path from the Round 058 Build-main/Legacy-main differing-path list.
- **Exact current file pins:**
  - Build `main`, commit `87141e2c6b0577862641814f5d233117b529d7ed`: `.github/workflows/flutter-ci.yml`, blob `6ac1c4294d3d011609c33ce10731be687ebbae3d`.
  - Legacy `main`, commit `c19c812240860829660ee26c32b1469bb970260c`: `.github/workflows/flutter-ci.yml`, blob `1aadb6703552af335dbb813f37ee58be86cdf75d`.
- **Content reconciliation:** The workflow triggers, Flutter setup, Android scaffold/compile-SDK/display-name steps, dependency resolution, Analyze, Test and APK build are identical. The only content delta is the APK artifact-upload stanza:
  - Legacy retains an `Upload APK` step guarded by `if: false`, with the comment that it is temporarily disabled.
  - Build removes that step and replaces it with comments stating that artifact upload is intentionally disabled to prevent Actions storage growth and may be re-enabled only after explicit approval for a release APK.
- **Provenance:** Build file history identifies commit `57975bf9dcd7a58d2402280b8b57c7348573c7c5` (message: `Disable automatic APK artifact upload`, parent `51ee6da91a6ca89da959ed16facb55f44c550aa8`) as the Build-side change. Its exact commit diff modifies only this workflow: two comment lines added and six upload-step lines removed. The Legacy file history does not contain this Build-only commit; its latest listed path change remains `3a9e3c7f81c9b5bd959000db6bdf7f39c9807058`.
- **Disposition:** Reconciled as a CI/artifact-retention policy delta, not a new editor feature or user-facing requirement. Both current main workflows have APK artifact upload disabled; Build expresses the restriction by removing the step and documenting explicit release approval as the re-enable condition. Existing inventory references SRC-NEW-158/159 cover related workflow variants, but this exact main-to-main provenance comparison creates no new INV/SRC item in this preparation round. No inference is made about successful CI execution or APK acceptance from this file comparison.
- **No-repeat check:** Prior Round 024 and existing workflow source records already discuss Flutter CI changes on the Central Theme/working branches. This round adds only the exact Build-main versus Legacy-main content and commit-provenance reconciliation; it does not count the earlier branch review again.
- **Change boundary:** This progress log only. No inventory, extraction document, methodology, V5, functional audit register, repository source/workflow, tests, PR, branch ref, build, APK, device state or frozen production baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Before selecting the next candidate, check whether `docs/project/PROJECT_AUDIT_REGISTER.md` has already been semantically reconciled in earlier rounds/inventory. If already covered, do not repeat it; move to the next uncovered Round 058 path. Continue one bounded path group at a time.


## Round 060 — E5 chemistry scope adjudication and current owner decision (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round resolves the E5 scope conflict encountered while reconciling the Round 058 shared-path list. It does not close C, R0, or the no-omission gate.
- **Question adjudicated:** The Legacy/Build-main `docs/project/PROJECT_AUDIT_REGISTER.md` retains an earlier owner-approved six-domain E5 decomposition (C1–C6): chemical notation/formulas; equations/reactions; molecular/structural representation; chemical models/diagrams/apparatus; quantitative chemistry problems; and chemistry authoring/integration. Its scope and distribution across L1/L2/L3 were recorded as owner-approved in the historical source.
- **Controlling later design evidence:** The current E5 redesign in `phase-2-engine-map`, functional audit register §8.0, explicitly states that the six-domain model is superseded for the current redesign. Its four components are: C1 Chemical Editor; C2 Formula Processor; C3 Equation Processor; C4 Validation Engine. The current release-one functions are F1 chemistry-question authoring, F2 formulas/symbols, F3 equations/reactions and F4 scientific validation. F5 feedback/reporting belongs to a shared application service, not E5.
- **Scope reconciliation:** The old six-domain taxonomy is retained as historical evidence, not deleted. It is not an active six-component requirement. Old notation/formula and equation capabilities map into current C2/C3; authoring workflow maps into current C1; validation is explicitly current C4. Molecular structures, apparatus/experiment diagrams and advanced typed quantitative chemistry are outside current F1–F4 release-one scope and remain L3-A extension candidates subject to separate approval. Cross-cutting integration responsibilities are allocated to C1 and the established shared-system/other-engine boundaries; old C6 does not justify a separate E5 integration component.
- **Owner decision now made:** On 2026-12-25, the project owner explicitly settled the current E5 scope as **C1–C4 / F1–F4** and directed continuation. This records the decision made now; it does not retroactively claim that the original 2026-11-29 replacement instruction was recovered or independently proven. The older C1–C6 approval remains a valid historical record of the earlier design and is superseded for current release-one planning by this present decision and the later redesign baseline.
- **Authority/evidence distinction:** The repository's §8.0 records the redesign as owner-approved and the OER-E5 issue #9 was issued under the project-owner account with C1–C4/F1–F4 as its requested scope. Those records corroborate the later design's formal use, but the exact original chat instruction was not recovered. The present owner instruction removes the need to spend more time recovering it.
- **No-change boundary:** No architecture/audit source, historical register, inventory, methodology, V5, engine specification, code, tests, workflows, PR, branch ref, build, APK, device state or frozen Run #1967 baseline was changed. This progress log is the only file updated, on `docs/roadmap-preparation-package`.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged; no denominator-based recalculation was performed.
- **Next permitted action:** Continue the Round 058 path reconciliation with the next uncovered shared differing path, `docs/project/PROJECT_HANDOFF_AND_AUDIT_REGISTER.md`. Do not re-review the already reconciled `PROJECT_AUDIT_REGISTER.md` or reopen E5 scope absent a new explicit owner direction.


## Round 061 — E5-specific reconciliation within the handoff-register path (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This is a bounded E5-only reconciliation of one path from the Round 058 differing-path list; it does not close the entire path or Stage C.
- **Exact source pins:** Build main, commit 87141e2c6b0577862641814f5d233117b529d7ed, file docs/project/PROJECT_HANDOFF_AND_AUDIT_REGISTER.md, blob 4ef505a95c973bac4e799b5fc04a46b5c02d6bba; Legacy main, commit c19c812240860829660ee26c32b1469bb970260c, same path, blob 7d8e54fddf0ba63b907ce2897ce9527a557eb6fe.
- **Bounded content comparison:** Build file has 1,019 lines and Legacy file 961 lines. Exact line-set comparison found 44 Build-only lines and one Legacy-only repository-identity line. The Build-only E5 additions are the 2026-11-29 entries “E5 functional domains C1–C6 defined” and “E5 maturity-level allocation approved”; they repeat the earlier six-domain taxonomy and its L1/L2/L3 allocation. They do not provide a later C1–C4 redesign or a new current-release scope.
- **E5 disposition:** These handoff entries are valid historical records of the earlier C1–C6 design and owner approval. They are superseded for current release-one planning by the later controlling E5 redesign in phase-2-engine-map §8.0 and by the explicit current owner decision recorded in Round 060: C1–C4 / F1–F4. No separate six-domain implementation commitment is carried forward. This is an E5-specific disposition only; the remaining Build-only handoff additions concerning repository authority, E3, and the 2026-12-05 UI placeholder have not been adjudicated by this round.
- **Coverage limitation:** Line-set comparison identifies additions/removals but does not establish semantic equivalence or complete reconciliation of the entire 1,019/961-line documents. The path remains partially reconciled; do not mark it complete or count all its differences as settled.
- **No-change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No handoff/audit register, inventory, methodology, V5, functional audit register, source, tests, workflows, PR, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Continue reconciling the next uncovered Round 058 differing path, lib/features/editor/exam_editor_page.dart, using exact Build-main and Legacy-main source pins. Preserve the unresolved non-E5 additions in this handoff file for a later bounded pass; do not describe this path as fully reconciled.


## Round 062 — Build/Legacy main exam_editor_page.dart source-delta reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles one source path from Round 058; it does not close the path's wider feature provenance or Stage C.
- **Exact source pins:** Build main commit 87141e2c6b0577862641814f5d233117b529d7ed, blob 1a0fa172575f698df57c84d849b73b47224f68bd; Legacy main commit c19c812240860829660ee26c32b1469bb970260c, blob a88a8bc4c8b53c22fdd5c90bf4592d1c5cea96c5.
- **Verified content deltas:**
  1. Build adds a document-wide question-count getter. It counts each non-empty questionGroupId once across all pages and counts each question without a group ID individually.
  2. Build preserves questionGrades when reconstructing ExamSheetSettings in the two inspected logo-change/reset paths, and passes questionGrades from the returned settings result.
  3. Build passes allPages and the document-wide questionCount into ExamPaperTemplate.
  4. Build passes questionCount and pageCount into ExamSheetSettingsPage.
  5. Build adds centerTitle and a forced RTL title wrapper with the Arabic fallback “اسم الامتحان”; Legacy used AppLocale.text with “امتحان” / “Exam”. This is a source-level localization/title behavior difference; no runtime regression is inferred.
  6. Build wraps the bottom editor action row in SafeArea(top: false); Legacy used the Container/Row without that SafeArea wrapper.
- **Bounded comparison method:** The two exact file versions contain 1,456 Build lines and 1,421 Legacy lines. A line-sequence diff identified the additions/removals above. The diff is source comparison only; no tests, compilation, runtime, device, PDF or print verification was performed.
- **No-repeat boundary:** Earlier Round 053/related records discuss a distinct candidate-branch change that copies sideLabelLeft in an edit fallback path. That is not the same as this exact Build-main versus Legacy-main file delta and is not re-counted or re-adjudicated here. The progress log contains no earlier reconciliation of the questionCount/questionGrades/SafeArea/title delta as a whole.
- **Disposition:** The Build-main source has a document-wide question-count path, grade-setting preservation additions, template/settings-page count inputs, a title/localization change and bottom SafeArea protection relative to Legacy main. Their intended product acceptance, full provenance, related model/widget/test coverage and current production relevance are not established by this file alone. Do not promote these differences to approved requirements or claim they are present in frozen Run #1967.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No source, test, workflow, inventory, architecture register, methodology, V5, PR, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Continue the Round 058 differing-path reconciliation with lib/features/editor/exam_management_pages.dart. First check prior progress/inventory coverage, then compare the exact Build-main and Legacy-main source pins; do not infer behavior from filenames or this file's call sites alone.


## Round 063 — Build/Legacy main exam_management_pages.dart reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles one Round 058 shared source path against the existing decision/feature inventory.
- **Exact source pins:** Build main commit 87141e2c6b0577862641814f5d233117b529d7ed, blob fcd670e093640db457153a303d9e596bfcc621f0; Legacy main commit c19c812240860829660ee26c32b1469bb970260c, blob caf366347279c8e797b28056e986d4d0cee3db42.
- **Verified content delta:** Build adds questionCount/pageCount constructor inputs; editable lower-strip question/grade labels; preservation of the legacy questionGrades list with an explicit comment that capsule labels are authoritative; and explanatory text that grades are displayed from side capsules. Legacy instead contains explanatory text that numeric grade cells remain blank for handwriting. Build's questionCount/pageCount fields are declared but have no read/use within this file; no behavior is inferred from those unused inputs.
- **Existing inventory crosswalk (no duplicate IDs):**
  - INV-NEW-131 already records the PR #1 → PR #3 grade-entry relocation: the formatting-page positional grade fields/questionGrades path was removed and grade entry moved to the question editor's side-label/capsule path. The exact Build-main blob fcd670e093640db457153a303d9e596bfcc621f0 is already pinned in that inventory record.
  - INV-NEW-132 already records current-main lower-strip labels and visible side-label grade capsules, and the conflict with protected Requirements v1.2 REQ-LAYOUT-004/005 handwriting regions.
  - INV-NEW-128 already records the current-main gap in migrating legacy positional questionGrades to stable question identities; retaining the old list in this settings form does not prove that migration.
- **Disposition:** The material grade-entry/template delta is already represented by INV-NEW-128/131/132 and is not a new requirement or new source identifier. The unused questionCount/pageCount inputs are a bounded source observation only, not an accepted requirement or proven defect. The legacy handwritten-blank wording remains historical evidence of the earlier behavior; no template amendment or owner waiver is inferred from the code.
- **No-repeat boundary:** The inventory's existing PR #1/PR #3 and current-main findings are reused as the controlling crosswalk; no re-counting or duplicate INV/SRC identifiers are introduced. The earlier Round 062 exam_editor_page.dart observations remain a separate file delta.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No inventory, requirements document, audit register, code, tests, workflows, PR, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Reconcile the next Round 058 shared differing source path, lib/features/editor/question_side_panels.dart, after checking its prior progress/inventory coverage and pinning both exact main-branch blobs.


## Round 064 — Build/Legacy main question_side_panels.dart reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles one Round 058 shared source path against the existing inventory.
- **Exact source pins:** Build main commit 87141e2c6b0577862641814f5d233117b529d7ed, blob 4e93b0e38e7b2c4551908800b5927d9cf81ab7f7; Legacy main commit c19c812240860829660ee26c32b1469bb970260c, blob 77450ea81c93444b9c84937da786915731133b29.
- **Verified content delta:** Build adds an import of ExamGradeGridLayout and a formatGradeCapsule helper. The painter now derives the visible grade-capsule label by passing source.sideLabelLeft through ExamGradeGridLayout.formatGradeLabel, then places that formatted value in the grade-side capsule according to the Arabic/English layout. Legacy paints source.sideLabelLeft directly. The existing question-number label selection remains in the opposite capsule. The panel geometry, dimensions, coordinates and separator calculations are unchanged in this file delta.
- **Existing inventory crosswalk:** SRC-NEW-041 already pins the exact Build-main source blob. INV-NEW-126 already records that current main uses free-form string sideLabelLeft as the visible grade source rather than a typed canonical Question/Part mark; the formatter is presentation logic and does not change that underlying storage/ownership fact. INV-NEW-132 and protected REQ-LAYOUT-005 already record the unresolved conflict between a visible left-side grade capsule and the approved blank handwriting region.
- **Disposition:** This is an existing grade-capsule presentation/source-path change, not a new mark model, canonical mark owner, template amendment, or production acceptance. It is fully cross-referenced to existing SRC/INV records; no duplicate identifier is created. No owner authorization to populate the protected blank handwriting capsule is inferred.
- **Evidence boundary:** Source comparison only. No test execution, CI, compilation, runtime, Android, PDF or print verification was performed in this round.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No inventory, requirement, source, test, workflow, architecture register, methodology, V5, PR, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Reconcile the next Round 058 differing path, lib/models/exam_document.dart, after checking prior progress/inventory coverage and pinning both exact main-branch blobs.


## Round 065 — Build/Legacy main exam_document.dart model reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles one Round 058 shared model path against existing inventory records.
- **Exact source pins:** Build main commit 87141e2c6b0577862641814f5d233117b529d7ed, blob 3f187ada91b1eeca2d02df80b0d4cf0d174358be; Legacy main commit c19c812240860829660ee26c32b1469bb970260c, blob 2a12f0a849f459bd6c351db05c94ed9747bc14a0.
- **Verified content delta:** Build adds persisted settings fields lowerStripQuestionLabel and lowerStripGradeLabel, plus questionGrades as a positional List<int?>. The fields are included in toMap/fromMap; questionGrades values are normalized from integral numeric/string-compatible values to nullable integers. Legacy main has none of these three fields.- **Existing inventory crosswalk:** SRC-NEW-042 already pins the exact Build-main model blob. INV-NEW-108 records the current generic ExamElement/questionGroupId model gap against the approved typed E7 target. INV-NEW-128 records that positional questionGrades is not migrated to stable question identities. INV-NEW-132 records the lower-strip labels and their conflict with protected blank handwriting regions. These existing records cover the material additions and their unresolved acceptance/architecture implications.
- **Disposition:** The positional integer list is not a typed canonical Question/Part mark model and does not establish stable identity association or migration. The two lower-strip label fields are persisted presentation settings, not proof of an approved template amendment. No new requirement or INV/SRC identifier is needed; no duplicate record is created.
- **Evidence boundary:** Model source inspection only. No serialization round-trip test, migration test, CI, runtime, device, PDF or print verification was performed in this round.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No inventory, model, test, template, requirements document, audit register, methodology, V5, PR, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.- **Next permitted action:** Reconcile the next Round 058 differing source path, lib/widgets/exam_grade_grid.dart, after checking prior progress/inventory coverage and pinning both exact main-branch blobs.


## Round 066 — Build/Legacy main exam_grade_grid.dart reconciliation (2026-12-25)
- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles one Round 058 shared source path against the current inventory and protected-template records.
- **Exact source pins:** Build main commit 87141e2c6b0577862641814f5d233117b529d7ed, blob 057fe8c511554326fb44ad7885405099eacad052; Legacy main commit c19c812240860829660ee26c32b1469bb970260c, blob 7c3388e98e53736178a022bcf413477ec4cdcf9c.
- **Verified content delta:** Build expands the grade-grid helper from a fixed label/value layout to explicit page-aware inputs (totalPages, questionCount, questionGradeLabels), computes page/final-page labels and totals, formats numeric/free-form grade labels, and parses leading integers for totals. It also adds effectiveGradeCount(questionCount, pageCount). The 9×3 physical cell geometry remains explicitly represented. Legacy main contains the earlier fixed seven-question label layout and positional grade list path.
- **Existing inventory crosswalk:**
  - SRC-NEW-037 pins the exact Build-main grade-grid source blob.  - INV-NEW-125 records the fixed seven-per-page ordinal/index assumption and its mismatch with variable Page Flow.
  - INV-NEW-129 records the unconditional six-question-slot reservation on the final multi-page grid and possible displacement/omission of a real seventh question.
  - INV-NEW-126 records free-form sideLabelLeft grade strings and their formatting/total-parsing limitations versus the approved typed integer mark model.
  - INV-OLD-146 and INV-OLD-051 preserve the protected 9×3 geometry and semantic handwriting-cell roles; implementation changes do not authorize geometry or handwriting-region changes.
- **Additional bounded observation:** effectiveGradeCount is declared in the Build file but has no call site within that file. Its use elsewhere in the repository was not established in this bounded check; no behavior or defect is inferred from that absence.
- **Disposition:** The substantive current-main grade-grid behavior and its known requirement/architecture conflicts are already captured by the cited INV/SRC records. No duplicate requirement or source identifier is created. The source delta does not establish acceptance of the dynamic grid behavior, a template amendment, or implementation readiness.
- **Evidence boundary:** Source/inventory reconciliation only. No tests, compilation, CI, runtime, Android, PDF or print verification was performed.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No inventory, grade-grid source, template, model, test, requirement, audit register, methodology, V5, PR, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Reconcile the next Round 058 differing source path, lib/widgets/exam_paper_template.dart, after checking prior progress/inventory coverage and pinning both exact main-branch blobs.


## Round 067 — Build/Legacy main exam_paper_template.dart reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles one Round 058 shared template path against existing requirements and inventory records.
- **Exact source pins:** Build main commit 87141e2c6b0577862641814f5d233117b529d7ed, blob 9c011945b39ed1af07630b5381fbae467386dd35; Legacy main commit c19c812240860829660ee26c32b1469bb970260c, blob bf0263ae8fa30319a7ba853260e62b277494361a.
- **Verified content delta:** Build imports AppLocale and QuestionSidePanels; accepts allPages and questionCount; projects page-aware grade-grid values through ExamGradeGridLayout; derives capsule grade labels from logical-question sideLabelLeft values; and paints entered/computed values into the existing grade-grid row-two cells. Build also paints the two lower instruction-strip side labels for Arabic sheets, while retaining the center instruction phrase. Legacy explicitly leaves those two side fields blank for handwritten notes. Build adds UI-language and question-count inputs to painter invalidation.
- **Existing inventory crosswalk:** SRC-NEW-038 pins the exact Build-main template blob. INV-NEW-125/129 record the page-index/final-page grade-grid limitations; INV-NEW-126 records sideLabelLeft as a free-form display source rather than a typed canonical mark; INV-NEW-128 records the unresolved positional legacy-grade migration gap; INV-NEW-132 records the visible lower-strip labels and side-grade capsule conflict with REQ-LAYOUT-004/005; INV-OLD-146/148 preserve the protected 9×3 grid and template-geometry invariants. The inventory also records that code changes alone do not amend the protected template.
- **Disposition:** The Build template's dynamic grade projection and visible lower-strip labels are already represented by existing source/requirement conflict records. This round creates no duplicate INV/SRC identifier and does not infer owner approval for populating the protected handwriting regions. The known REQ-LAYOUT-004/005 conflict remains OPEN as already recorded; it is not a newly discovered decision or an authorization to change the frozen template.
- **Evidence boundary:** Exact source and inventory reconciliation only. No render test, test execution, CI, compilation, Android, PDF or print verification was performed.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No template, model, grade grid, inventory, requirements document, audit register, test, workflow, methodology, V5, PR, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Reconcile the next Round 058 differing test path, test/exam_grade_grid_test.dart, after checking prior progress/inventory coverage and pinning both exact main-branch test blobs.


## Round 068 — Build/Legacy main exam_grade_grid_test.dart reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles one Round 058 shared test path; it records authored test content, not test execution.
- **Exact source pins:** Build main commit 87141e2c6b0577862641814f5d233117b529d7ed, blob 3739628b584e5202902fece1c0984e91dd626c69; Legacy main commit c19c812240860829660ee26c32b1469bb970260c, blob 68da0983c16a84dbe6767afcf87bb26fac32653c.
- **Verified test-content delta:** Build expands the test file from 60 to 212 lines. It adds five approved score-grid layout scenarios (single-page, first/final page of two-page, middle/final page of three-page), page subtotal/overall-total updates, blank third-row checks, effectiveGradeCount capacity checks, Arabic singular/dual/plural wording, capsule-label-to-grid projection and numeric-prefix total parsing, settings serialization round-trip for questionGrades, Arabic grid labels in English UI, and RTL physical-cell ordering/geometry assertions. Legacy contains fixed page-one/page-two/page-three label tests and basic Arabic/RTL layout assertions.
- **Existing inventory crosswalk:** INV-NEW-125 records that current-main tests still do not cover the actual variable Page Flow 5→6 ordinal transition; the added scenarios use fixed 7/13/20-style page distributions and do not close that gap. INV-NEW-129 records the final-page six-slot behavior tested by the current layout. INV-NEW-126 records the free-form capsule-label display and numeric-prefix-only total behavior reflected by the added tests. INV-OLD-146 preserves the fixed 9×3 grid/handwriting geometry. SRC-OLD-101 pins the Legacy test blob; SRC-NEW-143 is a separate PR #2 candidate test source, not this Build-main test file.
- **Disposition:** The Build-main file contains a broader authored test suite for its current grade-grid implementation, but this round did not execute it and does not establish CI status or acceptance. The tests do not supersede the known dynamic-page ordinal gap, typed-mark ownership gap, migration gap or protected handwriting-region conflict. No duplicate INV/SRC identifier is introduced.
- **Evidence boundary:** Static test-source inspection only. No test command, CI run, build, APK, device, PDF or print verification was performed.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No test, implementation, inventory, requirement, audit register, workflow, methodology, V5, PR, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Reconcile the next Round 058 differing test path, test/models/exam_document_test.dart, after checking prior progress/inventory coverage and pinning both exact main-branch test blobs.


## Round 069 — Build/Legacy main exam_document_test.dart reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles one Round 058 shared test path; it records authored test assertions, not execution.
- **Exact source pins:** Build main commit 87141e2c6b0577862641814f5d233117b529d7ed, blob de912cea9bd18df5e72d4fa8e003cd02f5c8e30d; Legacy main commit c19c812240860829660ee26c32b1469bb970260c, blob 9e6694d9c2a3bb12cae648a00c33d8c16da1cce7.
- **Verified content delta:** Build adds four lines to the model serialization test: it initializes lowerStripQuestionLabel and lowerStripGradeLabel with non-default Arabic values and asserts both survive ExamDocument serialization/deserialization. No other line-set additions/removals were found.
- **Existing inventory crosswalk:** SRC-NEW-042 pins the Build-main model that introduced these persisted settings fields; INV-NEW-132 records their current-main presentation use and unresolved conflict with protected blank handwriting regions. The test adds authored round-trip coverage for those two fields only; it does not establish migration from earlier schemas, template authorization, editor workflow acceptance or broader question-grade identity integrity.
- **Disposition:** This is narrow authored serialization coverage for two settings strings. It does not close the known migration/typed-mark/template conflicts and does not create a new product requirement. No duplicate INV/SRC identifier is introduced.
- **Evidence boundary:** Test-source inspection only. No test execution, CI, build, APK, runtime, Android, PDF or print verification was performed.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No test, model, inventory, requirements document, audit register, workflow, methodology, V5, PR, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Reconcile the next Round 058 differing test path, test/question_side_panels_test.dart, after checking prior progress/inventory coverage and pinning both exact main-branch test blobs.


## Round 070 — Build/Legacy main question_side_panels_test.dart reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles one Round 058 shared test path; authored assertions are not represented as executed evidence.
- **Exact source pins:** Build main commit 87141e2c6b0577862641814f5d233117b529d7ed, blob 30d64c1ee4d366acf7c7a722844b97d2e1415b1a; Legacy main commit c19c812240860829660ee26c32b1469bb970260c, blob 73d799642a3cdfccc665b0af4fe0642fe24a9189.
- **Verified content delta:** Build adds one test covering grade-capsule wording for Arabic singular, dual and plural values, English singular/plural values, and empty input. The rest of the 230-line Build test file matches the 219-line Legacy test content apart from that added test.
- **Existing inventory crosswalk:** INV-NEW-126 records the current free-form sideLabelLeft grade source and formatting/total-parsing limitation. INV-NEW-132 and INV-OLD-053 preserve the unresolved protected blank-handwriting-region conflict. SRC-OLD-100 pins a separate Legacy branch test blob; it is not the Build-main test blob reviewed here.
- **Disposition:** The added test is authored presentation-format coverage for the grade capsule. It does not establish a typed canonical mark model, integer-only input enforcement, protected-template authorization, execution, CI or production acceptance. The main test blob is pinned in this progress record; no new INV identifier is required.
- **Evidence boundary:** Static test-source comparison only. No test execution, CI, build, APK, device, PDF or print verification was performed.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No test, implementation, inventory, requirement, audit register, workflow, methodology, V5, PR, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Reconcile the remaining Round 058 shared test path, test/widget_test.dart, after checking prior progress/inventory coverage and pinning both exact main-branch test blobs.


## Round 071 — Build/Legacy main widget_test.dart reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles one Round 058 shared test path; test-source assertions are not execution evidence.
- **Exact source pins:** Build main commit 87141e2c6b0577862641814f5d233117b529d7ed, blob 709dc44773050e68b86d0b1a4d9029918e50ab55; Legacy main commit c19c812240860829660ee26c32b1469bb970260c, blob 534c2f92363730622e8e03765f917fae880b8a61.
- **Verified content delta:** Build adds an AppLocale import and widget tests for custom lower-strip question/grade labels appearing in the semantics label, plus a test that lower-strip label language follows the exam-content language rather than the application UI language. The test sets app locale to Arabic with an English exam and to English with an Arabic exam, then checks the semantic labels and preservation of the fixed Arabic instruction phrase.
- **Existing inventory crosswalk:** INV-NEW-132 already records the current-main lower-strip label behavior and its unresolved conflict with REQ-LAYOUT-004's protected blank handwriting boxes. INV-NEW-147 records owner-approved school identity/template personalization direction bounded by immutable template geometry and handwriting fields. The new widget assertions exercise current semantics but do not amend either requirement or close the template conflict.
- **Disposition:** Additional authored widget coverage exists for lower-strip label semantics and language separation. It is not evidence that the tests ran, that actual rendered/PDF/printed output passed, or that the protected blank regions were formally amended. No duplicate INV identifier is created.
- **Evidence boundary:** Static test-source comparison only. No test execution, CI, build, APK, device, PDF or print verification was performed.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No test, template, inventory, requirement, source, workflow, audit register, methodology, V5, PR, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** The Round 058 path census has now been inspected for all 13 shared differing paths, but two documentation paths were reconciled only for their E5-specific entries. Continue their remaining content/provenance crosswalk against existing records before declaring the 13-path tranche complete; then reconcile the seven Build-only paths. Do not count either documentation path as fully reconciled yet.


## Round 072 — Full semantic disposition of PROJECT_AUDIT_REGISTER.md Build/Legacy main delta (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round completes the remaining non-E5 semantic reconciliation for one Round 058 shared documentation path.
- **Exact source pins:** Build main blob f41137dd26af2adb6eab84f0b8d3c7e2132a8c0b (1,613 lines); Legacy main blob 99a4e017a9b2815d9b02fb504287358cc532b834 (1,340 lines). Exact line-set comparison found 202 Build-only lines and one Legacy-only line, the latter being only the repository identity in the header.
- **Build-only content groups and crosswalk:**
  1. The added E3 Sections 35.1–35.8 record mathematical-editor/symbolic-core/rendering boundaries, D maturity levels, calculus deferral, CAS/technology evidence gates and Phase 2/Phase 3 separation. Existing inventory INV-NEW-082/083 and INV-NEW-140 cover the controlling E3 ownership/scope/technology posture; the added section is an expanded historical audit record, not a new engine or permission to select a CAS or implement E3 in Phase 2.
  2. The added E5 Section 36 records the former C1–C6 taxonomy and L1/L2/L3 allocation. Round 060 and inventory INV-NEW-015 establish current release-one scope as C1–C4/F1–F4; the older six-domain section remains historical and non-controlling for current release-one planning. No old C5/C6 implementation requirement is carried forward by inertia.
  3. The 2026-12-05 disabled image-action placeholder note records a branch-local, non-interactive toolbar placeholder and an Actions run that was still in progress at the time of the note. The branch family fix/question-reflow-grade-grid-drag-drop was already reviewed as an alternate historical feature branch in earlier preparation work; this note is not current-main or Run #1967 production acceptance and does not establish a working image-insertion feature.
- **Disposition:** All 202 Build-only lines are accounted for within the three groups above. The path is reconciled for this Build-main/Legacy-main delta. E3 and E5 records are cross-referenced to existing inventory decisions; the image placeholder is historical branch-status evidence. No new product requirement or duplicate INV/SRC identifier is introduced.
- **Evidence boundary:** Documentation/source-history reconciliation only. No branch/commit/CI re-execution, image workflow test, build, APK, device, PDF or print verification was performed.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. Neither audit register, E3/E5 specification, inventory, image workflow, source, test, CI, methodology, V5, PR, branch ref, build, APK, device state nor frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Complete the remaining non-E5 content/provenance crosswalk for docs/project/PROJECT_HANDOFF_AND_AUDIT_REGISTER.md. Its E5-specific entries were already adjudicated in Rounds 060–061; do not repeat that work.


## Round 073 — Full semantic disposition of PROJECT_HANDOFF_AND_AUDIT_REGISTER.md Build/Legacy main delta (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round completes the remaining non-E5 semantic reconciliation for the second Round 058 shared documentation path.
- **Exact source pins:** Build main blob 4ef505a95c973bac4e799b5fc04a46b5c02d6bba (1,019 lines); Legacy main blob 7d8e54fddf0ba63b907ce2897ce9527a557eb6fe (961 lines). Exact line-set comparison found 44 Build-only lines and one Legacy-only repository-identity line.
- **Build-only content groups and crosswalk:**
  1. The 2026-11-25 repository-authority/migration note states Build is the active working repository and Legacy is reference/backup only, and records a roadmap-copy hash. This aligns with the established repository guardrails and Round 056's verified Build source/main ↔ Legacy main identity; it does not authorize changes to Legacy or merge histories.
  2. The 2026-11-29 E3 audit note records the mathematical editor, symbolic/linear-algebra core and rendering split; D levels; calculus deferral; CAS evaluation deferral; and Phase 2 versus Phase 3 boundaries. These are cross-referenced to existing INV-NEW-082/083/140 and the detailed E3 source section reconciled in Round 072.
  3. The 2026-11-29 E5 six-domain scope and maturity-allocation notes are historical records of the former C1–C6 model. Round 060's current owner decision and INV-NEW-015 control current release-one planning at C1–C4/F1–F4.
  4. The 2026-12-05 disabled image-action placeholder note is a branch-local status snapshot for fix/question-reflow-grade-grid-drag-drop. The branch family was already reviewed as an alternate historical branch; the note says the action is disabled and the cited CI run was still in progress at that time. It does not establish image insertion, current-main integration or Run #1967 acceptance.
- **Disposition:** All 44 Build-only lines are accounted for within these four groups. The path is reconciled for the Build-main/Legacy-main delta. No new product requirement or duplicate INV/SRC identifier is introduced.
- **Evidence boundary:** Documentation and existing crosswalk reconciliation only. No branch/commit/CI re-execution, image workflow test, build, APK, device, PDF or print verification was performed.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. Neither handoff register, roadmap, inventory, E3/E5 specification, image workflow, source, tests, CI, methodology, V5, PR, branch ref, build, APK, device state nor frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** The 13 shared differing paths from Round 058 are now semantically reconciled, with no new source identifiers or requirements added. Proceed to the seven Build-main-only paths, beginning with .github/workflows/runner-diagnostic.yml, and reconcile each against existing workflow/diagnostic evidence without running it.


## Round 074 — Build-main-only runner-diagnostic workflow reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles one of the seven Build-main-only paths from Round 058.
- **Exact source pin:** Build main commit 87141e2c6b0577862641814f5d233117b529d7ed; .github/workflows/runner-diagnostic.yml blob 971acdc5f802468957a2f63196684b46520ed184.
- **Verified workflow scope:** The workflow is named Runner Diagnostic. It triggers on a push to main only when this workflow file changes, or by manual workflow_dispatch. It requests contents:read and runs a five-minute ubuntu-latest job that prints runner identity/environment and checks installed Git and Java versions. It does not check out the application, resolve Flutter dependencies, analyze/test/build the app, upload artifacts, or mutate repository contents.
- **Existing crosswalk:** Earlier progress rounds already classify the diagnostic/image-lifecycle branch family as diagnostic/investigation evidence rather than product features or production implementation. No existing inventory source record was found for this exact runner-health workflow path.
- **Disposition:** Build-only operational runner-capacity diagnostic; no product requirement, app implementation, test-suite result, release evidence or production acceptance. No new INV/SRC identifier is introduced by this preparation record.
- **Evidence boundary:** Workflow source inspected only. No workflow was dispatched or run; no claim is made about current runner availability or a successful diagnostic result.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No workflow, source, tests, branch ref, PR, build, APK, device state, inventory, methodology, V5 or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Reconcile the next Build-main-only path, assets/images/noon_home_background.png, by checking its exact blob/size and existing asset provenance records; do not modify or replace the asset.


## Round 075 — Build-main-only noon_home_background.png asset reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles one of the seven Build-main-only paths from Round 058.
- **Exact source pin:** Build main commit 87141e2c6b0577862641814f5d233117b529d7ed; assets/images/noon_home_background.png blob 70c471c7369fa15a5205333ed802f248c5de2b9c.
- **Verified asset metadata:** PNG, 1,453 × 1,083 pixels; decoded byte length 1,940,404. The image is a Build-main-only path relative to Legacy main.
- **Usage/provenance check:** GitHub code search for the exact filename returned no matching default-branch code references. The Build-main pubspec.yaml blob 7e839baf2536f905bdb1296ec49e1943a3a81ea9 contains no registration of this asset. No matching asset record was found in the existing Phase 2/3 inventory.
- **Disposition:** On the inspected Build-main snapshot this is an unregistered, unreferenced image asset. Its visual content, intended purpose, historical origin, licensing and relation (if any) to other home-screen images are not established by this metadata/source-reference check. Do not infer that it is the current home background, do not add it to the asset bundle, and do not delete/replace it.
- **Evidence boundary:** Metadata, code-search and pubspec inspection only. The image was not visually inspected; no app runtime, build, APK, device or screenshot comparison was performed.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No image asset, pubspec, source, inventory, test, workflow, requirements document, methodology, V5, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Reconcile the next Build-main-only path, docs/BRANCHING_AND_MAIN_FREEZE_RULE.md, against the already-established branch/freeze guardrails; do not change branch refs or apply any branch operations.


## Round 076 — Build-main-only branching/main-freeze rule reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles one of the seven Build-main-only documentation paths.
- **Exact source pin:** Build main commit 87141e2c6b0577862641814f5d233117b529d7ed; docs/BRANCHING_AND_MAIN_FREEZE_RULE.md blob bed23ed444fdb129f39d4071e1718a0604ac7b20.
- **Verified document content:** The rule prohibits implementation changes, prototype merges/cherry-picks and prototype builds on Build main; requires isolated working branches; prohibits APK uploads without explicit approval; and defines an exact user phrase to reopen main. It also describes main as the temporarily successful full-version baseline during an initial/prototype-version period.
- **Current-authority reconciliation:** The prohibitions on unapproved main changes, merges/cherry-picks and APK uploads are compatible with the current conservative repository guardrails and remain safe restrictions; no such action was taken. The document's description of main as the current full-version production baseline and its initial/prototype-version framing are historical and do not supersede the later owner-selected frozen production reference: feature/purple-template-programmatic at Run #1967 / commit 217a9cb4169d6d64522e8ecfdbcd16417408a039. Current preparation work remains documentation-only on docs/roadmap-preparation-package.
- **Disposition:** Retain this Build-only document as historical governance evidence. Do not use it to redefine the production baseline, reopen main, or infer permission for branch operations. Its conservative no-main-mutation restriction is not relaxed by this reconciliation. No document correction is made because only the progress log is editable in the current preparation scope.
- **Evidence boundary:** Source/document comparison only. No branch refs, PRs, merges, cherry-picks, builds, APKs or device state were changed or tested.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No branching rule, branch, workflow, source, inventory, methodology, V5, PR, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Reconcile the next Build-main-only document, docs/architecture/PHASE-2_DOCUMENT_CORE_OWNER_DECISION_BRIEF.md, against the existing Document Core decision and inventory records without reopening settled Core ownership decisions.


## Round 077 — Build-main-only Document Core owner-brief path reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles one Build-main-only path from the Round 058 census.
- **Exact source pins:** Build main commit 87141e2c6b0577862641814f5d233117b529d7ed, path docs/architecture/PHASE-2_DOCUMENT_CORE_OWNER_DECISION_BRIEF.md, blob e69de29bb2d1d6434b8b29ae775ad8c2e48c5391; phase-2-engine-map same path, blob 25bd3f91f4a08fe0f92b7268ecdd1af53adee2e1.
- **Verified state:** The Build-main file is zero bytes (empty-blob SHA e69de29...). The populated 35,040-character decision brief exists on phase-2-engine-map and is already pinned as SRC-NEW-077 in the existing inventory. Its final assessment explicitly keeps Document Core OPEN and does not accept closure; its thirteen OER requests remain PREPARED — NOT ISSUED.
- **Disposition:** The Build-main-only path contributes no decision or requirement content. Do not mistake the empty main-branch placeholder for the populated phase-2-engine-map brief, and do not infer that the brief was migrated to main. Existing Core ownership/closure decisions remain controlled by the phase-2-engine-map sources and the inventory crosswalk. No document is populated or modified.
- **Evidence boundary:** Exact blob/content-length verification and existing inventory cross-reference only. No Core audit, evidence request, implementation, test, CI, build or runtime work was reopened.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No decision brief, Core matrix, inventory, source, test, workflow, methodology, V5, PR, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Reconcile the next Build-main-only path, docs/architecture/PHASE-2_E6_ASSETS_ENGINE_ACCEPTED_CONTRACT.md, by checking its exact main blob against the phase-2-engine-map source and existing E6 contract/closure records. Do not populate the main placeholder or reopen E6 audit closure.


## Round 078 — Build-main-only E6 accepted asset contract reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles one Build-main-only contract path against its exact source and existing E6 audit records.
- **Exact source pin:** Build main commit 87141e2c6b0577862641814f5d233117b529d7ed; docs/architecture/PHASE-2_E6_ASSETS_ENGINE_ACCEPTED_CONTRACT.md blob 20eda9c1c6d928f11628b6cff5772b383fd17ff6 (14,024 characters). The path is absent on phase-2-engine-map; this does not mean the accepted contract is absent from the project, because the controlling contract is on Build main.
- **Existing source/inventory crosswalk:** SRC-NEW-019 pins this exact Build-main blob. INV-NEW-046…051 capture AssetId identity, import-by-copy, staged integrity-safe import, relationship-aware deletion, 30-day managed-asset trash and manifest-plus-bytes backup/restore. INV-NEW-053 records the owner-approved E6 L1/L2/L3 allocation and 39 test specifications; INV-NEW-054 preserves the mandatory L1 backup round-trip and L2 image-editing safeguards. Earlier Round 038 also verified the accepted contract's authority and identical blob on fix/ci-isolate-root-analysis-2026-12-01.
- **Open issue preserved:** INV-NEW-052 remains OPEN. The accepted contract's app-specific managed-original wording still requires reconciliation with the owner-confirmed Android/media user-visible categories in INV-NEW-022. Do not silently choose a storage root or reinterpret either record. This does not reopen the already closed E6 functional/specification audit.
- **Disposition:** The Build-main-only contract is an existing owner-accepted architecture source, not a new feature or newly discovered decision. Its content and source identity are already inventoried; no duplicate SRC/INV identifier is created. E6 specification closure remains distinct from production AssetId implementation, storage migration, runtime, backup/restore and device acceptance.
- **Evidence boundary:** Exact source/inventory verification only. No storage operation, test, CI, build, APK, Android/device, backup/restore, PDF or print verification was performed.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No E6 contract, audit register, inventory, code, test, workflow, methodology, V5, PR, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Reconcile the next Build-main-only path, docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md, against the controlling roadmap and existing roadmap-progress inventory; do not reopen or renumber the approved roadmap phases.


## Round 079 — Build-main-only roadmap-progress audit snapshot reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles one Build-main-only path that also has a later, separately pinned phase-2-engine-map version.
- **Exact source pins:** Build main commit 87141e2c6b0577862641814f5d233117b529d7ed, docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md blob 2d2484310b301340eed6aa35d6cafcf84ac6f227 (885 lines; header date 2026-11-19; latest appended owner/audit material dated 2026-11-27). Build phase-2-engine-map blob 72104d7db78a3a85293ac8401b9063de4c817ab8 (762 lines; header date 2026-11-30; contains later E4, seven-engine, shared-system and Document Core audit updates through 2026-12-02).
- **Content comparison:** The two versions are not identical snapshots: line-set comparison found 356 Build-main-only lines and 213 phase-2-engine-map-only lines. The Build-main-only additions are principally the earlier Document Identity & Snapshot, JSON/model compatibility, storage/restore, revision/read-handle, owner guardrail and Part 1/10 closure entries dated 2026-11-27. The phase-2-engine-map version contains later E4 scope/dependency decisions, production-source audit continuation, shared-system reconciliation, Document Core Rounds 1–8, and later roadmap/audit status.
- **Existing controlling crosswalk:** The current inventory already identifies the phase-2-engine-map roadmap as SRC-NEW-001 and its later chronological/Phase 2.5 correction history as SRC-NEW-061. The Build-main snapshot's Document Core identity/admission/ownership content is represented in the later Core records, including INV-NEW-033/035/038/039 and the owner-approved identity policy INV-NEW-137; the populated Document Core decision brief and final “DO NOT ACCEPT Core closure” assessment are separately pinned as SRC-NEW-077 on phase-2-engine-map.
- **Disposition:** Treat the Build-main copy as an earlier historical roadmap/Part 1 snapshot, not the controlling current roadmap and not a claim that Document Core as a whole is closed. The later phase-2-engine-map roadmap and current Core audit/decision records control subsequent status. Part 1/10 closure is a bounded architecture/research milestone, distinct from technical Core closure. No phase renumbering, Phase 2.5 reinstatement, Core closure or new owner decision is inferred.
- **Evidence boundary:** Exact blob, date, section and inventory comparison only. No roadmap, Core audit, implementation, tests, CI, build, APK or runtime work was reopened.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No roadmap copy, Core brief, inventory, architecture register, methodology, V5, source, test, workflow, PR, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Reconcile the final Build-main-only path, docs/grades-investigation-document-core-handoff.md, against its exact source and existing grade/Core investigation records; preserve all current implementation and authorization boundaries.

## Round 080 — Build-main-only Document Core grade-investigation handoff reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles the final Build-main-only path from the Round 058 census.
- **Exact source pin:** Build main commit 87141e2c6b0577862641814f5d233117b529d7ed; docs/grades-investigation-document-core-handoff.md blob e40a6bcd926e6199d6f25c4bfe38261bc58418c2 (171 lines).
- **Existing inventory crosswalk:** SRC-NEW-130 already pins this exact handoff document. It is explicitly linked to INV-NEW-058/109/126/128: stable logical-question identity and mark integrity; the distinct fallback !inserted sideLabelLeft omission versus unproven ordinary-add loss; free-form sideLabelLeft versus typed canonical mark ownership; and missing positional questionGrades-to-stable-ID migration on current main.
- **Verified disposition:** The handoff document preserves the corrected evidence boundary: the fallback branch omits sideLabelLeft, but the ordinary _add('question') path is not proven to reach that branch; the positional questionGrades list cannot be reliably mapped to stable question identities from current ordering alone; legacy sideLabelLeft/sideLabelRight values must remain raw until a verified migration policy exists. It explicitly withholds repair authorization and implementation/test execution. These distinctions match the existing inventory; no duplicate source/INV identifier is created.- **Evidence boundary:** Exact source and inventory cross-reference only. No source path was re-executed, no test was authored/run, and no repair, migration, build, APK, device, PDF or print verification was performed.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No handoff document, source, test, inventory, Core contract, audit register, methodology, V5, PR, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Round 058 tranche result:** All 13 shared differing paths and all seven Build-main-only paths have now been inspected and dispositioned. The two shared documentation paths were first reconciled by bounded E5 review (Rounds 060–061), then fully crosswalked (Rounds 072–073). The seven Build-only paths include operational/diagnostic artifacts, historical governance/snapshot records, an empty placeholder, an accepted E6 contract already inventoried, and this already-inventoried grade/Core handoff. This closes only the Round 058 path-difference tranche, not the full repository/source-coverage or no-omission gate.
- **Next permitted action:** Reassess R0–R9 coverage/closure readiness against the full remaining source universe and reference census, using the newly reconciled path evidence without recalculating percentages from an incomplete denominator. Keep C IN PROGRESS and D blocked until every source class/ref and its relevant content/provenance is accounted for.

## Round 080 — Build-main-only grades/Document Core handoff reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round reconciles the final Build-main-only path from the Round 058 recursive tree census.
- **Exact source pin:** Build main commit `87141e2c6b0577862641814f5d233117b529d7ed`; `docs/grades-investigation-document-core-handoff.md`; blob `e40a6bcd926e6199d6f25c4bfe38261bc58418c2` (11,894 characters). The cumulative inventory already pins this file as SRC-NEW-130; no new source identifier is needed.
- **Existing requirement/decision crosswalk:** The handoff is already represented by SRC-NEW-130 and related inventory records: INV-OLD-009 / approved-planned REQ-DATA-006; INV-NEW-058 (stable logical Question/Part identity for mark integrity); INV-NEW-059 (one canonical owner value and derived totals); INV-NEW-109 (side-label field-loss findings are not automatically canonical-mark loss); INV-NEW-126 (current-main sideLabelLeft is free-form display text, not typed canonical marks); INV-NEW-127 (current-main new-question creation path omits sideLabelLeft); INV-NEW-128 (current-main positional questionGrades-to-stable-ID migration gap); and INV-NEW-137 (owner-approved conceptual identity/relationship policy, while concrete schema and migration remain unapproved).- **Branch-specific source reconciliation:** The handoff's ordinary-add-path analysis explicitly inspected `phase-2-engine-map`. Its pinned editor source blob is `fa121a1df84291e5c92ce5b176aa2c25bf3540f5`: there, `_add('question')` inserts the placeholder through `_setElements()` before `_edit()`, and the normal existing-group branch copies `result.sideLabelLeft`; the omission is confined to the `!inserted` fallback. Build `main` has a different editor blob, `1a0fa172575f698df57c84d849b73b47224f68bd`: its question path calls `_edit(element)` without first inserting the placeholder, so the `!inserted` branch is reached on that path and omits `sideLabelLeft`. This matches the separately inventoried current-main finding INV-NEW-127. The two statements are branch-scoped, not contradictory.
- **Legacy-data and ownership disposition:** The historical positional `questionGrades` list and raw `sideLabelLeft/sideLabelRight` strings must not be conflated or remapped by current position. The approved requirement is stable question/part-to-mark association, with one canonical mark owner and derived totals. INV-NEW-137 supplies conceptual identity/relationship policy only; it does not approve a physical grade schema, migration algorithm, API or implementation. Preserve ambiguous legacy values without guessed numeric coercion or index-based reassignment; authentic provenance-backed legacy samples remain an evidence requirement for any final migration policy.
- **Disposition:** The final Build-main-only path is reconciled against SRC-NEW-130 and the existing requirement/decision inventory. It adds no new product requirement or source identifier. Its investigation status and no-repair/no-test boundary remain historical and controlling for that handoff; the newer branch-specific current-main finding is retained separately as INV-NEW-127. No repair or implementation is authorized.
- **Evidence boundary:** Read-only document and static source inspection on Build main and phase-2-engine-map. No tests were authored or run; no CI, build, APK, device, migration, database or runtime verification was performed.
- **Change boundary:** Only this progress log was updated on `docs/roadmap-preparation-package`. No handoff document, inventory, Core audit, functional register, methodology, V5, code, tests, workflows, PR, issue, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Seven-path reconciliation result:** This completes the seven Build-main-only path reconciliations from Round 058: runner-diagnostic workflow, home-background asset, branch-freeze rule, Document Core owner brief, E6 accepted contract, roadmap-progress audit snapshot and grades/Document Core handoff. The 13 shared differing paths had already been reconciled in Rounds 060–073. This closes only those 20 bounded path comparisons; it does not establish complete semantic review of every branch/ref, historical commit, PR/issue attachment or all decision-bearing sources.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged; no denominator-based recalculation or closure is justified.
- **Next permitted action:** Reassess R0–R9 closure readiness after the Round 058 path reconciliation, then identify the first still-open evidence-backed repository/source-coverage gap from the R0/R1/R2 exit criteria. Do not repeat the completed 13+7 path reviews, recalculate percentages without a verified denominator, close C, or begin D.


## Round 081 — Dual-repository issue and pull-request census (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This begins the still-open R0 issue/PR history-source map identified in Round 055. It is a metadata census, not semantic review or closure.
- **Exact repository scope:** Build `mmnmmn3232-stack/exam-editor-pro-build`; Legacy `Xhdkxnnd/exam-editor-pro`. Read-only GitHub REST collections queried with `state=all`, `per_page=100`, `page=1` for both `pulls` and `issues`. Each returned collection contained fewer than 100 records, so no further page was indicated by the returned collection size.
- **Build census:** 16 pull requests: #33, #32, #31, #30, #29, #28, #27, #26, #25, #24, #23, #22, #21, #3, #2, #1. Of these, 9 are OPEN and 7 CLOSED. The issues endpoint returned 33 combined issue/PR records; after excluding PR-linked records, 17 actual issues remain: #20, #19, #18, #17, #16, #15, #14, #13, #12, #11, #10, #9, #8, #7, #6, #5, #4. All 17 are OPEN in this snapshot.
- **Legacy census:** 27 pull requests: #30, #29, #28, #27, #25, #24, #23, #21, #20, #19, #18, #17, #16, #15, #14, #13, #12, #11, #10, #9, #8, #7, #6, #5, #4, #2, #1. Of these, 16 are OPEN and 11 CLOSED. The issues endpoint returned 30 combined issue/PR records; after excluding PR-linked records, 3 actual issues remain: #26, #22, #3. All 3 are OPEN in this snapshot.
- **Combined census:** 43 PRs (25 OPEN, 18 CLOSED) and 20 non-PR issues (all 20 OPEN) across the two repositories. Issue-list endpoints include pull requests; counts above explicitly de-duplicate PR-linked records rather than treating them as separate issues.
- **Evidence boundary:** This establishes the current visible PR/issue number, title, state, author and timestamp census only. It does not establish complete historical issue/PR event, comment, review, commit, file-diff, branch-ref or attachment coverage; nor does it prove that every record is already represented correctly in the cumulative inventory. No PR or issue was changed, closed, merged, commented on or otherwise mutated.
- **No-change boundary:** Only read-only metadata queries were performed in this round. No inventory, source, issue, PR, branch, workflow, code, test, CI, build, APK, device state, methodology, V5 or frozen Run #1967 baseline was changed.
- **Gate/status:** R0 remains IN PROGRESS at its carried-forward 91%; R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain unchanged. C remains IN PROGRESS; no-omission gate OPEN; D remains blocked.
- **Next permitted action:** Reconcile the 43 PR records and 20 actual issue records against the existing SRC/INV register and prior progress rounds. Start with exact PR base/head/merge metadata and the issue bodies/events that carry project decisions or evidence requests; do not infer approval, merge, implementation or acceptance from open/closed state alone. Preserve already-settled PR/issue reviews and record only uncovered provenance or semantic deltas.


## Round 082 — E5 scope conflict adjudication and current owner direction (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round resolves the specific E5 scope conflict encountered during the Round 058 path reconciliation. It does not close C or authorize D.
- **Sources rechecked:**
  - Build `main`: `docs/project/PROJECT_AUDIT_REGISTER.md`, blob `f41137dd26af2adb6eab84f0b8d3c7e2132a8c0b`. §36.7 records owner approval of L1/L2/L3 allocation across all six historical E5 domains C1–C6.
  - `phase-2-engine-map`: `docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md`, blob `9b03b6507059254298ce3b4666e7192ed2a541d5`. §8.0 states that E5 was reopened for a clean functional redesign and establishes C1–C4 with F1–F4 as the controlling current redesign; F5 feedback/reporting is assigned to a shared application service. §§8.14.5 and 8.14.9 reconcile the historical taxonomy and close F1–F4 traceability; §8.14.13 records E5 functional/specification audit closure; §8.14.14 records the user's confirmation of closure and authorization to transition to E6 audit.
- **Evidence distinction:** The old Build-main register is direct repository evidence that the C1–C6 allocation was previously recorded as owner-approved. The newer functional register is direct repository evidence that the later redesign was treated as the current E5 baseline and that its specification audit was closed. The exact original conversational approval that introduced the redesign was not recovered in the preceding retrieval; this round does not retroactively claim that it was.
- **Adjudication under the user's current instruction (2026-12-25):** The user directed that the conflict be settled on the merits and that work continue without spending more time recovering the earlier approval. The controlling E5 scope for the current release-one planning baseline is therefore **C1–C4 / F1–F4**, as specified in the later functional redesign. The historical C1–C6 / L1-L2-L3 allocation remains preserved as historical traceability and is not a parallel current scope. Specialist molecular structures, apparatus/experiment drawing and advanced typed quantitative chemistry remain outside the current F1–F4 release-one scope and are treated only as deferred extension candidates where the controlling redesign says so.
- **Rationale and boundary:** The later redesign is the more complete, internally reconciled functional baseline: it defines component responsibilities, maps the four user-facing functions, reconciles the earlier taxonomy, and has a formal specification-audit closure record. The present user direction resolves any residual uncertainty about which baseline to use now. This is a scope/specification decision only; it does not establish implementation, executed tests, runtime behavior, curriculum completeness, production acceptance or release readiness.
- **Change boundary:** Only this progress log is updated on `docs/roadmap-preparation-package`. No audit register, historical Build-main document, inventory, methodology, V5, source code, tests, workflow, issue, PR, branch ref, build, APK, device state or frozen Run #1967 baseline is changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall inventory progress 85% remain carried forward unchanged; this adjudication does not justify recalculating any percentage or closing a workstream.
- **Next permitted action:** Return to the next action already established by the preceding Round 081 issue/PR census: reconcile the 43 PR records and 20 actual issue records against the existing SRC/INV register and prior progress rounds, beginning with exact PR base/head/merge metadata and decision-bearing issue bodies/events. Preserve completed reviews; do not infer approval, implementation or acceptance from record state alone. Keep C IN PROGRESS and D blocked.


## Round 083 — Correction of duplicate Round 080 and branch-scoped grade-path evidence (2026-12-25)

- **Correction:** The progress log contains two entries numbered Round 080 for the same Build-main-only path, docs/grades-investigation-document-core-handoff.md. This happened because the handoff path was recorded twice in overlapping work. The first entry (“Document Core grade-investigation handoff reconciliation”) is redundant and its statement that the ordinary add path is unproven is too broad for Build main. The second entry (“grades/Document Core handoff reconciliation”) is the controlling, more complete reconciliation. Do not count the two entries as two separate source paths or two units of progress.
- **Direct source verification:** Build main editor blob 1a0fa172575f698df57c84d849b73b47224f68bd: _add('question') does not insert a placeholder with _setElements; it calls _edit(element) directly. In _edit(), the new group therefore reaches the !inserted fallback, which omits result.sideLabelLeft. This supports the current-main finding already represented by INV-NEW-127.
- **Branch-specific distinction:** Build phase-2-engine-map editor blob fa121a1df84291e5c92ce5b176aa2c25bf3540f5: _add('question') first inserts the placeholder with _setElements, then calls _edit(element); the ordinary path therefore uses the existing-group branch, which copies result.sideLabelLeft. The earlier SRC-NEW-130 handoff's “ordinary add path not proven” conclusion was based on this phase-2-engine-map branch and remains correct for that exact source snapshot. It must not be generalized to Build main.
- **Evidence boundary:** This is static source-path verification only. No tests, runtime reproduction, CI, build, APK or device verification was performed. No repair is authorized.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No source, test, inventory, handoff, Core contract, PR, issue, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Current stop point:** The latest preceding work is Round 081 (dual-repository issue/PR census) and Round 082 (E5 scope adjudication). The next task remains the Round 081 instruction: reconcile the 43 PR records and 20 actual issues against existing SRC/INV records and prior rounds, beginning with PR base/head/merge metadata and decision-bearing issue bodies/events. Preserve prior reviews and do not repeat the Round 058 13+7 path tranche.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.


## Round 083 — PR metadata census and decision-bearing issue-comment crosswalk (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This is a bounded continuation of the dual-repository PR/issue census in Round 081. It does not close R0–R9 or the no-omission gate.
- **PR metadata verification:** Re-fetched both repositories' complete pulls?state=all&per_page=100 collections. The returned records match the Round 081 census: Build has 16 PRs (9 OPEN, 7 CLOSED); Legacy has 27 PRs (16 OPEN, 11 CLOSED); total 43 (25 OPEN, 18 CLOSED). For all 43 records, the collection supplied the current PR number/title/state/draft flag, creation/update/close/merge timestamps, base branch and SHA, head branch and SHA, merge_commit_sha and author. The exact merged_at value, not the presence of merge_commit_sha, is used to distinguish merged from unmerged records.
- **Newly reconciled Build PR metadata:**
  - PR #33, docs(architecture): reconcile V5 review errors, stale refs, and Markdown headings: OPEN / DRAFT / UNMERGED; base review/restore-concurrency-policy-final-review at e1d95ee49e34d90953a00b56871f78e1d2762d18; head fix/v5-master-architecture-review at 8702f784c2b143f229979b432f995c4e0781d4de; one changed file, one commit. The base branch ref was separately confirmed to exist at the recorded SHA. The PR body describes documentation-only changes to the V5 source. Per the user's standing instruction, V5 and its substantive decisions were not re-reviewed or modified. This open draft is not merged and does not supersede or alter the accepted V5 reference.
  - PR #32, diagnostic/purple-template-lifecycle-trace: OPEN / DRAFT / UNMERGED; exact head matches the diagnostic branch already reconciled in Round 047. Its body limits it to opt-in diagnostics and expressly disclaims a production fix. No diagnostic work was repeated.
  - PR #26, fix/question-editor-layout-and-home-actions: OPEN / UNMERGED; base fix/arabic-grade-total-words, head fix/question-editor-layout-and-home-actions. Its body records a broad UI/document-creation scope and states CI/build/phone verification are pending. The branch family and its divergence from the frozen production reference were already reconciled in the prior branch rounds; no acceptance or merge is inferred.
  - PR #25, fix/ci-trigger-release-prs: CLOSED / MERGED into release/initial-exam-ready-2026-12-03, not into the frozen production branch. Its body limits the change to release-branch Flutter CI triggers and explicitly says it does not merge PR #24. It remains workflow maintenance, not product implementation evidence.
- **Newly reconciled Legacy PR metadata:**
  - PR #29, feature/e1-minimum-core: OPEN / DRAFT / UNMERGED against Legacy main; its E1 minimum-core source/contract and acceptance limits were already inspected in Rounds 017–018. No new acceptance is established by its open state or merge_commit_sha field.
  - PR #30, maintenance/artifact-audit-2026-11-24: CLOSED / MERGED into Legacy main; its body describes a manually triggered, read-only Actions-artifact inventory with read-only permissions and no deletion operation. It is repository maintenance/evidence tooling, not an application feature or approval.
- **Existing crosswalks retained without repetition:** Build PRs #1/#2/#3, #21–#24, #27–#31 and Legacy PR #28 and the earlier feature families remain covered by their previously recorded PR/branch-specific rounds. This round does not repeat their source diffs, CI or acceptance reviews. Their historical dispositions remain unchanged.
- **Decision-bearing issue comments inspected:**
  - Build Issue #20 comment 7312368110 records the Project Owner's Bundle B session/product policy decision; Issue #19 comment 7312367024 records the related Command & History/Persistence rules. The functional audit register already crosswalks these exact comments in G3 Rounds 42–43, states that no duplicate issues are needed, and keeps the technical proof blockers OPEN. This round confirms that the issue comments and register agree; it creates no new policy decision or duplicate inventory item.
  - Build Issues #5–#11 carry supplemental E1–E7 inverse/replay declaration requests. These comments request domain-owner declarations and explicitly do not approve an inverse/replay contract or authorize implementation/tests. Issue #16's comment is a routing/owner-delegate request only. These are evidence/ownership requests, not owner acceptance or technical closure.
  - Build Issue #9 is the OER-E5 evidence request. Its body records C1–C4/F1–F4 as the current release-one scope and an issuing-authority statement dated 2026-11-30; it is supporting repository evidence, not independent recovery of the original conversational approval. The present owner direction resolving the E5 scope conflict is recorded separately in Round 082.
- **Evidence boundary:** PR metadata census is complete for the 43 visible PRs. Body-level review is bounded to the specific records identified above and previously crosswalked rounds; not every Legacy PR diff, review, comment or event has been semantically re-reviewed in this round. The issue-comment review covers the ten Build issues with nonzero comment counts; it does not claim every issue event or every long OER body has been fully reconciled. Open/closed state, CI status, draft status and merge_commit_sha do not independently prove owner approval, implementation acceptance or production inclusion.
- **Change boundary:** Only this progress log is updated on docs/roadmap-preparation-package. No PR, issue, source file, inventory, audit register, V5, methodology, branch ref, code, test, workflow, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No progress percentage is recalculated from the PR/issue metadata census.
- **Next permitted action:** Continue the issue/PR reconciliation by checking the remaining decision-bearing issue bodies and any linked event/review evidence against their existing canonical source and inventory records. Start with the OER issue set and the Legacy roadmap/feature issues; record only uncovered provenance or substantive deltas. Do not reopen settled decisions, create duplicate INV/SRC IDs, infer approval from status, or close C / begin D.


## Round 084 — Dual-repository PR base/head/merge metadata reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round performs the PR metadata step required by Round 081; it does not review all PR diffs/comments or close R0/R7.
- **Exact census:** Read-only GitHub REST pulls collections with state=all returned 16 Build PRs and 27 Legacy PRs (43 total). Every PR record below includes the API-observed state/draft status, base ref+SHA, head ref+SHA, merged_at and merge commit SHA only when GitHub reports an actual merge.
- **Current disposition:** 25 PRs are OPEN; 18 are CLOSED. Of the 18 closed PRs, 14 have merged_at (11 merged into main, 3 merged into non-main bases) and 4 are closed without merge. A non-null merge_commit_sha on an unmerged PR is not treated as proof of merge; merged_at is the merge discriminator.
- **Branch/source crosswalk:** All 43 PR head refs were found in the existing progress log or source/decision inventory (43/43 name/hash crosswalks; no unmatched PR head). The majority are already covered by earlier branch/source rounds and existing SRC/INV records. Build PR #33 remains a V5 documentation PR on an isolated review base and is OPEN/DRAFT/UNMERGED; do not re-review or modify V5. Build PR #32 is tied to the already-classified diagnostic/purple-template-lifecycle-trace branch, not a product implementation. No new INV/SRC identifier is added by this metadata-only pass.
- **Production/merge boundary:** No PR in this census is merged into the frozen production branch feature/purple-template-programmatic. Merges into fix/question-reflow-grade-grid-drag-drop or release/initial-exam-ready-2026-12-03 remain branch-local and do not imply production acceptance. No open, closed-unmerged, draft, or branch-local merged PR is treated as approved implementation by state alone.
- **Coverage limitation:** This table records PR metadata and the prior crosswalk only. It does not establish complete review of every PR body, review submission, inline comment, issue event, changed-file patch or attachment. Decision-bearing PR discussion and the 20 actual issue bodies/events remain to be reconciled selectively; preserve prior reviews and inspect only uncovered evidence.
- **Exact PR metadata snapshot:**

| Repository | PR | State | Base ref @ base SHA | Head ref @ head SHA | Actual merge (merged_at / merge commit SHA) |
|---|---:|---|---|---|---|
| Build | #33 | OPEN / DRAFT | review/restore-concurrency-policy-final-review @ e1d95ee49e34d90953a00b56871f78e1d2762d18 | fix/v5-master-architecture-review @ 8702f784c2b143f229979b432f995c4e0781d4de | — |
| Build | #32 | OPEN / DRAFT | feature/settings-oneui8-batch-2 @ 3dea36ee778fda08128d974d9c3de29502bf7f23 | diagnostic/purple-template-lifecycle-trace @ 756656832eaa9affede89f3b408c7d6e3b155e08 | — |
| Build | #31 | OPEN / DRAFT | fix/question-reflow-grade-grid-drag-drop @ 8bf79cd6d68bdeb0e13dd5cb8338b93ce7c01cd2 | fix/storage-separation-initial-release @ e2f4c77fdc20e9d11c04d2295556e1aa822e2b38 | — |
| Build | #30 | CLOSED / MERGED | fix/question-reflow-grade-grid-drag-drop @ e5031abd5965aa709282cfff748c9d7b603f96bb | merge/freeze-backup-controls-initial-release @ f2c891b8410302cb8ede3d5ca88348f858c6a72d | 2026-12-06T13:05:00Z / 8bf79cd6d68bdeb0e13dd5cb8338b93ce7c01cd2 |
| Build | #29 | CLOSED / CLOSED-UNMERGED | fix/zoom-fit-bounds-centering @ 4a0ed026dd392e381c90da1dbce87109c07b2af6 | fix/disable-backup-in-initial-release @ aa4355b1f224d035e7b4475fcfe62838b92cfba3 | — |
| Build | #28 | CLOSED / MERGED | fix/question-reflow-grade-grid-drag-drop @ b6004f211c1a788bf2e2bba7e8f99a3a47d0ae2f | fix/zoom-fit-bounds-centering @ 4a0ed026dd392e381c90da1dbce87109c07b2af6 | 2026-12-06T12:57:14Z / e5031abd5965aa709282cfff748c9d7b603f96bb |
| Build | #27 | CLOSED / CLOSED-UNMERGED | fix/question-editor-layout-and-home-actions @ 61855f0ebf0f95011c79b54ea7c283e7f8eb5828 | restore/exam-language-dialog-from-run-1306 @ 27f1f1d7ce37c3df0514c2401111b75723a67ed4 | — |
| Build | #26 | OPEN | fix/arabic-grade-total-words @ 3b46e2a686d40728d5d9c5e48e5a63dca900ea68 | fix/question-editor-layout-and-home-actions @ 4079dfb4e6ac022a4f323e29d1df762302d2e5ae | — |
| Build | #25 | CLOSED / MERGED | release/initial-exam-ready-2026-12-03 @ e375ede3d9e62f1d8025e15b56d96e40f3d93c1c | fix/ci-trigger-release-prs @ 3f2632fbc879126470df7040da26dd3ffaabbcfb | 2026-12-03T21:06:40Z / 279833ddfce552f52f24bb86e68bc3860656995d |
| Build | #24 | OPEN | release/initial-exam-ready-2026-12-03 @ e375ede3d9e62f1d8025e15b56d96e40f3d93c1c | fix/arabic-grade-total-words @ 3b46e2a686d40728d5d9c5e48e5a63dca900ea68 | — |
| Build | #23 | OPEN / DRAFT | main @ 0aa64ee251eb328ac7c1d01dc44d9c6a37479777 | fix/question-grade-persistence-from-216 @ f39b2195630859c5b1c219e6bd9f1c51387e94f1 | — |
| Build | #22 | OPEN / DRAFT | g3-closeout-work-2026-12-01 @ 36471f6a8fdd8cca6a8673e2e4c761a9016f1cdd | exception/document-core-g3-unblock-2026-12-02 @ 2d8031babb045acb15ce58fdf50975f7f4a4eba8 | — |
| Build | #21 | OPEN / DRAFT | main @ 0aa64ee251eb328ac7c1d01dc44d9c6a37479777 | fix/ci-isolate-root-analysis-2026-12-01 @ ed39dd40cca569f63c9ff960de8bff264747ef26 | — |
| Build | #3 | CLOSED / MERGED | main @ e100c17ed4ad9525aa81eec0576c351074c312ce | fix/grades-language-fixed-total @ ca6cf736925e4960113492889c98c0a2c6743a3f | 2026-11-26T18:25:11Z / a1ba40641e613c5533d28ab2fec94718613ccdf2 |
| Build | #2 | OPEN / DRAFT | feature/e1-minimum-core @ fb91be3670de059308895f881663fa6d9fd0a69e | fix/e1-grade-grid-12-requirements @ 1b16ea901506bfaf7c35c567cef6df52904bac42 | — |
| Build | #1 | CLOSED / DRAFT / MERGED | main @ e100c17ed4ad9525aa81eec0576c351074c312ce | work/e1-three-tracks-clean @ d6f0f6ce79f9c86ece6f0fc44f19d8103a290c43 | 2026-11-26T18:25:13Z / d6f0f6ce79f9c86ece6f0fc44f19d8103a290c43 |
| Legacy | #30 | CLOSED / MERGED | main @ e3f3217cd0d05fa4fedf77263c49793aaf73d41d | maintenance/artifact-audit-2026-11-24 @ 53e0d61e20762ef8ff075c618cdfad5dcbc74453 | 2026-11-24T14:51:43Z / 15255586da6ddde7c415142f7478697a388488ec |
| Legacy | #29 | OPEN / DRAFT | main @ e3f3217cd0d05fa4fedf77263c49793aaf73d41d | feature/e1-minimum-core @ 0ee86efa8e65c2b3dc03b82e57d2605eec83536f | — |
| Legacy | #28 | OPEN / DRAFT | main @ e3f3217cd0d05fa4fedf77263c49793aaf73d41d | diagnostic/letter-spacing-source-capture @ 712a1d8cc81817abcfd5b5f457e49cd8ee4af680 | — |
| Legacy | #27 | OPEN / DRAFT | main @ e3f3217cd0d05fa4fedf77263c49793aaf73d41d | phase-2/textpainter-parity-isolation @ e18e3b5705ad9fb998c09bdc42d411698a00e87d | — |
| Legacy | #25 | OPEN / DRAFT | main @ e3f3217cd0d05fa4fedf77263c49793aaf73d41d | phase-2/production-bidi-wrap-reproduction @ bea8f7cc15ccb48d904c3723009518712811ccc8 | — |
| Legacy | #24 | OPEN / DRAFT | main @ e3f3217cd0d05fa4fedf77263c49793aaf73d41d | phase-2/native-flutter-test-starter-verify @ e282615785abcab664a15226419d1d388d8a1a8b | — |
| Legacy | #23 | CLOSED / DRAFT / CLOSED-UNMERGED | main @ 2e66d281e6798c6734044d6a95af21b3715d0655 | phase-2/native-flutter-test-starter @ a099abbc64e9f02f8d4ed98f7f9fef8f48936c13 | — |
| Legacy | #21 | CLOSED / MERGED | main @ 89291ff9dfe46dff86330a26d5372c9b61459a22 | experiment/english-layout-and-purple-rules @ a165b0d6cd770ba29f3580477af1a9a0db004008 | 2026-11-20T13:51:26Z / f9262d223f78e7f15d7898201ce00cb87fce2b2b |
| Legacy | #20 | OPEN / DRAFT | main @ e3f3217cd0d05fa4fedf77263c49793aaf73d41d | experiment/bilingual-exam-layout @ e67af99f04da9bd25c12f686885675cfcb92d6a8 | — |
| Legacy | #19 | OPEN | main @ e3f3217cd0d05fa4fedf77263c49793aaf73d41d | feat/automatic-question-numbering-and-side-dividers @ 5f7aeb9d3b14e57f467b3567dcc1191b9d400019 | — |
| Legacy | #18 | OPEN | main @ e3f3217cd0d05fa4fedf77263c49793aaf73d41d | fix/preserve-side-panels-per-question @ 6ded7e13177124a7f0767de701be8a8f14e063be | — |
| Legacy | #17 | OPEN / DRAFT | main @ e3f3217cd0d05fa4fedf77263c49793aaf73d41d | fix/dynamic-side-panels-audit @ f2d70b156da2fa59e422e3a62959decc401a5c1c | — |
| Legacy | #16 | OPEN | main @ e3f3217cd0d05fa4fedf77263c49793aaf73d41d | feature/v2-background-on-44305341359 @ 9b1b11dceb4bfc8635010bc27bd0bbc314d80061 | — |
| Legacy | #15 | OPEN / DRAFT | main @ e3f3217cd0d05fa4fedf77263c49793aaf73d41d | work/header-reference-alignment @ ddf09553b284678d4ed1ea9925dfc83998392fae | — |
| Legacy | #14 | OPEN / DRAFT | main @ e3f3217cd0d05fa4fedf77263c49793aaf73d41d | feature/exact-official-exam-template @ e8049c85c39795a7dfa1d69310fc47931dc30b48 | — |
| Legacy | #13 | OPEN | main @ e3f3217cd0d05fa4fedf77263c49793aaf73d41d | fix/core-question-pagination @ d7515b4bfffd7d5d9c2c4464a8055a7bf83f3222 | — |
| Legacy | #12 | OPEN / DRAFT | main @ e3f3217cd0d05fa4fedf77263c49793aaf73d41d | feature/vector-a4-template-engine @ fd3049382377df8cdd400a8c24c086f201d44786 | — |
| Legacy | #11 | CLOSED / MERGED | main @ 2712926ba94561d055bf0451f17aebd853ba5577 | feature/rebuild-template-text-layer-main @ 248efa390a4cd5896d546529cebcd041082edf74 | 2026-11-18T11:43:57Z / 5ecff25b0e6bd6f881586d08d5a143cf50e368b3 |
| Legacy | #10 | CLOSED / CLOSED-UNMERGED | fix/xml-dependency-resolution @ 03f26582dcef8da3479080d2320f1f63b90a3e44 | feature/rebuild-template-text-layer @ 044da47398b6f123cd5ca4604c619584af0aa043 | — |
| Legacy | #9 | OPEN | main @ e3f3217cd0d05fa4fedf77263c49793aaf73d41d | fix/xml-dependency-resolution @ 03f26582dcef8da3479080d2320f1f63b90a3e44 | — |
| Legacy | #8 | CLOSED / MERGED | main @ e3f69860c8f44b12a98172badef7dce4b461fe2a | feature/legacy-data-import @ a1d7677345a32cc3aba38f6004995c68a2740d40 | 2026-11-18T02:38:19Z / 2712926ba94561d055bf0451f17aebd853ba5577 |
| Legacy | #7 | CLOSED / MERGED | main @ 2097f3c15049b72e126f9a86decdc8e457ee95e6 | feature/legacy-math-symbol-picker @ ed99f6c96a3a1d46eff22ee25dc1f40072a1e1ab | 2026-11-18T02:37:44Z / e3f69860c8f44b12a98172badef7dce4b461fe2a |
| Legacy | #6 | CLOSED / MERGED | main @ 0f0265e2ffa80c6ba523916b153328d574922622 | feature/automatic-question-pagination @ 8a50efda6e4e71a52f0b81adca6710de35c10756 | 2026-11-17T23:54:43Z / 2097f3c15049b72e126f9a86decdc8e457ee95e6 |
| Legacy | #5 | CLOSED / MERGED | main @ cfd4e8dfb8e0105ceb47f0892eb5f9058da66e6c | feature/question-formatting-controls @ 7851f0c38344e70644458a9a35e0ed7b9b21445d | 2026-11-17T23:31:03Z / 0f0265e2ffa80c6ba523916b153328d574922622 |
| Legacy | #4 | CLOSED / MERGED | main @ e0d4a1037b78f38b1bb609b1a7d09b385eaaa21d | fix/arabic-template-overflow @ ad8aba617870680f45758d9f5b230a6d919b2856 | 2026-11-17T23:19:30Z / cfd4e8dfb8e0105ceb47f0892eb5f9058da66e6c |
| Legacy | #2 | CLOSED / MERGED | main @ 3ca686dbbf128da95ae15b42f9e5b54ae13e04e5 | feature/official-exam-template @ 23bb2a991b4f7ce878fdfe1ee34cc11f0e04baef | 2026-11-17T18:56:43Z / 67baae5b13df13cd434f2c850faeb003ddbc2917 |
| Legacy | #1 | OPEN / DRAFT | main @ e3f3217cd0d05fa4fedf77263c49793aaf73d41d | feature/vector-pdf-export @ 01fd5215a888fef56b6efc2a66475f04a97d3f13 | — |
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No PR, issue, comment, review, branch ref, source, inventory, workflow, test, CI, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Retrieve the two repositories' actual non-PR issue records and reconcile their bodies/events against the existing inventory and prior rounds, beginning with decision/evidence-bearing issues. Do not repeat settled PR branch reviews or infer acceptance from PR state.


## Round 084 — Legacy branch-to-PR disposition conflict detected (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round identifies a factual inconsistency between the current Legacy PR census and the historical branch/PR disposition table in the cumulative inventory. It is a blocker for treating the existing PR crosswalk as complete.
- **Inventory source:** Build repository, branch phase-2-engine-map, file docs/architecture/PHASE-2_3_COMPREHENSIVE_DECISION_FEATURE_INVENTORY.md, blob bd77d0f13f2d37a63444d23ced0c84528b096ec6. §13 branch comparison table (lines 2831–2842 in the fetched content) describes the 34 non-main Legacy branches and states: (a) no product PR/merge found for the Legacy import/symbols/pagination family; and (b) no product PR/merge found for the template/language experiment family.
- **Contrary live PR evidence:** The complete Legacy pulls collection confirms exact branch-name matches and PR records for multiple branches listed in those two families:
  - PR #8: feature/legacy-data-import; merged into Legacy main on 2026-11-18; PR head a1d7677345a32cc3aba38f6004995c68a2740d40.
  - PR #7: feature/legacy-math-symbol-picker; merged into Legacy main on 2026-11-18; PR head ed99f6c96a3a1d46eff22ee25dc1f40072a1e1ab.
  - PR #6: feature/automatic-question-pagination; merged into Legacy main on 2026-11-17; PR head 8a50efda6e4e71a52f0b81adca6710de35c10756.
  - PR #13: fix/core-question-pagination; OPEN / UNMERGED; PR head d7515b4bfffd7d5d9c2c4464a8055a7bf83f3222.
  - PR #9: fix/xml-dependency-resolution; OPEN / UNMERGED; PR head 03f26582dcef8da3479080d2320f1f63b90a3e44.
  - PR #2: feature/official-exam-template; merged into Legacy main on 2026-11-17; PR head 23bb2a991b4f7ce878fdfe1ee34cc11f0e04baef.
  - PR #11: feature/rebuild-template-text-layer-main; merged into Legacy main on 2026-11-18; PR head 248efa390a4cd5896d546529cebcd041082edf74.
  - PR #21: experiment/english-layout-and-purple-rules; merged into Legacy main on 2026-11-20; PR head a165b0d6cd770ba29f3580477af1a9a0db004008.
  - Additional exact branch matches in the template/language family have open PRs #12, #14, #15, #16, #17, #18, #19 and #20; PR #10 for feature/rebuild-template-text-layer is CLOSED but UNMERGED.
- **Finding:** The two inventory statements that no product PR/merge was found are factually inconsistent with the live Legacy PR records. The exact current branch heads may contain commits beyond the historical PR head; therefore a merged PR proves only that its recorded PR change was merged, not that the entire current branch tip is contained in Legacy main. Open PRs and closed-unmerged PRs likewise do not prove product acceptance. This distinction requires an exact PR-head/merge-base/current-branch comparison before any branch-wide merged/unmerged conclusion.
- **Impact and proposed disposition:** The affected inventory branch/PR table needs a corrected branch-to-PR crosswalk with exact PR number, base/head refs and SHAs, merged_at state, and a separate comparison of current branch tip against the merged PR head. Keep the existing feature/source dispositions and acceptance limits intact unless exact diff evidence proves a substantive change. This is a source-provenance correction, not a new feature or owner-approved product requirement.
- **Approval boundary:** No correction was made to the cumulative inventory or any historical source. Only this progress log is updated. The inventory file is outside the currently editable-document scope; do not alter it without explicit authorization. No PR/issue, branch ref, source, code, test, workflow, build, APK, device state, V5, methodology or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No progress percentage is recalculated.
- **Next permitted action:** Isolate the exact merged commit range for the affected Legacy PRs by comparing each PR's recorded head SHA and merge commit with the current branch tip and Legacy main. Then determine which inventory statements require factual correction, without re-reviewing already settled feature semantics or promoting Legacy merges to Build production acceptance. Stop before editing the inventory or changing any branch.


## Round 085 — Exact Legacy PR merge-range and branch-tip reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This resolves the exact comparison required by Round 084; it does not change the Legacy repository or promote Legacy content to Build production.
- **Exact current base:** Legacy main was re-fetched and remains at c19c812240860829660ee26c32b1469bb970260c. The branch/PR metadata and merge SHAs below were read from the current Legacy PR collection and branch refs.
- **Merged PR commit ancestry:** GitHub compare checks show each listed merge commit is an ancestor of current Legacy main (merge-commit-to-main comparison has behind_by=0). The original PR head is not necessarily an ancestor when the PR was squash-merged.
  - PR #6, feature/automatic-question-pagination: PR head/current branch head 8a50efda6e4e71a52f0b81adca6710de35c10756; merge commit 2097f3c15049b72e126f9a86decdc8e457ee95e6; one parent 0f0265e2ffa80c6ba523916b153328d574922622; squash commit in Legacy main. Merge diff: six paths (editor, question_layout, model, paper template, and two tests).
  - PR #7, feature/legacy-math-symbol-picker: PR head/current branch head ed99f6c96a3a1d46eff22ee25dc1f40072a1e1ab; merge commit e3f69860c8f44b12a98172badef7dce4b461fe2a; one parent 2097f3c15049b72e126f9a86decdc8e457ee95e6; squash commit in Legacy main. Merge diff: eight paths, including math symbol picker, question template picker, editor/model and tests.
  - PR #8, feature/legacy-data-import: PR head/current branch head a1d7677345a32cc3aba38f6004995c68a2740d40; merge commit 2712926ba94561d055bf0451f17aebd853ba5577; one parent e3f69860c8f44b12a98172badef7dce4b461fe2a; squash commit in Legacy main. The PR files endpoint lists 12 paths, but the merge commit delta lists six incremental importer paths; the other six are inherited math/template changes already present in its base via PR #7. Do not double-count the inherited paths as new #8 changes.
  - PR #2, feature/official-exam-template: PR head 23bb2a991b4f7ce878fdfe1ee34cc11f0e04baef; merge commit 67baae5b13df13cd434f2c850faeb003ddbc2917 has two parents, including the PR head; its seven changed paths are merged into Legacy main. The current branch tip is ffdeb02fc5861d8d73c3cc2011d25ed7016667f8, exactly 17 commits ahead of the PR head and 17 commits ahead of main while main is 248 commits ahead of that tip. Those 17 later branch commits are not part of PR #2 and are not merged. Round 052's historical-alternative disposition and the user's Run #1967 programmatic-template decision remain controlling; no official-image template is reintroduced.
  - PR #11, feature/rebuild-template-text-layer-main: PR head/current branch head 248efa390a4cd5896d546529cebcd041082edf74; merge commit 5ecff25b0e6bd6f881586d08d5a143cf50e368b3; one parent 2712926ba94561d055bf0451f17aebd853ba5577; squash commit in Legacy main. Its seven changed paths include the programmatic A4 template source, documentation and widget tests.
  - PR #21, experiment/english-layout-and-purple-rules: PR head/current branch head a165b0d6cd770ba29f3580477af1a9a0db004008; merge commit f9262d223f78e7f15d7898201ce00cb87fce2b2b; one parent 6e8af67ea2f7b4c8ea2f9ef9d0ffa30ca0e6d1d0; squash commit in Legacy main. The PR file list has 18 paths and the merge diff 17; school_logoV2.jpg has the same blob c480cfc2d7b9d0b46a774271a7b0c8701d694057 in the merge parent, merge commit and current main, so that asset was already in the base and is not a new merge delta.
  - PR #4 and #5, fix/arabic-template-overflow and feature/question-formatting-controls: their merge commits cfd4e8dfb8e0105ceb47f0892eb5f9058da66e6c and 0f0265e2ffa80c6ba523916b153328d574922622 have two parents including their PR heads; both are in Legacy main. Their current branches are correctly classified as behind-only.
  - PR #30, maintenance/artifact-audit-2026-11-24: merge commit 15255586da6ddde7c415142f7478697a388488ec is in Legacy main; it adds only the read-only artifact-audit workflow and remains administrative tooling.
- **Corrected branch/PR disposition:** The inventory's “no product PR/merge found” statement is incorrect for the import/symbols/pagination family because PRs #6/#7/#8 were merged into Legacy main. It is also incorrect for the template/language family because PRs #2/#11/#21 were merged into Legacy main. PR #13 and #9 remain open/unmerged; #12 and #14–#20 remain open/unmerged; #10 remains closed/unmerged. The current official-template branch has 17 post-PR commits not merged. The behind-only classification for #4/#5 remains correct; PR #30 remains read-only/admin-only.
- **Interpretation boundary:** Graph ahead/behind counts alone are misleading for squash-merged PRs: the PR head can appear divergent while the squash merge commit is an ancestor of main. A merged PR proves only its recorded PR delta entered Legacy main; it does not accept the whole current branch tip, and it does not imply Build production acceptance. Legacy remains reference/history only.
- **Duplicate-round correction:** The current progress log also contains a second Round 083 PR metadata/issue-comment census and a first Round 084 PR metadata table that overlap the PR metadata already recorded. Use the more complete Round 083 census as the PR metadata record; the first Round 084 table is redundant and must not be counted as a separate completed work unit. The second Round 084 conflict entry is the blocker resolved here. Do not delete historical entries.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. The cumulative inventory and all Legacy PRs, branches, commits, files and issues remain unchanged. No Build production branch, code, tests, workflow, build, APK, device state, V5 or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Continue the Round 081 issue-body/event crosswalk for the 20 actual issues, using the existing Round 083 comment crosswalk and Round 082 E5 decision; record only uncovered issue provenance/status distinctions and do not repeat settled comments or PR feature reviews.


## Round 086 — Twenty-issue body and event crosswalk (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This completes the bounded issue-body/event portion of Round 081 using the prior Round 083 comment crosswalk and Round 082 E5 decision.
- **Exact issue census:** Re-fetched the two repositories' issues collections and excluded PR-linked records. The same 20 actual issues remain OPEN: Build #4–#20 (17 issues) and Legacy #3, #22 and #26 (3 issues). No issue was closed, reopened, assigned or changed.
- **Build OER issue bodies #4–#16:** All 13 live issue bodies are evidence requests with the Round 5 Owner Evidence Request Register as their frozen request baseline and an issuing-authority statement dated 2026-11-30. Their mapping is: #4 OER-DC-01 Document Core; #5 OER-E1; #6 OER-E2; #7 OER-E3; #8 OER-E4; #9 OER-E5; #10 OER-E6; #11 OER-E7; #12 OER-PER-01 Persistence; #13 OER-PF-01 Page Flow; #14 OER-CH-01 Command & History; #15 OER-PDF-01 PDF & Print; #16 OER-PO-01 Project Owner. These bodies specify requested evidence, ownership boundaries and non-acceptance limits; they are requests, not evidence responses or implementation authorization.
- **Core OER dispatch-status discrepancy:** Build Issue #4 is a real live OER-DC-01 issue created 2026-11-30 and its body records owner authorization to issue that request. The Core owner brief still says all 13 OER-DC-01…13 requests were PREPARED — NOT ISSUED. The shared-systems audit register already explicitly records this mismatch as an administrative traceability limitation, not owner evidence and not a reason to reopen the completed Core audit-definition sequence. The live issue proves OER-DC-01 exists; it does not prove OER-DC-02…13 were issued. Preserve this exact boundary; do not edit the historical Core brief or infer dispatch of the other twelve.
- **G3 clarification issues #17–#20:** #17 requests Persistence COMMIT_INDETERMINATE reconciliation/durable commit proof; #18 requests Core admission-receipt identity/exact-candidate binding; both remain OPEN with zero comments/events. #19 and #20 remain OPEN with one owner policy comment each. Their Bundle B policy decisions are already crosswalked in Round 083 and shared-system G3 Rounds 42–43; the three linked documentation commits update the existing execution-plan/integration/audit records. The decisions do not supply the missing technical evidence or close the G3 blockers.
- **Comment/event reconciliation:** The ten nonzero Build issue comments are already individually crosswalked in Round 083; this round does not duplicate them. The event census found: #19 and #20 each have three legitimate references to the Bundle B documentation commits; #6 and #12 each have one false-positive autolink to commit 79d3620 (“excluded code-review factors #6 and #12”), whose only changed file is the route-snapshotting investigation document, not either OER issue; all other Build issues and all three Legacy issues have zero events. No issue event changed issue state.
- **Legacy issue dispositions:** Legacy #26 is the historical Gate A–D roadmap tracker; its Phase 2.5 and old E5 JSME scope are superseded by the current roadmap and Round 082 E5 decision. Legacy #22 is the historical formatting-page grade-field/Q14–Q21 proposal, superseded by the owner-approved 12-item grade matrix and current grade-ownership decisions. Legacy #3 is an old exam-template layout bug report with no comments/events; it is not evidence of a current Run #1967 defect, a fix, or production acceptance. All three remain OPEN; their status is not treated as current approval.- **Issue history crosswalk table:**

| Repository | Issue | Request / subject | State | Comments | Events | Disposition |
|---|---:|---|---|---:|---:|---|
| Build | #4 | OER-DC-01 Document Core | OPEN | 0 | 0 | Live evidence request; Core brief dispatch wording mismatch bounded above |
| Build | #5 | OER-E1 Page & Canvas | OPEN | 1 | 0 | Evidence request; comment is supplemental inverse/replay request |
| Build | #6 | OER-E2 Text | OPEN | 1 | 1 | Evidence request; event is false-positive factor-number autolink || Build | #7 | OER-E3 Mathematics & Matrix | OPEN | 1 | 0 | Evidence request; comment is supplemental inverse/replay request |
| Build | #8 | OER-E4 Geometry | OPEN | 1 | 0 | Evidence request; comment is supplemental inverse/replay request |
| Build | #9 | OER-E5 Chemistry | OPEN | 1 | 0 | Evidence request; current C1–C4/F1–F4 scope governed by Round 082 |
| Build | #10 | OER-E6 Assets | OPEN | 1 | 0 | Evidence request; comment is supplemental inverse/replay request |
| Build | #11 | OER-E7 Exam & Question | OPEN | 1 | 0 | Evidence request; comment is supplemental inverse/replay request |
| Build | #12 | OER-PER-01 Persistence | OPEN | 0 | 1 | Evidence request; event is false-positive factor-number autolink |
| Build | #13 | OER-PF-01 Page Flow | OPEN | 0 | 0 | Evidence request; no response recorded || Build | #14 | OER-CH-01 Command & History | OPEN | 0 | 0 | Evidence request; explicitly remains open in shared audit register |
| Build | #15 | OER-PDF-01 PDF & Print | OPEN | 0 | 0 | Evidence request; no response recorded |
| Build | #16 | OER-PO-01 Project Owner | OPEN | 1 | 0 | Routing/delegate request only; no delegate decision |
| Build | #17 | G3 Persistence | OPEN | 0 | 0 | Technical clarification unanswered |
| Build | #18 | G3 Document Core | OPEN | 0 | 0 | Technical clarification unanswered |
| Build | #19 | G3 Command & History | OPEN | 1 | 3 | Owner policy decision recorded; technical proof remains open |
| Build | #20 | G3 Project Owner | OPEN | 1 | 3 | Owner policy decision recorded; technical proof remains open || Legacy | #3 | Exam-template layout defect | OPEN | 0 | 0 | Historical bug report; no current acceptance/closure evidence |
| Legacy | #22 | Formatting-page grade fields | OPEN | 0 | 0 | Historical proposal superseded by current grade decisions |
| Legacy | #26 | Phase 2 roadmap gates | OPEN | 0 | 0 | Historical tracker; old Phase 2.5/E5 scope superseded |

- **Disposition:** All 20 actual issue bodies and event histories have been classified at the request/provenance level. The ten comments are reused from Round 083; no duplicate comment review or INV/SRC identifier is created. No formal engine-owner evidence package or test result is inferred from an evidence-request body or a supplemental comment. The only issue comments carrying owner policy decisions are #19/#20, and their technical gates remain open.
- **Evidence boundary:** Read-only issue bodies, comments, events, audit registers and linked commit metadata. No issue was commented on, closed, reopened, labeled, assigned or otherwise mutated. No tests, CI, build, APK, device, PDF or print verification was performed.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No issue, PR, inventory, audit register, Core brief, engine/system specification, source, test, workflow, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Reassess the R0/R1/R2 exit criteria using the now-reconciled 43 PR metadata records, 20 issue bodies/events and corrected Legacy merge provenance. Identify the first remaining uncovered source/ref class and its exact next retrieval step. Do not edit the cumulative inventory, recalculate percentages without a complete denominator, close C or begin D.


## Round 087 — Complete recursive tree census for remaining current branch heads (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This resolves the remaining recursive-tree retrieval step identified by R0 in Rounds 055–058 and re-assessed in Round 086. It is a source-tree census only, not semantic re-review of settled branches.
- **Exact branch census:** Fresh read-only branch listing returned 101 Build refs and 35 Legacy refs (136 branch refs), resolving to 103 unique current head commits. The Round 048 tree audit already covers 47 of those current unique heads. Round 058 additionally covers Build main and the frozen Run #1967 production baseline; Legacy main was already among the Round 048-covered heads. Therefore 54 unique current head commits remained for this tranche.
- **Commit-to-tree resolution:** Retrieved each of the 54 remaining Git commit objects and obtained its exact root tree SHA. These resolve to 52 unique tree objects: 48 Build trees and four Legacy trees. Two pairs of distinct commits share identical trees; one commit is shared by two branch refs. The exact branch/head/tree crosswalk is below.
- **Recursive tree result:** All 52 unique trees were fetched with recursive=1; every response returned truncated=false. Across these trees, total entries range from 67 to 180, files from 47 to 151, and directories from 20 to 30. No tree exceeded the API's recursive response limit; no subtree fallback was needed.
- **Exact branch/head/tree crosswalk:**

| Repository | Branch ref | Head commit SHA | Root tree SHA |
|---|---|---|---|
| Build | design/noon-home-screen | b410446a3414e729fbe5922c98efd8d4d24baec5 | 2227a10fa2100d6f9559d57545d1ed4e3181d9c0 |
| Build | diagnostic/ab-flutter-material | e05068871d99a0a5876c1d3deb5fac7677fc6307 | 5f067a392ae2d1ba470108f4695ea84a731a97b9 |
| Build | diagnostic/ab-material-ui | a53e031f46509bedd2761cd8601f8f772521a211 | dd844938f3f0cb1a99f2b946c7e12fafed27f4a8 |
| Build | diagnostic/c-material-ui-gapless-artwork | d4cd87910d462bf8a04c4ff7dfbad5bc40f73e09 | 6a37ae4007d3584d8d4415c82ca467d0052ceae5 |
| Build | diagnostic/disable-route-snapshotting-test | 6deb4ca0e51d78d4243f1a601e5f1c869f8c1b09 | 4305bbe16e32b911082bf29d3a7354dc6d8c7fe6 |
| Build | diagnostic/home-artwork-ab | eb7d07532b75b951568d21b4567388c1a557ccbb | 29113f065b05a73d9a6e7688bd8f45815c66bf8f |
| Build | diagnostic/image-lifecycle-trace | 3be88c77eadd464858cdba662a663ea073718d5f | 44e551b452a1121f1877e75d032c41226410fe2e |
| Build | diagnostic/image-stream-resume-trace | e82db3179e804140e983c5804ce403f25bd788b6 | 6ce52341a099d32c201f9a6f958f148bd0172970 |
| Build | diagnostic/isolate-material-app-root | 1b42bdac212f536cacc19a482fdba0cafff16f91 | 6e29501f6d97ddece69b8712f305d55a4de36172 |
| Build | diagnostic/isolate-material-ui-bridge | 8431637f016da45127057094f5f683ef9169f138 | 935e477aa7dfa1d08bb906df3b7a993c460f01ee |
| Build | diagnostic/purple-template-lifecycle-trace | 756656832eaa9affede89f3b408c7d6e3b155e08 | a18f75ff03718c57f02853a4320127c2a7d94182 |
| Build | diagnostic/runtime-isolation-panel | 1c52e49c6304858f8fc443fea5f95637984f5917 | a06cacdbd0e473ed6b2a4c178db36f7f807346bf |
| Build | diagnostic/three-images-removed | 2f69f8e51244bba3fd1de22a4468bc22e9e705c7 | c5353d0474d6f2a72f9765fbad1bf7299444b200 |
| Build | docs/noon-dependency-priority-matrix-v0.3 | d55eb7ce03ce9c3b69510792cc3bd91ed30f81a7 | 70197bb4de45710474c301ee4e1115f2cafd372f |
| Build | docs/roadmap-preparation-package | 29d898b7d618460ebe12b643aae58fb6538aa3ff | caaf3aec214f737fa99b67dacc7b59497f32c4f9 |
| Build | experiment/replay-batch-1 | ffbe328ea75ae6e694e98bc85ce86e1821e69bab | c1fac95982785bef4fb8c7f6add0909eff7600df |
| Build | feature/central-theme-system | 30eea9982a026980f4d8dc1d2cd5e16caf60fe23 | fbc576c6a163233b5eb3ced28e15816a7dc7e1fb |
| Build | feature/noon-phosphor-icons | dbdd711206eb491a721f43c5c372699e4c8f17f5 | db0cdd5f4b82fc3776b8b7f9971594c1af1d2204 |
| Build | feature/settings-oneui8-batch-2 | d98f8fc9d8e41d1e9e8654ecf70ef4cb1586aa9f | b8f5f9c3cf5663a7b1e99f2fbe95cab5044857ec |
| Build | feature/settings-structure-batch-1 | 84e23b999d305c1a26e21c7470518fa0f0b154fd | 3eb78cce6c57a214a9ec7492e08bb9f81c93c440 |
| Build | fix/arabic-grade-total-words | 3b46e2a686d40728d5d9c5e48e5a63dca900ea68 | e5dbf4e007ff2b91af3c5ed356243c03bb4bbc3b |
| Build | fix/ci-trigger-release-prs | 3f2632fbc879126470df7040da26dd3ffaabbcfb | 12e156a59e3ab41dbcf86b46eb7568a07de62ca9 |
| Build | fix/disable-backup-in-initial-release | aa4355b1f224d035e7b4475fcfe62838b92cfba3 | d859897d95b92c207d5418e3cd28fbb9a1dd3d2c |
| Build | fix/image-route-snapshotting-current | d1477b645791adefd3e0da57041391b679e5e189 | 0952b2e259a5b4dbbb752c5e7ecf17f51faa8bd9 |
| Build | fix/image-route-snapshotting-from-1965 | a02fd90b27d4d660757940d09a46526f6ce8782b | 78770b1f67d9d65631c68a8325fba91f8da7be96 |
| Build | fix/original-bottom-nav-settings-stage-2 | 0b019d59b53a81385c8f45f02bf22a7398f5e197 | 76aebc1ca4464cb378dbefd00df63af757cd47f9 |
| Build | fix/question-editor-layout-and-home-actions | 4079dfb4e6ac022a4f323e29d1df762302d2e5ae | 6a7574a39a8cb2f0762a101cea51d0eadde1de8b |
| Build | fix/question-grade-persistence-from-216 | f39b2195630859c5b1c219e6bd9f1c51387e94f1 | ffc4a4654fa6bb0cb38b06564c77fa6d9753751c |
| Build | fix/question-reflow-grade-grid-drag-drop | fa656bad30e7b4b8311fa110fec85831e0e2f899 | 16010b23e5161afbedd4bfd91a7ff11bfa9828b7 |
| Build | fix/static-image-delay-route-snapshotting | 1443be82d3f365641c2dad03bd77c6eb4fbc3842 | 611272ec4dcb40964029af23ac4123842421512c |
| Build | fix/storage-isolation-layout | 7e94adbd5a7d640e9bfb1091c566d70e2d19311c | 2c3deada39264d777dc3f9da6425d9f356f4dcee |
| Build | fix/storage-separation-initial-release | e2f4c77fdc20e9d11c04d2295556e1aa822e2b38 | 1e1e198d5235886eb4f128effbde51886fce5953 |
| Build | fix/v5-master-architecture-review | 8702f784c2b143f229979b432f995c4e0781d4de | ec49bf95554fe9d17ff987e0826c4e652f7428ce |
| Build | fix/zoom-fit-bounds-centering | 4a0ed026dd392e381c90da1dbce87109c07b2af6 | 6d6ce30021d3fe75264554dbc93fb1fa1488f773 |
| Build | fix/1596-pdf-import-navigation | 96bf8ba6c5b2acaefe4dd1e9b2db25b57ea4396e | 7a5fd619e2cfd7aaa98fee2239e30c3b3ae3618f |
| Build | investigation/image-lifecycle-circle-1-from-1965 | 9dd716a18035bfe24f591c13e47b90028654ac66 | 0262c1974b59f77e7663ec1aaf9b450ba4702e6a |
| Build | investigation/image-stream-lifecycle-predictive-back | d981110ff53472f1235108ccd5dedbd7c6665187 | 80091c129adae0878ea285a278e9923aeb487c28 |
| Build | investigation/noon-background-return-scope-correction | 7879d13e016fbc99ca2796c28a8c13e74e9a33bf | 4c2b6275c287a210bd8639817478c3330148a7ff |
| Build | investigation/route-snapshotting-flutter-3.50.3; work/android-route-snapshotting-fix | 991c7d5186b3057dda2e92f5e72c774901c7a56c | 38492655f708f5bd9d2e9689e23abe41205da158 |
| Build | investigation/static-image-delay-root-cause | b8f59954769f206555ad999cd9fef8700f863472 | 0d95374347ae63cd3a8a7f4e68ea08f19b932ac6 |
| Build | merge/freeze-backup-controls-initial-release | f2c891b8410302cb8ede3d5ca88348f858c6a72d | d859897d95b92c207d5418e3cd28fbb9a1dd3d2c |
| Build | phase-2-engine-map | aa840c9237ff3f835b831c472c9efaf474b9590e | a95207f1d03c0e74523951e34f715fc05d05287a |
| Build | prototype/initial-version-ui-fixes | abda79c8818434d7e3f5a721c9c276866ea627a0 | 31b9c6238fafdd5c2a7badf7e5aa5e587cd20e53 |
| Build | recovery/base-1594-selective-1622-fixes | ad3da4f194f452e6225ae4ce4182e33ca2d2a608 | 1b211004e0d8605e3113e72ba5b5f0997effe734 |
| Build | release/initial-exam-ready-2026-12-03 | 279833ddfce552f52f24bb86e68bc3860656995d | 12e156a59e3ab41dbcf86b46eb7568a07de62ca9 |
| Build | restore/exam-language-dialog-from-run-1306 | 27f1f1d7ce37c3df0514c2401111b75723a67ed4 | b47071c39803ec30dce25cb76ece8124560864d5 |
| Build | review/restore-concurrency-policy-final-review | e1d95ee49e34d90953a00b56871f78e1d2762d18 | b2c8e6ab8c7661848ec01a9d0be587695f30bab1 |
| Build | work/android-route-snapshotting-release | 28bfe1356cc29cbcfea522024bb058887c71fab5 | ec9087c0924f003ca4e5429a7148160f5d773738 |
| Build | work/material-ui-batch-3 | ebf948e8103313d4dcf7b5708cf6e41557e94a53 | 815f8bb51bc5b5c36ef75e6fb0a6f5853756c199 |
| Build | work/snapshot-root-cause-1965-clean | 86aaf0d8070940d24c26ee9ed2930e15af601655 | fb747b432fc02c679aeb2044836200adecfe4213 |
| Legacy | architecture/modular-editor-foundation | 43c28d333f7453ccb2a117c275207d6e6e06cdeb | 9aeb1a9a91b3d192821b5bcd9dfc538befc75870 |
| Legacy | feature/e1-minimum-core | 0ee86efa8e65c2b3dc03b82e57d2605eec83536f | 5f497efab859784193979a25cd66a2d76c3a5d4e |
| Legacy | phase-2-engine-map | 27b93826711765e24bc46d777c784fb9f69f3b9f | 594d131941eecc95a73799105a7c2f0c6d31d063 |
| Legacy | phase-2/textpainter-parity-isolation | e18e3b5705ad9fb998c09bdc42d411698a00e87d | b8e39b32efe89d060909a58f13e97dd14c452a39 |

- **Duplicate-tree and shared-head resolution:** fix/ci-trigger-release-prs and release/initial-exam-ready-2026-12-03 share tree 12e156...; fix/disable-backup-in-initial-release and merge/freeze-backup-controls-initial-release share tree d859...; investigation/route-snapshotting-flutter-3.50.3 and work/android-route-snapshotting-fix share the same commit 991c7... and tree 384926.... These are shared source snapshots, not independent tree content.
- **R0 disposition:** Recursive tree retrieval is now complete for all 103 unique current branch-head commits at this snapshot: 47 carried from Round 048, two additional heads from Round 058, and 54 newly retrieved here. This closes the branch-head recursive-tree retrieval gap for the 101/35 census snapshot; it does not close R0's full source map, branch semantic review, PR/issue attachment review, R1/R2 omission review or the no-omission gate.
- **Moving audit-branch boundary:** The docs/roadmap-preparation-package row pins the exact audit-branch snapshot at commit 29d898... and tree caaf3... (180 entries, 150 files, 30 directories). Subsequent append-only progress commits may change that branch's progress-file blob/tree SHA without adding paths or changing its source categories; this self-referential documentation delta is not app-source evidence.
- **Evidence boundary:** Recursive tree metadata and full path enumeration were retrieved for the exact tree SHAs above; all 52 new tree responses were complete. This does not imply semantic review of every file in every branch or implementation acceptance. No branch was checked out, modified, merged or deleted.
- **Change boundary:** Only this progress log was updated on docs/roadmap-preparation-package. No inventory, methodology, V5, source, test, workflow, PR, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Compare the path/source categories exposed by the 54 newly tree-censused heads against the existing SRC register and prior branch rounds. Identify only previously unrecorded paths or provenance gaps; do not repeat settled branch semantic reviews, edit the cumulative inventory or recalculate percentages without the full denominator.


## Round 088 — R0 branch-tree path/source-category crosswalk and unpinned provenance groups (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round follows Round 087's explicit path/source-category crosswalk action. It does not close R0, the no-omission gate, or Stage C.
- **Tree and ref coverage:** Reused the exact 54 branch-ref / 52 unique-tree census from Round 087; all recursive tree responses were complete (truncated=false). Every one of the 54 branch names is already referenced in the earlier progress log or existing inventory. No previously unknown branch name was discovered by this crosswalk.
- **Crosswalk method and limit:** Compared the tree-exposed path categories with the existing cumulative inventory and earlier progress records. This is a path/provenance audit, not a semantic review of every file, a merge-base diff, or proof that a file's behavior was accepted. A path's presence in a branch tree does not establish that the branch introduced it, that it is current production code, or that its tests passed.
- **Material UI / UI-source provenance gap:** Earlier rounds 023, 025 and 040 refer to the UI/Material workstream and classify its branch lineage, but the following exact path/blob variants are not pinned as file sources in the cumulative SRC register:
  - docs/architecture/MATERIAL_UI_MIGRATION_BATCH_PLAN.md: 28b791b163478bb6a95e311a0bacea242dfd5b0f on diagnostic/ab-flutter-material, feature/central-theme-system and feature/settings-oneui8-batch-2; 3b77326c7e2e1517ce29ec5f330ef013539580c7 on work/material-ui-batch-3.
  - docs/architecture/MATERIAL_UI_TARGET_ARCHITECTURE.md: 66623a57d7fe894cda515193c80f2ed41fe7f7ff across the inspected Material UI refs.
  - docs/architecture/MATERIAL_UI_UNIFICATION_TRACKER.md: 5a23f83ec280338da4651263d613e10eeae65394 on feature/central-theme-system; 0e6885c4c0c8a97db4f2719c49015070becce13f on diagnostic/ab-flutter-material and feature/settings-oneui8-batch-2; 4098d36e01ffc832fd625ea828ce6ada442d29f7 on work/material-ui-batch-3. These are distinct document versions; do not collapse them into one blob or infer that one branch contains another's exact tracker revision.
  - Additional unpinned paths include docs/architecture/TECHNOLOGY_FOUNDATION_REVIEW.md (aa691f79fa9b5a05621ed5ad79ebb952e69223ea), docs/plans/MATERIAL_UI_BATCH4_PROGRESS_AUDIT.md (56689bae4f17b5942fec8cc3d5d4dace8e374c9d), docs/plans/TEMP_DARK_MODE_ICON_VISIBILITY_INVESTIGATION.md (26e17f0589ee7dfa6a3dfe320182157167f0f339), docs/governance/CHANGE_CONTROL_POLICY.md (7a7545eabff1e74405959a5bb34e459bc03736a3), and docs/diagnostics/HOME_ARTWORK_MATERIAL_AB.md (204b48941393fa556d1de99b19949a4f52406c81).
  - UI source/test examples exposed by these trees include lib/data/app_storage.dart (7bc81537bbaf195dfb961be5c98804a76e846067), multiple distinct lib/features/home/noon_home_page.dart blobs, multiple lib/widgets/samsung_style_date_picker.dart blobs, test/app_storage_test.dart, test/noon_home_page_test.dart, test/settings_navigation_test.dart, and test/dark_mode_icon_visibility_diagnostic_test.dart. Home artwork assets noon_home_dark.png and noon_home_light.png are also present in these refs. Exact branch-specific variants must remain separate until their lineage is reconciled.
- **Image-lifecycle diagnostic provenance gap:** Round 047 classified the five image-diagnostic refs by branch purpose and broad path categories, but did not pin the following exact artifact paths/blobs in the SRC register:
  - On investigation/image-lifecycle-circle-1-from-1965 (head 9dd716a18035bfe24f591c13e47b90028654ac66, tree 0262c1974b59f77e7663ec1aaf9b450ba4702e6a): docs/diagnostics/NOON_COMBINED_LOGS_CROSS_CIRCLE_EVIDENCE_INDEX.md (fec7ce87a1daba3626012f32e0e24c335f4edbcc); NOON_FLUTTER_DIAGNOSTIC_SDK_CI_DESIGN.md (631bc0343774368e62165c3340e3767b2414df1a); NOON_IMAGE_INVESTIGATION_MASTER_REFERENCE.md (25d0f6481f1a964527665e0780be4e9f32211aea); NOON_IMAGE_LIFECYCLE_CIRCLE_1_INVESTIGATION_MAP.md (c276ffbec15081f16ef4ce094ed72e256884f2ff); NOON_IMAGE_LIFECYCLE_CIRCLE_1_PATCH_REVIEW_DRAFT.md (a6095c36cb9fd30f9d8508d333a8118b340e280a); NOON_IMAGE_LIFECYCLE_CIRCLE_1_PROGRESS.md (2c9f6747d7e33dbb6c8ecea4b88d8b84bdcaf018); and NOON_IMAGE_LIFECYCLE_CIRCLE_1_UNIFIED_PROBE_MATRIX.md (f59cebb66801e43acbb00b02d7f524bd4ae9a6b2).
  - The same tree contains noon-image-probe-phone-apk.yml (1adfced4b59afe50cc6f04963f7f7526b6dfda45), noon-image-probe-sdk-validation.yml (897affb15b0b274efee3606b2bc7582d3ae5ca53), tool/flutter_patches/image_lifecycle_3.50.3.candidate.patch (0d988b36e4cae4907155496bbd6471662ef7c79e), and image_lifecycle_3.50.3.reconstructed.patch (300d91c464787f3cc45f8205acc60ae78219ceea).
  - Related diagnostic refs contain lib/diagnostics/image_lifecycle_probe.dart with distinct blobs 3310794e33b5a6cdfd27b9b6596e21f8864026b1 and 65f096227886f4509b70f11449f1f8414ec958b1; lib/diagnostics/database_diagnostics.dart (2d73133675284824515fb3fa2ecf4ffdc9ee2758); lib/diagnostics/purple_template_diagnostics.dart (3c4f6c91fd1b0c93e4405012490b07a20f8181b3); and diagnostic workflow variants home-artwork-diagnostic.yml (e22abbf2dd3658c2974cfcb1aef8650b48408fc0) and image-lifecycle-diagnostic.yml (f36dd3217138430ea227119d1223a3d4567c5aac / d645dde583c95f842db3077e8cac0b886ac4fb2a).
  - scripts/verify_change_scope.py is present with blob 9f8de1a8a0875be9a755198b636ba0218448af35 across several diagnostic trees. These are diagnostic/governance artifacts, not independent product requirements, production acceptance, or proof of a root cause.
- **Additional test-path carry-forward:** The tree census exposes further test/engine_poc/question_layout_* diagnostic tests on work/snapshot-root-cause-1965-clean. Their exact path/blob-to-existing-test-evidence crosswalk remains open. Do not rerun them or reopen the settled route/image investigation merely to fill this provenance gap.
- **Disposition:** The branch families themselves are not new; the gap is exact file-level provenance and distinct blob lineage for supporting documents, UI source/tests, diagnostic probes, workflows and patch artifacts. No new product INV is inferred. The cumulative inventory is outside the editable-document scope and was not changed; no new SRC IDs were assigned in this round.
- **Evidence boundary:** Read-only recursive tree metadata, exact blob SHAs and existing progress/inventory text. No file contents of the diagnostic patch or probe internals were used to reopen their technical conclusions. No tests, CI, build, APK, device, PDF or print verification was performed.
- **Change boundary:** Only this progress log is updated on docs/roadmap-preparation-package. No inventory, methodology, V5, functional audit register, engine/system contract, source code, test, workflow, branch ref, PR, issue, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation or workstream closure is justified.
- **Next permitted action:** Continue the path/blob crosswalk for the remaining unpinned test/engine_poc files and the other branch-specific UI, storage, PDF-import and grade-layout artifacts. For each, first check whether an existing SRC/INV record or prior round already covers the exact blob and evidence boundary; record only genuinely new provenance. Do not modify the cumulative inventory, rerun settled diagnostics, infer implementation acceptance, close C or begin D.


## Round 089 — E5 merits confirmation and remaining test-blob provenance (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round confirms the previously recorded Round 082 E5 adjudication against the detailed old/new specifications and continues the exact path/blob crosswalk required by Round 088. It does not reopen the settled E5 decision or close C.
- **E5 merits confirmation:** The former §36 C1–C6 model remains a valid historical functional taxonomy: notation/formulas, equations/reactions, molecular structures, chemistry diagrams/apparatus, quantitative chemistry and authoring/integration. The current §8.0 model is the better release-one architecture for NOON: C1 authoring orchestration, C2 typed formula processing, C3 typed equation/reaction processing, and C4 chemistry-specific scientific validation; F1–F4 describe the teacher-facing release-one capabilities. The reasons are separation of semantic responsibilities, reuse of E2/E3/E6 and shared-system capabilities, avoidance of a second general text/math/diagram/PDF engine, and keeping advanced specialist editors out of the first release.
- **Important scope safeguard:** Choosing the current C1–C4/F1–F4 architecture does not mean suppressing chemistry topics that appear in school questions. Teachers must still be able to author ordinary textual questions and use supported formula/equation objects. Basic curriculum-required numerical work may be authored as text and use E3 general mathematics where applicable; E5 retains chemical meaning, units and domain-specific validation. Any typed quantitative chemistry object, specialist molecular-structure editor or apparatus/experiment drawing editor remains a separately governed extension unless an exact Grade 1–9 textbook requirement and an explicit scope decision bring a bounded capability into release one. Curriculum coverage must be established from named authoritative Aden/Sana'a editions and school-year evidence; the available secondary summaries are discovery evidence only.
- **External curriculum cross-check:** Publicly indexed Grade 9 Yemen Science contents identify solutions/preparation, acids and bases, and acid/base reactions; the second part includes reactions of elements/compounds, carbon/CO2 and halogens. This supports the need for formula and reaction authoring, but does not establish the full Grade 1–9 curriculum corpus, nor does it by itself require standalone molecular-structure, apparatus-drawing or typed quantitative engines. The existing curriculum-evidence gate remains OPEN.
- **Decision status:** Round 082 already records the project owner's current decision (2026-12-25) selecting C1–C4/F1–F4 for current release-one planning, without claiming recovery of the earlier chat authorization. This round confirms the merits of that disposition; no new owner decision is inferred and no further E5 approval is requested. Preserve C1–C6 as historical traceability, not as a parallel current component architecture.
- **Remaining test-path crosswalk:** On Build branch `work/snapshot-root-cause-1965-clean`, exact current test blobs were fetched:
  - `test/question_layout_test.dart` — `4ab67e1484a84154201c0a963b3ee0a33f7e680f`; not found by exact blob or path in the cumulative SRC inventory. It tests QuestionLayout text-height measurement/wrapping; authored test source only, no execution claim from this fetch.
  - `test/exam_document_test.dart` — `a54ba2e1063431e521309d4897a4c7edf8bcfbde`; not found by exact blob or path in the cumulative SRC inventory. It includes exam-document title/metadata behavior; authored test source only.
  - `test/exam_grade_grid_test.dart` — `10a2a028231de861572ab2ae584b9b634deb6f99`; the path is already represented by SRC-NEW-143 and SRC-OLD-101, but neither pinned blob matches this exact branch version. Treat as a distinct test revision pending content/lineage comparison, not a new feature requirement.
- **Tree/path correction:** The fetched current tree for `work/snapshot-root-cause-1965-clean` is complete (`truncated=false)) and contains these tests under `test/`; it does not contain a `test/engine_poc/` directory. Therefore the Round 088 phrase “test/engine_poc/question_layout_*” is not confirmed for this exact branch head. Keep the exact paths above; do not carry forward the earlier directory assumption.
- **Evidence boundary:** File retrieval and blob/path matching only. No tests were run, no branch was modified, and no production acceptance is inferred. The cumulative inventory and all source files remain unchanged.
- **Change boundary:** Only this progress log is updated on `docs/roadmap-preparation-package`. No inventory, methodology, V5, functional audit register, engine/system contract, source code, test, workflow, PR, issue, branch ref, build, APK, device state or frozen Run #1967 baseline was changed.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Compare the exact three test blobs above with their owning source/test implementations and prior branch records, then continue the remaining Round 088 UI, storage, PDF-import and grade-layout path/blob crosswalk. Record only genuinely new provenance; do not rerun tests or reopen settled diagnostics.


## Round 090 — Production-baseline test/source lineage and Round 088 provenance crosswalk (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round completes the first exact test/source comparison from Round 089 and advances the bounded Round 088 path/blob crosswalk. It does not close R0, the no-omission gate or Stage C, and does not authorize D.
- **Additional explicit E5 owner confirmation:** On 2026-12-25 the project owner explicitly approved the adjudicated release-one architecture: C1–C4 are the current E5 software-component structure; F1–F4 are the release-one functional scope; the former C1–C6 remains a separate historical capability/traceability taxonomy, not a parallel implementation architecture. This is recorded as a new explicit approval event, not as recovered evidence of the earlier chat authorization. The curriculum-evidence gate remains open; deferred specialist capabilities are not deleted. No code, engine contract or architecture source was changed.
- **Exact three-test comparison:** On Build branch `work/snapshot-root-cause-1965-clean`, all three test files and their owning source files were fetched and matched against the frozen production commit `217a9cb4169d6d64522e8ecfdbcd16417408a039` and branch `feature/purple-template-programmatic`. All six exact blob SHAs match across the three refs:
  - `lib/features/editor/question_layout.dart` — `e99aa2f3d90f2556bcd69f4720fd48674fbdbf29`; `test/question_layout_test.dart` — `4ab67e1484a84154201c0a963b3ee0a33f7e680f`. The test exercises explicit multi-line height, natural wrapping, English LTR measurement, vertical-label height and bold/italic measurement. The source implements `QuestionLayout.measureHeight` and `measureVerticalLabelHeight`. The source blob is already pinned as SRC-OLD-093; the exact test path/blob is not in the cumulative inventory.
  - `lib/models/exam_document.dart` — `c2de7278a9556f21ae9c5e9a781e0f1f266ea4ee`; `test/exam_document_test.dart` — `a54ba2e1063431e521309d4897a4c7edf8bcfbde`. The test covers paper-title normalization, canonical date parsing/formatting and legacy migration, early-primary Arabic subject naming, document/page/element/settings round-trip, imported-page data, embedded project attachment save/reopen, logical question fragments and side-label persistence. Neither exact blob is pinned in the cumulative inventory. SRC-NEW-042 pins an older Build-main model blob `3f187ada91b1eeca2d02df80b0d4cf0d174358be`, not this current model revision.
  - `lib/widgets/exam_grade_grid.dart` — `181b19f7653a36e173af2e459ecd80d3e9a0da96`; `test/exam_grade_grid_test.dart` — `10a2a028231de861572ab2ae5849b9b634deb6f99`. The current implementation has six question slots per page, identity-indexed page membership through `pageQuestionIndexes`, and guarded legacy positional-grade resolution; the test covers safe legacy resolution, non-contiguous visible question indexes, six-slot capacity, fixed geometry and totals. Neither exact blob is pinned in the cumulative inventory. SRC-NEW-037 pins the older Build-main source blob `057fe8c511554326fb44ad7885405099eacad052`; SRC-NEW-143 and SRC-OLD-101 pin different test blobs `9112f5af1f7463d8627de26c08edd14fa8836f2b` and `68da0983c16a84dbe6767afcf87bb26fac32653c` respectively.
- **Grade-grid historical variants:** The Round 066/068 Build-main source/test pins (`057fe8...` / `373962...`) and the storage-branch variant (`3a6dcb2351edd03797d8537be744f50f2ae9f40a` source; `df5cb35e3e3960537078188de2772bfd93f1401e` test) are distinct from the frozen-production pair above. The latter pair is also present on the current `feature/central-theme-system` and `work/snapshot-root-cause-1965-clean` trees. The three dynamic-grade-grid documents on `feature/central-theme-system` are separately pinned by tree inspection: specification/execution plan `55b73ba6dd50d67097d64bfe354ac18fa374d3e8`, handover `9e63892d8d5ddabb4786fee48ea7bf72560034b5`, progress `9602eb878e69b7223115eccfc8f8f8ba737c9752`. These exact blobs are not in the cumulative inventory. Their differing status statements are retained as document-specific historical evidence; no implementation acceptance is inferred.
- **UI / Material provenance cross-check:** Rechecked the Round 088 exact UI-document blobs against the cumulative inventory; none of the listed exact hashes is pinned there, and no duplicate INV/SRC identifier was created. The four relevant branch trees were complete (`truncated=false`). Additional exact source/test/asset variants are:
  - `lib/features/home/noon_home_page.dart`: `c46b594711d219a6f8f78484c535ab230521bc59` on `diagnostic/ab-flutter-material`; `9f4f2a2b5d5b29c0deb385cd119cf67e3cdd648d` on `feature/central-theme-system`, `feature/settings-oneui8-batch-2` and `work/material-ui-batch-3`.
  - `lib/widgets/samsung_style_date_picker.dart`: `5d891e289fe4485eb0f8acc48784759c3701fd8b` on the first three refs; `00d49a89a98ebd33263fec71067ef5f5f633a126` on `work/material-ui-batch-3`.
  - `test/noon_home_page_test.dart`: `f216f8103f68ccb505c8831c861dfea8064ff997` on `diagnostic/ab-flutter-material` and `feature/settings-oneui8-batch-2`; `81e3ed035630ca6dacd482f6b6a9104ae5b5b772` on `feature/central-theme-system`; `3c8a80235f1ef6e0e2e363e077c9e397c35bbeff` on `work/material-ui-batch-3`.
  - `test/settings_navigation_test.dart`: `430a80569023354eab24c6ed867f4dca67958d70` on the first three refs; `1c91402978a8f40389f67ce3b9327aca7cd1c174` on `work/material-ui-batch-3`. `test/dark_mode_icon_visibility_diagnostic_test.dart` is `58e06eda2918743416173895b1eaabd982e67789` on the first three refs.
  - `assets/images/noon_home_dark.png` and `assets/images/noon_home_light.png` are shared across all four trees at `1dd656b196278ab146b325f72deeb2b19b703136` and `9b198bb85427f31e47c0ceca4849d3684878fe05` respectively. These exact source/test/asset blobs are not pinned in the cumulative inventory.
- **Storage provenance and owner-boundary caution:**
  - `lib/data/app_storage.dart` `7bc81537bbaf195dfb961be5c98804a76e846067` and `test/app_storage_test.dart` `101d8a01ddc2582dd9da39a369c47535210317de` are shared by `fix/storage-separation-initial-release` and the inspected Material/UI branch family; neither exact blob is pinned in the cumulative inventory.
  - `lib/data/backup_service.dart` `227c4f6d00fc3c7586eace558c3a28719957f51f` is a distinct branch version from SRC-NEW-172's current-main blob `304d595c89871e8f42ba301863e8a103be9b3a55`.
  - `lib/data/exam_database.dart` has branch variants `2cf5757406fd0c8bf9e41024e65190c2c91d65d4` and `1180cb0ee79b938a7f6bf66c61654a8315cd906b`; the inventory already pins other revisions under SRC-NEW-170 (`e9eb91619ab7817757e94d1aa5e3c9672ec3082a`) and SRC-NEW-171 (`5f30513263c4ba2f590436e06f084b65e43f0e5c`). The two new branch variants are not pinned.
  - `lib/data/legacy_import_service.dart` `aff4d54e89d826a980d6fb562aacc8a5ca6cdde9` is another branch variant. SRC-OLD-075 and SRC-OLD-084 already pin the separate `e99a98...` and `d1f9eed...` revisions; the `aff4...` blob is not pinned.
  - `lib/data/storage_service.dart` `4e432acbba9de5a977cbb5d6f86d4409286b6390`, `test/storage_service_test.dart` `c0b7141dff8b99d742cb5822290d1b58ce9731f4`, and `docs/storage/INITIAL_RELEASE_STORAGE_ISOLATION_AUDIT.md` `11a4d7bc1efe686f764624ffdf185f2c2aa5321a` are present on `fix/storage-isolation-layout`; none is pinned in the cumulative inventory. The test is authored path-contract coverage only; it was not run in this round.
  - **Conflict classification:** The storage audit document is a branch-local historical proposal. It places SQLite under `getDatabasesPath()` and explicitly says not to move the database to Android/data or Android/media. This conflicts with the later owner-approved target recorded for NOON (database under Android/data; media/backups under Android/media). Do not treat the branch document as an adopted contract or alter the owner target. The same audit file says storage-specific tests did not yet exist, while the inspected branch tree contains `test/storage_service_test.dart`; the dated narrative is therefore stale relative to that tree snapshot on this point.
- **PDF-import provenance:**
  - `docs/project/PDF_IMPORT_FLOW_PROGRESS.md` `1f9ca7f0b93d946586a2e07749d495e5af0bb534` exists on `fix/question-reflow-grade-grid-drag-drop`. It describes picker cancellation, import-session asset handling and save/error cleanup, but explicitly records no build, automated test, emulator or physical-device verification. It is not pinned in the cumulative inventory.
  - `lib/features/editor/exam_editor_page.dart` `0b71506038eb76112129d873b6802cdb85e6eca1` is present on `fix/1596-pdf-import-navigation`. Reuse Round 036's already completed semantic review: the branch's latest commit only adds the PDF-import loading presentation; exact-head Run #1627 failed. This exact file blob is newly pinned here for provenance only, not as PDF parser/rasterizer acceptance.
  - Keep `legacy_import_service.dart` as legacy database/XML import evidence, not as the PDF parser or PDF & Print implementation.
- **Evidence boundary:** Read-only exact branch/tree/file retrieval and cumulative-inventory matching. All test files described above are authored source only; no test was run. No CI, build, APK, emulator, device, PDF-output or print verification was performed. No production acceptance, new feature requirement or phase assignment is inferred from these source blobs.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test files, workflows, branches, PRs, frozen Run #1967 baseline, build artifacts and device state remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged; no denominator-based percentage recalculation is justified.
- **Next permitted action:** Continue the remaining Round 088 branch-specific path/blob crosswalk, checking each exact UI, storage, PDF-import and grade-layout artifact against the cumulative inventory and prior rounds. Record only genuinely new provenance. Do not rerun tests, reopen settled investigations, modify the cumulative inventory, infer acceptance, close C or begin D.


## Round 091 — Diagnostic-artifact, asset and remaining test-path provenance (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round continues the bounded Round 088 path/blob crosswalk after Round 090. It records provenance only; it does not reopen image/route root-cause findings, close R0, close the no-omission gate, or authorize D.
- **Diagnostic branch/tree verification:** Re-fetched the exact branch-tip commits and recursive trees for `diagnostic/image-lifecycle-trace` (head `3be88c77eadd464858cdba662a663ea073718d5f`), `diagnostic/image-stream-resume-trace` (`e82db3179e804140e983c5804ce403f25bd788b6`), `diagnostic/purple-template-lifecycle-trace` (`756656832eaa9affede89f3b408c7d6e3b155e08`), `investigation/image-lifecycle-circle-1-from-1965` (`9dd716a18035bfe24f591c13e47b90028654ac66`), and `investigation/image-stream-lifecycle-predictive-back` (`d981110ff53472f1235108ccd5dedbd7c6665187`). All returned recursive trees were complete (`truncated=false`). No branch was changed and no diagnostic probe, patch or workflow was executed.
- **Circle-1 investigation documents:** The exact blobs below exist on `investigation/image-lifecycle-circle-1-from-1965`; none of these exact hashes or paths is pinned in the cumulative inventory:
  - `docs/diagnostics/NOON_COMBINED_LOGS_CROSS_CIRCLE_EVIDENCE_INDEX.md` — `fec7ce87a1daba3626012f32e0e24c335f4edbcc`.
  - `docs/diagnostics/NOON_FLUTTER_DIAGNOSTIC_SDK_CI_DESIGN.md` — `631bc0343774368e62165c3340e3767b2414df1a`.
  - `docs/diagnostics/NOON_IMAGE_INVESTIGATION_MASTER_REFERENCE.md` — `25d0f6481f1a964527665e0780be4e9f32211aea`.
  - `docs/diagnostics/NOON_IMAGE_LIFECYCLE_CIRCLE_1_INVESTIGATION_MAP.md` — `c276ffbec15081f16ef4ce094ed72e256884f2ff`.
  - `docs/diagnostics/NOON_IMAGE_LIFECYCLE_CIRCLE_1_PATCH_REVIEW_DRAFT.md` — `a6095c36cb9fd30f9d8508d333a8118b340e280a`.
  - `docs/diagnostics/NOON_IMAGE_LIFECYCLE_CIRCLE_1_PROGRESS.md` — `2c9f6747d7e33dbb6c8ecea4b88d8b84bdcaf018`.
  - `docs/diagnostics/NOON_IMAGE_LIFECYCLE_CIRCLE_1_UNIFIED_PROBE_MATRIX.md` — `f59cebb66801e43acbb00b02d7f524bd4ae9a6b2`.
- **Diagnostic workflows, probes and patch artifacts:** Exact path/blob pairs, all unpinned by the cumulative inventory:
  - `.github/workflows/noon-image-probe-phone-apk.yml` — `1adfced4b59afe50cc6f04963f7f7526b6dfda45`; `.github/workflows/noon-image-probe-sdk-validation.yml` — `897affb15b0b274efee3606b2bc7582d3ae5ca53`.
  - `tool/flutter_patches/image_lifecycle_3.50.3.candidate.patch` — `0d988b36e4cae4907155496bbd6471662ef7c79e`; `tool/flutter_patches/image_lifecycle_3.50.3.reconstructed.patch` — `300d91c464787f3cc45f8205acc60ae78219ceea`.
  - `lib/diagnostics/image_lifecycle_probe.dart` has two distinct branch blobs: `3310794e33b5a6cdfd27b9b6596e21f8864026b1` on `diagnostic/image-lifecycle-trace`, and `65f096227886f4509b70f11449f1f8414ec958b1` on `diagnostic/image-stream-resume-trace`.
  - `lib/diagnostics/database_diagnostics.dart` — `2d73133675284824515fb3fa2ecf4ffdc9ee2758`; `lib/diagnostics/purple_template_diagnostics.dart` — `3c4f6c91fd1b0c93e4405012490b07a20f8181b3`; both on `diagnostic/purple-template-lifecycle-trace`.
  - `.github/workflows/home-artwork-diagnostic.yml` — `e22abbf2dd3658c2974cfcb1aef8650b48408fc0`, shared by the first two trace branches; `.github/workflows/image-lifecycle-diagnostic.yml` has distinct blobs `f36dd3217138430ea227119d1223a3d4567c5aac` and `d645dde583c95f842db3077e8cac0b886ac4fb2a` on those respective branches.
  - `scripts/verify_change_scope.py` — `9f8de1a8a0875be9a755198b636ba0218448af35` across the inspected diagnostic trees.
- **Additional diagnostic test path:** `test/exam_loading_transition_diagnostic_test.dart` — `666cd7b23facfc01efb1b8b392bf408f628affc8` is present in the inspected image/route diagnostic trees and the current `work/snapshot-root-cause-1965-clean` tree. This is authored diagnostic test source only; the exact path/blob is not pinned in the cumulative inventory. No test was executed and no result is inferred.- **Remaining test-tree clarification:** The complete current tree for `work/snapshot-root-cause-1965-clean` (`truncated=false`) contains 15 files under `test/` and no `test/engine_poc/` directory. This confirms the Round 089 correction: Round 088's `test/engine_poc/question_layout_*` wording is not a valid path for this exact tree. A separate `test/models/exam_document_test.dart` exists at blob `0c50f3c16539da2ac9ec081b8153742a4dbde599`, distinct from root-level `test/exam_document_test.dart`; it exercises `ExamDocument` map round-trip, OCR/imported-page persistence, legacy defaults and semester metadata. The exact nested test blob/path is not pinned in the cumulative inventory. It is authored test source only and was not run.
- **Asset crosswalk:** The inspected diagnostic trees expose `assets/images/noon_home_background.png` — `70c471c7369fa15a5205333ed802f248c5de2b9c`, and `assets/images/school_logo_noon.png` — `ccc004075452fc90913dcd318c56cdf657a4ad8d`; neither exact path/blob is pinned in the cumulative inventory. The `noon_home_dark.png` / `noon_home_light.png` blobs remain the same exact unpinned pair already recorded in Round 090. By contrast, `official_exam_template_v2.png` — `3751010b35e52c53ff93a226e3ebecd30ebc2d34` is already pinned by SRC-OLD-061 and SRC-NEW-107, and `school_logoV2.jpg` — `c480cfc2d7b9d0b46a774271a7b0c8701d694057` is already pinned by SRC-OLD-062. Do not create duplicate source records for those already-covered blobs.
- **Interpretation boundary:** These image/route refs, workflows, probes, patches, diagnostic tests and assets are supporting diagnostic or historical artifacts. Their presence does not establish a new product requirement, production acceptance, a root-cause conclusion, a Flutter patch adoption, or successful test/CI/build/device verification. The already-settled route/image investigation remains closed to this roadmap-preparation task.
- **Evidence boundary:** Read-only exact commit/tree metadata, exact blob/path retrieval and hash/path comparison against the cumulative inventory. No probe, patch, workflow, test, CI, build, APK, emulator, phone, PDF or print operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow/patch files, diagnostic refs, frozen production branch and Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged; no denominator-based recalculation is justified.
- **Next permitted action:** Continue the remaining Round 088 path/blob reconciliation for branch-specific UI, storage, PDF-import and grade-layout artifacts not yet matched to prior source pins, checking exact path and blob coverage before recording only genuinely new provenance. Do not rerun tests, reopen settled diagnostics, modify the cumulative inventory, infer acceptance, close C or begin D.


## Round 092 — Storage branch identity and PDF-import provenance verification (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This is a bounded continuation of the Round 088 path/blob crosswalk. It does not close R0, the no-omission gate, or Stage C, and does not authorize D.
- **Storage exact-ref verification:** Re-fetched the listed files from their named branch refs and compared returned blob SHAs with the Round 090 observations:
  - On `fix/storage-separation-initial-release`: `lib/data/app_storage.dart` = `7bc81537bbaf195dfb961be5c98804a76e846067`; `test/app_storage_test.dart` = `101d8a01ddc2582dd9da39a369c47535210317de`; `lib/data/backup_service.dart` = `227c4f6d00fc3c7586eace558c3a28719957f51f`; `lib/data/exam_database.dart` = `2cf5757406fd0c8bf9e41024e65190c2c91d65d4`; `lib/data/legacy_import_service.dart` = `aff4d54e89d826a980d6fb562aacc8a5ca6cdde9`.
  - The same `backup_service.dart` blob `227c4f6d00fc3c7586eace558c3a28719957f51f`, `exam_database.dart` blob `1180cb0ee79b938a7f6bf66c61654a8315cd906b`, and `legacy_import_service.dart` blob `aff4d54e89d826a980d6fb562aacc8a5ca6cdde9` were verified on `feature/central-theme-system`, `feature/settings-oneui8-batch-2`, and `work/material-ui-batch-3`.  - On `fix/storage-isolation-layout`: `lib/data/storage_service.dart` = `4e432acbba9de5a977cbb5d6f86d4409286b6390`; `test/storage_service_test.dart` = `c0b7141dff8b99d742cb5822290d1b58ce9731f4`; `docs/storage/INITIAL_RELEASE_STORAGE_ISOLATION_AUDIT.md` = `11a4d7bc1efe686f764624ffdf185f2c2aa5321a`; `lib/data/exam_database.dart` = `2cf5757406fd0c8bf9e41024e65190c2c91d65d4`; `lib/data/legacy_import_service.dart` = `aff4d54e89d826a980d6fb562aacc8a5ca6cdde9`.
  - **Important path/ref correction:** `fix/storage-isolation-layout/lib/data/backup_service.dart` resolves to `304d595c89871e8f42ba301863e8a103be9b3a55`, not the `227c4f6d...` branch variant. The `227c4f6d...` blob is verified on `fix/storage-separation-initial-release` and the three Material/UI refs above. Do not attribute it to `fix/storage-isolation-layout`.
  - The branch variants remain distinct from the cumulative inventory's `SRC-NEW-170` / `SRC-NEW-171` ExamDatabase blobs (`e9eb916...` / `5f305132...`) and `SRC-NEW-172` BackupService blob (`304d595...`). The exact new branch variants remain provenance observations, not new requirements or accepted implementations.
- **Storage evidence interpretation:** `AppStorage` and its test concern persistent app assets/cache isolation. The `StorageService` source and authored test describe/test Android/data versus Android/media path construction, but no test was run. The storage audit remains a historical branch proposal and conflicts with the later owner-approved NOON target where it places SQLite under `getDatabasesPath()`; it is not adopted and does not supersede the owner target. No storage contract or implementation is approved by this provenance check.
- **PDF-import exact-ref verification:** `docs/project/PDF_IMPORT_FLOW_PROGRESS.md` on `fix/question-reflow-grade-grid-drag-drop` returned exact blob `1f9ca7f0b93d946586a2e07749d495e5af0bb534`. Its recorded flow covers picker cancellation, per-import session assets, save/error cleanup and return to Home; it explicitly does not establish build, automated-test, emulator or physical-device verification. `lib/features/editor/exam_editor_page.dart` on `fix/1596-pdf-import-navigation` returned exact blob `0b71506038eb76112129d873b6802cdb85e6eca1`; retain Round 036's bounded semantic review and failed exact-head Run #1627. This is not PDF parser/rasterizer acceptance. The two exact blobs are not pinned in the cumulative inventory.
- **Evidence boundary:** Read-only exact path/ref/blob retrieval, comparison against the cumulative inventory and reuse of prior semantic reviews. No test, CI, build, APK, emulator, device, PDF output or print operation was performed. No production acceptance, new feature requirement, architecture change or phase assignment is inferred.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, all source/test files, branches, PRs, frozen Run #1967 baseline, build artifacts and device state remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.- **Next permitted action:** Reconcile the remaining Round 088 UI/Material and grade-layout exact path/blob variants against the cumulative inventory and earlier rounds, reusing existing exact pins and semantic reviews rather than repeating them. Record only any genuinely new, not-yet-recorded provenance. Do not rerun tests, reopen settled diagnostics, modify the cumulative inventory, infer acceptance, close C or begin D.



## Round 093 — Material/UI exact-ref verification and grade-layout reuse check (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round continues the bounded Round 088 UI/Material path/blob crosswalk. It does not close R0, the no-omission gate or Stage C, and does not authorize D.
- **Material UI governing/supporting documents:** Direct file retrieval from the named refs reproduced the exact hashes already observed in Round 088:
  - `docs/architecture/MATERIAL_UI_MIGRATION_BATCH_PLAN.md`: `28b791b163478bb6a95e311a0bacea242dfd5b0f` on `diagnostic/ab-flutter-material`, `feature/central-theme-system`, and `feature/settings-oneui8-batch-2`; distinct `3b77326c7e2e1517ce29ec5f330ef013539580c7` on `work/material-ui-batch-3`.
  - `docs/architecture/MATERIAL_UI_TARGET_ARCHITECTURE.md`: `66623a57d7fe894cda515193c80f2ed41fe7f7ff` on all four inspected refs.
  - `docs/architecture/MATERIAL_UI_UNIFICATION_TRACKER.md`: `5a23f83ec280338da4651263d613e10eeae65394` on `feature/central-theme-system`; `0e6885c4c0c8a97db4f2719c49015070becce13f` on `diagnostic/ab-flutter-material` and `feature/settings-oneui8-batch-2`; distinct `4098d36e01ffc832fd625ea828ce6ada442d29f7` on `work/material-ui-batch-3`.
  - Additional supporting documents: `docs/architecture/TECHNOLOGY_FOUNDATION_REVIEW.md` (`aa691f79fa9b5a05621ed5ad79ebb952e69223ea`) and `docs/governance/CHANGE_CONTROL_POLICY.md` (`7a7545eabff1e74405959a5bb34e459bc03736a3`) were reproduced on all four refs. `docs/plans/MATERIAL_UI_BATCH4_PROGRESS_AUDIT.md` (`56689bae4f17b5942fec8cc3d5d4dace8e374c9d`) and `docs/plans/TEMP_DARK_MODE_ICON_VISIBILITY_INVESTIGATION.md` (`26e17f0589ee7dfa6a3dfe320182157167f0f339`) were reproduced on the first three refs; they were not found at those paths on `work/material-ui-batch-3`. `docs/diagnostics/HOME_ARTWORK_MATERIAL_AB.md` (`204b48941393fa556d1de99b19949a4f52406c81`) was reproduced on `diagnostic/ab-flutter-material`; it was not found at that path on the other three inspected refs.
- **UI source/test/asset exact-ref verification:** Direct retrieval confirmed all Round 090 path/blob mappings:
  - `lib/features/home/noon_home_page.dart`: `c46b594711d219a6f8f78484c535ab230521bc59` on `diagnostic/ab-flutter-material`; `9f4f2a2b5d5b29c0deb385cd119cf67e3cdd648d` on the other three refs.
  - `lib/widgets/samsung_style_date_picker.dart`: `5d891e289fe4485eb0f8acc48784759c3701fd8b` on the first three refs; `00d49a89a98ebd33263fec71067ef5f5f633a126` on `work/material-ui-batch-3`.
  - `test/noon_home_page_test.dart`: `f216f8103f68ccb505c8831c861dfea8064ff997` on `diagnostic/ab-flutter-material` and `feature/settings-oneui8-batch-2`; `81e3ed035630ca6dacd482f6b6a9104ae5b5b772` on `feature/central-theme-system`; `3c8a80235f1ef6e0e2e363e077c9e397c35bbeff` on `work/material-ui-batch-3`.
  - `test/settings_navigation_test.dart`: `430a80569023354eab24c6ed867f4dca67958d70` on the first three refs; `1c91402978a8f40389f67ce3b9327aca7cd1c174` on `work/material-ui-batch-3`. `test/dark_mode_icon_visibility_diagnostic_test.dart` is `58e06eda2918743416173895b1eaabd982e67789` on the first three refs.
  - `assets/images/noon_home_dark.png` and `assets/images/noon_home_light.png` were verified on all four refs at `1dd656b196278ab146b325f72deeb2b19b703136` and `9b198bb85427f31e47c0ceca4849d3684878fe05` respectively.
- **Inventory and prior-round crosswalk:** These exact UI/Material document, source, test and asset hashes remain absent from the cumulative inventory's exact source pins. Their provenance was already recorded in Rounds 088/090; this round verifies the branch-to-blob associations directly and creates no duplicate SRC/INV identifiers. The four branch families are not new branch discoveries and their file presence does not prove current production adoption, test execution or acceptance.
- **Grade-layout disposition:** Reused the exact source/test comparisons already recorded in Rounds 089/090, including the distinct frozen-production and historical branch revisions. No grade-layout test was rerun and no prior source pin or semantic finding was reopened. The exact unpinned current source/test variants remain provenance observations only; no new feature or acceptance claim is inferred.
- **Evidence boundary:** Read-only exact file retrieval and SHA comparison against the inventory and prior rounds. No tests, CI, build, APK, emulator, device, PDF or print operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/assets, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Check whether any remaining exact UI/Material or grade-layout paths from the Round 088 tree census lack a path-level disposition in prior rounds; if they are already represented, record no new item and move to the next unreviewed Round 087/088 source-category gap. Do not repeat exact fetches, rerun tests, modify the cumulative inventory, infer acceptance, close C or begin D.



## Round 094 — Material UI root-isolation diagnostic branch path/blob crosswalk (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round continues the Round 087/088 source-category crosswalk for the five Material UI/root diagnostic refs classified broadly in Round 040. It does not reopen the settled image/route root-cause work, close R0/C, or authorize D.
- **Exact branch refs and complete trees:** Rechecked the five branch refs against the exact heads recorded in Round 087; all current branch refs still resolve to those heads. Their recursive trees are complete (`truncated=false`):
  - `diagnostic/ab-material-ui`: head `a53e031f46509bedd2761cd8601f8f772521a211`, tree `dd844938f3f0cb1a99f2b946c7e12fafed27f4a8`, 95 files.
  - `diagnostic/c-material-ui-gapless-artwork`: head `d4cd87910d462bf8a04c4ff7dfbad5bc40f73e09`, tree `6a37ae4007d3584d8d4415c82ca467d0052ceae5`, 96 files.
  - `diagnostic/isolate-material-app-root`: head `1b42bdac212f536cacc19a482fdba0cafff16f91`, tree `6e29501f6d97ddece69b8712f305d55a4de36172`, 86 files.
  - `diagnostic/isolate-material-ui-bridge`: head `8431637f016da45127057094f5f683ef9169f138`, tree `935e477aa7dfa1d08bb906df3b7a993c460f01ee`, 86 files.
  - `diagnostic/runtime-isolation-panel`: head `1c52e49c6304858f8fc443fea5f95637984f5917`, tree `a06cacdbd0e473ed6b2a4c178db36f7f807346bf`, 97 files.
- **Exact branch-delta comparison:** Compared each ref with `feature/central-theme-system`. Results: `diagnostic/ab-material-ui` = 2 ahead / 159 behind; `diagnostic/c-material-ui-gapless-artwork` = 5 ahead / 159 behind; `diagnostic/isolate-material-app-root` = 2 ahead / 282 behind; `diagnostic/isolate-material-ui-bridge` = 3 ahead / 282 behind; `diagnostic/runtime-isolation-panel` = 21 ahead / 159 behind. These are branch-relative metadata/path deltas, not approval or production inclusion.
- **Directly verified exact changed-file path/blob pairs not previously recorded as such in the progress log or pinned in the cumulative inventory:**
  - `diagnostic/ab-material-ui`: `.github/workflows/flutter-ci.yml` — `0014e2c8d0812eb0a3d9c7f95c5f9198e3a29c77`. Its `docs/diagnostics/HOME_ARTWORK_MATERIAL_AB.md` blob `204b48941393fa556d1de99b19949a4f52406c81` was already recorded in Round 088 and is not duplicated.
  - `diagnostic/c-material-ui-gapless-artwork`: `.github/workflows/flutter-ci.yml` — `21a3de35aef83e31f529f214adf992783b5c36ed`; `docs/diagnostics/HOME_ARTWORK_MATERIAL_C_GAPLESS.md` — `33f2702ca77d94947702547195b97406d7aac691`; `lib/features/home/noon_home_page.dart` — `0d9850dfc3664ae536ad3c0ffe34654fd95d45d9`. The shared A/B diagnostic document remains the previously recorded blob.
  - `diagnostic/isolate-material-app-root`: `.github/workflows/flutter-ci.yml` — `d4db2cee0fea78d85ec52f427a91edd2b2336f53`; `lib/app/exam_editor_app.dart` — `00e66d506ce5bf3c2f133e037669c7956625d0de`.
  - `diagnostic/isolate-material-ui-bridge`: `.github/workflows/flutter-ci.yml` — `2f44b0c0aa6da87fd54262885325dc75646a300f`; `lib/app/exam_editor_app.dart` — `a673983a8543946bb4b6e19644eb752552d382ee`; `test/settings_navigation_test.dart` — `4f42989886c714e65a5a835ac757529944d9e0e2`.
  - `diagnostic/runtime-isolation-panel`: `.github/workflows/flutter-ci.yml` — `d0eda597c28cf6164179b110ebd9b0f9a5b10dde`; `docs/diagnostics/HOME_ARTWORK_MATERIAL_C_GAPLESS.md` — `33f2702ca77d94947702547195b97406d7aac691`; `lib/app/exam_editor_app.dart` — `1109c91734fe27f10da06b3c52475f9aa7cbace3`; `lib/features/diagnostics/noon_diagnostics_page.dart` — `7aafe892e588a983e23ec244dfa789006308e9ee`; `lib/features/home/noon_home_page.dart` — `f7194193df7cfa8036e79662db54a423eea6fc3a`; `lib/features/settings/settings_page.dart` — `ab335a11d77a062c50ef527cd47312d5b913919b`. The shared A/B diagnostic document is reused from Round 088.
- **Existing-source/decision disposition:** The compare endpoint's changed-file sets are bounded to the workflow, two diagnostic notes, the Home page, app root, one settings-navigation test, and the runtime diagnostic panel/settings integration described above. These are the same diagnostic/root-isolation families already classified in Round 040; exact source provenance is now filled in for 15 previously unrecorded path/blob pairs. The A/B and C gapless notes describe diagnostic experiments; the runtime panel exposes diagnostic switches. This is not a new teacher-facing requirement, accepted Material UI implementation, route/image root-cause conclusion, or production fix.
- **Evidence boundary:** Exact branch-ref/head verification, complete recursive tree metadata, compare-commit path lists, and direct fetch of each changed file. No diagnostic was re-run; no test, CI workflow, build, APK, emulator or phone operation was performed. No test result or branch acceptance is inferred.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, all diagnostic/source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Continue the Round 087/088 source-category crosswalk with the next branch family whose exact changed-file provenance is not already covered by Rounds 042 and 088–094. First reuse prior branch/PR reviews and exact pins; fetch only uncovered path/blob pairs. Do not repeat diagnostic investigations, rerun tests, modify the cumulative inventory, infer acceptance, close C or begin D.



## Round 095 — Route-snapshotting diagnostic branch exact path/blob crosswalk (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round records exact provenance for the already-classified `diagnostic/disable-route-snapshotting-test` ref. It does not reopen or reassess the settled route/image root-cause findings, close R0/C, or authorize D.
- **Exact branch identity:** The current branch ref still resolves to head `6deb4ca0e51d78d4243f1a601e5f1c869f8c1b09`, matching Round 087. Its recursive tree `4305bbe16e32b911082bf29d3a7354dc6d8c7fe6` is complete (`truncated=false`, 124 entries). Compared with frozen production `feature/purple-template-programmatic`, the branch is 65 ahead / 68 behind. This is branch metadata, not production acceptance.
- **Exact changed-file set and direct blob verification:** The comparison reports ten changed paths; direct file retrieval reproduced every tree blob:
  - `.github/workflows/flutter-ci.yml` — `f9bd1a68effc7fd57730ff5f2585630937bce921` (**new exact pair**).
  - `.github/workflows/home-artwork-diagnostic.yml` — `e22abbf2dd3658c2974cfcb1aef8650b48408fc0` (already recorded in Round 091; reused).
  - `.github/workflows/image-lifecycle-diagnostic.yml` — `d97f12a4834a33189a082b9eaa4d2d7fb5a9b129` (**new exact pair**, distinct from the two Round 091 workflow variants).
  - `docs/plans/TEMP_PURPLE_TEMPLATE_FRAME_DELAY_INVESTIGATION.md` — `ab45d7e5357c712127eee460f19f62ff46b60d06` (**new exact pair**).
  - `lib/app/exam_editor_app.dart` — `e0eae30e1f3a57bc4e15a4570dd8779f914292ff` (**new exact pair**).
  - `lib/diagnostics/image_lifecycle_probe.dart` — `3310794e33b5a6cdfd27b9b6596e21f8864026b1` (already recorded in Round 091; reused).
  - `lib/features/editor/exam_editor_page.dart` — `3f1adcac895a8e2fb88cdc3ee94f945b4df81f8e` (**new exact pair**).
  - `lib/features/exams/exam_home_page.dart` — `96ac3d113b2e975f2dd6fcf071e13aff91fab50d` (already represented by prior exact source/branch records; reused).
  - `lib/features/home/noon_home_page.dart` — `3884417cbe5aad636ad38149db747f1d26c86c5f` (**new exact pair**).
  - `lib/widgets/exam_paper_template.dart` — `945d5d4f4a2b6ae211caca772ab4eeec740a1c42` (**new exact pair**).
- **Inventory/prior-round crosswalk:** Seven exact path/blob pairs above were absent from both the cumulative inventory's exact source pins and prior progress entries. The three reused pairs were not duplicated. No new INV/SRC identifier is created by this provenance-only check.
- **Interpretation boundary:** This remains a diagnostic branch already classified in Round 040. The workflow, probe, route/app/editor/Home/template path set and investigation document are recorded only as source provenance. No probe internals were re-evaluated, no diagnostic conclusion was reopened, and no route or image behavior is newly asserted. The presence of a probe, workflow or authored source does not establish execution, successful CI, production acceptance or a product requirement.
- **Evidence boundary:** Read-only branch-ref/head verification, complete recursive tree metadata, compare-commit changed-path list, direct exact file retrieval and path/blob matching. No test, probe, CI workflow, build, APK, emulator or phone operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Continue the exact path/blob crosswalk only for the next route/image diagnostic ref whose provenance is not already pinned; reuse prior findings without reopening them. If all changed paths are already covered, record no new item and move to the next unreviewed Round 087 source family. Do not rerun diagnostics/tests, modify the cumulative inventory, infer acceptance, close C or begin D.



## Round 096 — Home-artwork A/B diagnostic branch exact path/blob crosswalk (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round records exact provenance for the already-classified `diagnostic/home-artwork-ab` ref only. It does not reopen the settled image/route root-cause findings or authorize D.
- **Exact branch identity:** The current branch ref resolves to head `eb7d07532b75b951568d21b4567388c1a557ccbb`, matching Round 087. Its recursive tree `29113f065b05a73d9a6e7688bd8f45815c66bf8f` is complete (`truncated=false`, 121 entries). Compared with frozen production `feature/purple-template-programmatic`, the branch is 16 ahead / 68 behind. This is branch metadata only.
- **Exact changed-file path/blob verification:** The compare endpoint identifies three changed paths; direct retrieval confirmed:
  - `.github/workflows/home-artwork-diagnostic.yml` — `e22abbf2dd3658c2974cfcb1aef8650b48408fc0` (already recorded in Rounds 091/095; reused).
  - `docs/plans/TEMP_PURPLE_TEMPLATE_FRAME_DELAY_INVESTIGATION.md` — `5de69ddab56bccf4803bf2b5cb4309d8bf23f2db` (**new exact pair**).
  - `lib/features/home/noon_home_page.dart` — `5b6a564997a7e73c01c5ac84114b15078925cecc` (**new exact pair**).
- **Inventory/prior-round crosswalk:** The two new exact path/blob pairs are absent from the cumulative inventory's source pins and from earlier progress entries. The shared workflow pair is reused without duplication. No new INV/SRC identifier is created.
- **Interpretation boundary:** This branch remains the historical Home-artwork A/B diagnostic family classified in Round 040. This round records exact file provenance only; it does not inspect diagnostic internals, re-evaluate any image lifecycle claim, establish production behavior or infer feature acceptance.
- **Evidence boundary:** Read-only branch-ref/head verification, recursive tree metadata, compare-commit path list, direct file retrieval and exact SHA matching. No test, probe, CI workflow, build, APK, emulator or phone operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Continue the exact path/blob crosswalk for the next already-classified route/image diagnostic ref only where its changed-file provenance is not already pinned. Reuse all prior diagnostic findings without reopening them. Do not rerun diagnostics/tests, modify the cumulative inventory, infer acceptance, close C or begin D.



## Round 097 — Three-images-removed diagnostic ref no-delta confirmation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This is a bounded no-delta check of the already-classified `diagnostic/three-images-removed` ref; it does not reopen the image investigation or authorize D.
- **Exact ref/tree:** The current branch ref resolves to head `2f69f8e51244bba3fd1de22a4468bc22e9e705c7`, matching Round 087. Its recursive tree `c5353d0474d6f2a72f9765fbad1bf7299444b200` is complete (`truncated=false`, 117 entries).
- **Comparison:** Against frozen production `feature/purple-template-programmatic`, this ref is 0 ahead / 55 behind. The compare endpoint returned no ahead-only changed-file paths. This establishes no unique branch delta relative to the frozen baseline at this ref; it does not establish anything about the historical content's technical behavior.
- **Inventory/progress disposition:** No new exact path/blob pair or independent product/decision source is justified by this ref. No SRC/INV identifier is added. Reuse Round 040's existing historical diagnostic classification.
- **Evidence boundary:** Read-only branch-ref/head verification, complete recursive tree metadata and compare-commit result. No file internals were reopened; no probe, test, CI, build, APK, emulator or phone operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, diagnostic/source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Continue the exact path/blob crosswalk for the next already-classified route/image diagnostic ref whose changed-file provenance is not already pinned. Preserve the settled investigation boundary and record no new item when a ref has no unique delta. Do not rerun diagnostics/tests, modify the cumulative inventory, infer acceptance, close C or begin D.



## Round 098 — Current image-route diagnostic branch exact path/blob crosswalk (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round records exact provenance for the already-classified `fix/image-route-snapshotting-current` ref only. It does not reopen or reassess the settled route/image root-cause findings.
- **Exact branch identity:** The current ref resolves to head `d1477b645791adefd3e0da57041391b679e5e189`, matching Round 087. Its recursive tree `0952b2e259a5b4dbbb752c5e7ecf17f51faa8bd9` is complete (`truncated=false`, 124 entries). Compared with frozen production `feature/purple-template-programmatic`, it is 27 ahead / 68 behind. This is branch metadata only.
- **Exact changed-file set:** The compare endpoint returned nine changed paths. Five new exact path/blob pairs were directly re-fetched and matched:
  - `.github/workflows/flutter-ci.yml` — `e66febe58c4b5aeb76900a9ca1ec513d7f30953d`.
  - `docs/plans/TEMP_PURPLE_TEMPLATE_FRAME_DELAY_INVESTIGATION.md` — `a868fe28e18614aabbd8e3f62471035d23c6f380`.
  - `lib/app/exam_editor_app.dart` — `ac70dde116a81bd15bc9bffb263468a15268d569`.
  - `lib/diagnostics/image_lifecycle_probe.dart` — `fb3f958fd6129f9441eef9e97d959d0ccc8202aa`.
  - `lib/widgets/exam_paper_template.dart` — `aa2b691cbe476fc562c7630dfa8644911c498a5f`.
- **Reused exact pairs:** `.github/workflows/home-artwork-diagnostic.yml` (`e22abbf2dd3658c2974cfcb1aef8650b48408fc0`), `.github/workflows/image-lifecycle-diagnostic.yml` (`f36dd3217138430ea227119d1223a3d4567c5aac`), `lib/features/exams/exam_home_page.dart` (`96ac3d113b2e975f2dd6fcf071e13aff91fab50d`) and `lib/features/home/noon_home_page.dart` (`3884417cbe5aad636ad38149db747f1d26c86c5f`) are already represented in earlier progress/source records and are not duplicated.
- **Inventory/prior-round crosswalk:** The five new exact pairs are absent from the cumulative inventory's source pins and from earlier progress entries. No new INV/SRC identifier is created by this provenance-only check.
- **Interpretation boundary:** This is an already-classified image/route diagnostic branch. Exact file identity is recorded without reading probe internals or reassessing the investigation. No causal conclusion, product requirement, accepted fix, executed test, CI success or production inclusion is inferred.
- **Evidence boundary:** Read-only branch-ref/head verification, complete recursive tree metadata, compare-commit changed-path list, direct file retrieval and exact SHA matching. No test, probe, CI workflow, build, APK, emulator or phone operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Continue the exact path/blob crosswalk for the next already-classified route/image diagnostic ref only where its changed-file provenance is not already pinned. Preserve settled findings; do not rerun diagnostics/tests, modify the cumulative inventory, infer acceptance, close C or begin D.



## Round 099 — Image-route-from-1965 diagnostic ref provenance check (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This is a path/blob-only reconciliation of the already-classified `fix/image-route-snapshotting-from-1965` ref. It does not reopen the settled route/image investigation.
- **Exact branch identity:** Current ref head `a02fd90b27d4d660757940d09a46526f6ce8782b` matches Round 087. Recursive tree `78770b1f67d9d65631c68a8325fba91f8da7be96` is complete (`truncated=false`, 125 entries). Compared with frozen production, this ref is 3 ahead / 2 behind.
- **Exact changed-file set:** The compare endpoint returned three paths; direct retrieval confirmed:
  - `.github/workflows/flutter-ci.yml` — `365e9809f2cdf7c8d0108926b3497804e2bb5df1` (**one new exact path/blob pair**).
  - `lib/app/exam_editor_app.dart` — `ac70dde116a81bd15bc9bffb263468a15268d569` (already recorded in Round 098; reused).
  - `lib/features/exams/exam_home_page.dart` — `96ac3d113b2e975f2dd6fcf071e13aff91fab50d` (already represented in earlier exact source/branch records; reused).
- **Inventory/prior-round crosswalk:** Only the workflow pair is new to the progress record; it is not pinned in the cumulative inventory. No duplicate source pin or INV/SRC identifier is created.
- **Interpretation/evidence boundary:** Existing diagnostic classification is retained. No diagnostic internals or root-cause claims were re-evaluated; no test, probe, CI, build, APK, emulator or phone operation was performed. No acceptance or production inclusion is inferred.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Continue exact path/blob matching for the next already-classified route/image diagnostic ref only where a changed-file pair is not already pinned. Preserve settled findings; do not rerun diagnostics/tests, modify the cumulative inventory, infer acceptance, close C or begin D.



## Round 100 — Static-image-delay diagnostic branch path/blob provenance (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round records exact provenance for the already-classified `fix/static-image-delay-route-snapshotting` ref only. It does not reopen the settled route/image root-cause findings or reinterpret the historical audit documents.
- **Exact branch identity:** Current ref head `1443be82d3f365641c2dad03bd77c6eb4fbc3842` matches Round 087. Recursive tree `611272ec4dcb40964029af23ac4123842421512c` is complete (`truncated=false`, 123 entries). Compared with frozen production, this ref is 7 ahead / 6 behind.
- **Exact changed-file set:** The compare endpoint returned six paths. Direct retrieval confirmed all six:
  - `.github/workflows/flutter-ci.yml` — `4cffac64e2d100e5bf7d52682c6c682549a141eb` (**new exact pair**).
  - `docs/plans/TEMP_PURPLE_TEMPLATE_FRAME_DELAY_INVESTIGATION.md` — `a4cb856e0d16e31801881e300eb09faf9b33a16a` (**new exact pair**).
  - `docs/project/PROJECT_AUDIT_REGISTER.md` — `fe77090a5e061ffecab358163a8eb867fc792655` (**new exact pair**).
  - `docs/project/PROJECT_HANDOFF_AND_AUDIT_REGISTER.md` — `5846c766b40525105b0784ed3059f5d6b7cc1995` (**new exact pair**).
  - `lib/app/exam_editor_app.dart` — `ac70dde116a81bd15bc9bffb263468a15268d569` (already recorded in Round 098; reused).
  - `lib/features/exams/exam_home_page.dart` — `96ac3d113b2e975f2dd6fcf071e13aff91fab50d` (already represented in prior exact source/branch records; reused).
- **Inventory/prior-round crosswalk:** Four new exact path/blob pairs are absent from the cumulative inventory's source pins and prior progress entries. The two reused pairs are not duplicated. The branch-specific project audit/handoff documents are recorded as provenance only; their substantive content was not re-reviewed in this round and no decision is inferred from their presence.
- **Interpretation/evidence boundary:** Existing diagnostic classification is retained. This round did not inspect probe internals or re-evaluate the route/image investigation. No test, probe, CI, build, APK, emulator or phone operation was performed. No technical finding, feature requirement, acceptance or production inclusion is inferred.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Continue the exact path/blob crosswalk for the next already-classified route/image diagnostic ref only where changed-file provenance is not already pinned. Preserve all settled investigation findings and avoid substantive review of historical audit documents unless a separately authorized source task requires it. Do not rerun diagnostics/tests, modify the cumulative inventory, infer acceptance, close C or begin D.



## Round 101 — Background-return investigation ref exact path/blob provenance (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round records exact provenance for the already-classified `investigation/noon-background-return-scope-correction` ref only. It does not reopen the settled route/image root-cause investigation or make a new causal assessment.
- **Exact branch identity:** Current ref head `7879d13e016fbc99ca2796c28a8c13e74e9a33bf` matches Round 087. Recursive tree `4c2b6275c287a210bd8639817478c3330148a7ff` is complete (`truncated=false`, 134 entries). Compared with frozen production, the ref is 89 ahead / 0 behind. This is a diagnostic/investigation branch relationship, not production acceptance.
- **Exact changed-file set:** The compare endpoint returned 14 paths. Direct retrieval reproduced all 14 exact blobs:
  - `.github/workflows/flutter-ci.yml` — `d2697db1a6ad441fd2caae206dbcc7f71999b0ab`.
  - `docs/ROUTE-SNAPSHOTTING-RETURN-INVESTIGATION.md` — `cd6dab051c2e5212a420989391844be287d835a1`.
  - `docs/investigations/NOON_BACKGROUND_RETURN_SCOPE_CORRECTION.md` — `d1aa4043ec05ba8487d7a6886251a86a9568d5f1`.
  - `docs/investigations/NOON_BACKGROUND_RETURN_UNIFIED_EVIDENCE_AUDIT.md` — `14d676aee78e6d575b1e6a3a534459a61ec86cf2`.
  - `docs/investigations/RUNS_1929_TO_2089_COMPREHENSIVE_AUDIT.md` — `9008d5c76798ae2d475e47bc34d1f3ce7b134f7a`.
  - `docs/plans/ROUTE_SNAPSHOTTING_INVESTIGATION_PROGRESS.md` — `df7c7eff56460773853d228faff5ad0f95f29d9c`.
  - `docs/plans/ROUTE_SNAPSHOTTING_ROOT_CAUSE_INVESTIGATION_PLAN.md` — `e2248f61dfafb667c0c643df58b9928ecf738680`.
  - `lib/app/app_theme.dart` — `2dc9c9c2b23c4404f8f2fa5b7a7260ae46a27c2e`.
  - `lib/app/exam_editor_app.dart` — `76625c0cf937f1e287485e837e50e889d3e3c78c`.
  - `lib/diagnostics/route_snapshotting_diagnostics.dart` — `c4e6660f638092a555ef234f9ade26e06b37ce51`.
  - `lib/features/editor/exam_editor_page.dart` — `fab308fbcd530449608cdecf83829f293b4bf17c`.  - `lib/features/exams/exam_home_page.dart` — `3e2b69989cd570e2ba634c630ca85696678526cf`.
  - `lib/features/home/noon_home_page.dart` — `3490cb83e2b85375c350f39e3f267e3544622e5d`.
  - `lib/widgets/exam_paper_template.dart` — `30c9637d03020e49ed88aa7c6f7c8f7df8db2323`.
- **Inventory/prior-round crosswalk:** All 14 exact path/blob pairs are absent from the cumulative inventory's source pins and earlier progress entries. They are recorded here as branch-scoped provenance only; no new INV/SRC identifier or product requirement is created.
- **Interpretation boundary:** This is the route/background-return investigation ref already classified in Round 040. No investigation document, probe, diagnostic source or historical run record was semantically re-reviewed. The path/blob list does not validate or invalidate any recorded root-cause finding, and the branch's ancestry does not imply production merge or acceptance.
- **Evidence boundary:** Read-only branch-ref/head verification, complete recursive tree metadata, compare-commit changed-path list, direct exact file retrieval and path/blob matching. No diagnostic, test, CI workflow, build, APK, emulator or phone operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, all source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Continue exact path/blob reconciliation for the next already-classified route-snapshotting ref whose changed-file provenance is not already pinned. Preserve settled investigation findings and avoid semantic re-review. Do not rerun diagnostics/tests, modify the cumulative inventory, infer acceptance, close C or begin D.


## Round 102 — Shared route-snapshotting investigation/work ref no-duplicate confirmation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round checks the second branch name for the exact route-snapshotting snapshot already reconciled in Round 101; it does not reopen the investigation.
- **Exact ref identity:** `investigation/route-snapshotting-flutter-3.50.3` resolves to head `991c7d5186b3057dda2e92f5e72c774901c7a56c`, matching Round 087. `work/android-route-snapshotting-fix` independently resolves to the same exact commit SHA. Both therefore share tree `38492655f708f5bd9d2e9689e23abe41205da158`; the recursive tree is complete (`truncated=false`, 130 entries). Compared with frozen production, the shared head is 79 ahead / 0 behind.
- **Changed-path crosswalk:** The compare result exposes 11 changed paths. Their exact blob SHAs are the same path/blob pairs already recorded in Round 101 for the shared route-snapshotting investigation snapshot. No new path/blob pair was found. The two branch names are aliases to one exact commit/tree for this snapshot, not independent source deltas.
- **Inventory/progress disposition:** No new SRC/INV identifier or provenance entry is justified. Reuse Round 101's exact path/blob mapping; do not duplicate it under the second branch name.- **Evidence boundary:** Read-only branch-ref verification, shared commit/tree identity, complete recursive tree metadata and compare-commit path crosswalk. No source content was re-reviewed; no diagnostic, test, CI, build, APK, emulator or phone operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Continue with the next already-classified route/image ref whose exact changed-file provenance is not covered by Rounds 091 and 095–102. Preserve settled investigation findings and record no new item when a branch shares an already-pinned commit/tree. Do not rerun diagnostics/tests, modify the cumulative inventory, infer acceptance, close C or begin D.



## Round 103 — Android route-snapshotting release ref no-scope provenance check (2026-12-25)
- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This is a path/blob-only check of the already-classified `work/android-route-snapshotting-release` ref; it does not reopen the route/image investigation.
- **Exact branch identity:** Current ref head `28bfe1356cc29cbcfea522024bb058887c71fab5` matches Round 087. Recursive tree `ec9087c0924f003ca4e5429a7148160f5d773738` is complete (`truncated=false`, 125 entries). Compared with frozen production, it is 2 ahead / 0 behind.
- **Exact changed-file set:** The compare endpoint returned two paths; direct retrieval confirmed:
  - `.github/workflows/flutter-ci.yml` — `ad3fff75dae7441e628f5b34a06c6c594343a310` (**new exact pair**).
  - `lib/app/app_theme.dart` — `62152160cd55a2b1981e26dddd9373de3db5b5b4` (**new exact pair**).
- **Inventory/prior-round crosswalk:** Both exact path/blob pairs are absent from the cumulative inventory's source pins and prior progress entries. No new INV/SRC identifier or feature scope is created.
- **Interpretation/evidence boundary:** Existing branch classification is retained. This round records only the two changed path/blob identities; it does not inspect their semantics or make any claim about route transitions, theme behavior, CI execution, production adoption or acceptance.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Continue exact path/blob reconciliation for the next already-classified route/image diagnostic ref only where its changed-file provenance is not already pinned. Preserve settled findings and avoid substantive re-review. Do not rerun diagnostics/tests, modify the cumulative inventory, infer acceptance, close C or begin D.



## Round 104 — Static-image-delay root-cause document provenance check (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This is a single-path provenance check for the already-classified `investigation/static-image-delay-root-cause` ref. It does not reopen or reassess the settled root-cause investigation.
- **Exact branch identity:** Current ref head `b8f59954769f206555ad999cd9fef8700f863472` matches Round 087. Recursive tree `0d95374347ae63cd3a8a7f4e68ea08f19b932ac6` is complete (`truncated=false`, 119 entries). Compared with frozen production, the ref is 11 ahead / 108 behind.
- **Exact changed-file set:** The compare endpoint returned one added path. Direct retrieval confirmed `docs/plans/STATIC_IMAGE_DELAY_ROOT_CAUSE_INVESTIGATION.md` at blob `dc4bd05b59bc6ece459a12ae481b257a72bca16f`.
- **Inventory/prior-round crosswalk:** This exact path/blob pair is absent from the cumulative inventory's source pins and earlier progress entries. It is recorded as provenance only; no new INV/SRC identifier or causal finding is created.
- **Interpretation/evidence boundary:** The document content was not opened or re-evaluated. The branch remains in the already-classified investigation family; this check does not validate, supersede or reopen any prior root-cause conclusion. No diagnostic, test, CI, build, APK, emulator or phone operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, diagnostic/source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged.
- **Next permitted action:** Reassess the R0/R1/R2 exit criteria using the newly completed bounded path/blob crosswalk for the remaining UI/Material and route/image diagnostic refs. Identify the next uncovered source/ref class from the existing 54-head/52-tree census and earlier source reviews; do not repeat any settled diagnostics, alter the cumulative inventory, recalculate percentages without a complete denominator, close C or begin D.



## Round 105 — R0/R1/R2 readiness reassessment and Settings-page source lineage (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round performs the explicit readiness reassessment required by Round 104 and records one previously uncovered, bounded Settings-page source family. It does not close any workstream, edit the cumulative inventory, or authorize D.
- **R0 exit-criteria reassessment:**
  - Repository identity/default-branch/latest-tip and Build `source/main` ↔ Legacy `main` identity were verified in Round 056.
  - The complete recursive-tree census for the 103 unique current branch-head commits in the Round 087 snapshot is recorded: 47 previously covered heads, two additional heads, and 54 remaining heads resolved to 52 unique complete trees (`truncated=false`). Round 087's scope is a dated ref snapshot, not a claim that every historical commit was enumerated.
  - The 101 Build / 35 Legacy branch-name census is recorded. Rounds 088–105 add bounded path/blob and branch-family dispositions, but they do not constitute semantic review of every unique branch/commit delta or every file.
  - The 43-PR metadata census and 20 actual issue body/event crosswalk are recorded in Rounds 081–086. The prior records explicitly leave some PR diffs, reviews, comments/events and attachments without complete semantic reconciliation.
  - **Disposition:** R0 remains NOT READY FOR CLOSURE. The remaining blockers are the complete decision-bearing branch/commit source map, final path-to-source-category reconciliation, and complete issue/PR history/attachment crosswalk. No closure is inferred from the completed tree census alone.
- **R1 exit-criteria reassessment:** R1 remains NOT READY FOR CLOSURE at the carried-forward 99%. The legacy document/requirements extraction and issue/PR evidence are substantially recorded, but the final source-omission, cross-repository provenance, duplicate/conflict and supersession adjudication has not been issued as complete. This round adds no Legacy-source extraction and does not recalculate R1.
- **R2 exit-criteria reassessment:** R2 remains NOT READY FOR CLOSURE at the carried-forward 99%. The exact source/test/asset/branch crosswalk has advanced through Rounds 089–104, but not every relevant legacy implementation, test, asset and branch/commit source has a completed semantic and provenance disposition. Source presence and blob identity do not establish execution or acceptance.
- **New bounded source family — Settings page and backup-control variants:**
  - `feature/settings-structure-batch-1` remains at head `84e23b999d305c1a26e21c7470518fa0f0b154fd`, tree `3eb78cce6c57a214a9ec7492e08bb9f81c93c440` (complete; 98 entries). It is 278 commits behind the frozen production baseline with no ahead-only delta; it is an ancestor of `feature/settings-oneui8-batch-2`, which is 218 ahead / 0 behind it.
  - `lib/features/settings/settings_page.dart` has a distinct older blob `6911941162e5efb4fcf379c01f9acd81d864f70e` on `feature/settings-structure-batch-1`.
  - The same Settings-page path resolves to blob `f0cc7fff7754b268c23a77169961f169f1ff98a4` on `feature/settings-oneui8-batch-2`, `feature/central-theme-system`, and frozen production `feature/purple-template-programmatic`. Thus the exact Settings-page file is shared across those three refs and the frozen production baseline at this snapshot.
  - `lib/app/app_theme.dart` resolves to `cec19345213ff42148d4dedaee0baf657a37e263` on `feature/settings-structure-batch-1` (already pinned in the cumulative inventory), and to `6d95a11c3f1e114e4af587ca9cc1b725d4521566` on `feature/settings-oneui8-batch-2`, `feature/central-theme-system`, and frozen production. The latter exact path/blob pair is not pinned in the cumulative inventory.
  - Backup-control refs `fix/disable-backup-in-initial-release` (head `aa4355b1f224d035e7b4475fcfe62838b92cfba3`) and `merge/freeze-backup-controls-initial-release` (head `f2c891b8410302cb8ede3d5ca88348f858c6a72d`) share the same complete tree `d859897d95b92c207d5418e3cd28fbb9a1dd3d2c` (89 entries) and the same `settings_page.dart` blob `8714b52f73bc555dda749181bf3a18a229b6d73a`.
  - Direct commit diffs for both backup-control refs show the same one-file change: remove the BackupService import and export/import handlers, relabel the backup section as available in the full version, and disable the two backup action tiles. This records the exact historical source change only. It does not assert runtime behavior, approval, or adoption in the frozen production baseline; the frozen baseline's Settings-page blob is different.
  - The branch/PR dispositions remain those already recorded: PR #29 was closed unmerged; PR #30 was merged only into the alternate `fix/question-reflow-grade-grid-drag-drop` branch, not into frozen production. No PR state is newly inferred.
- **Inventory/progress crosswalk:** The exact Settings-page blobs `691194...`, `f0cc...` and `8714...`, and the current `app_theme.dart` blob `6d95...`, are absent from the cumulative inventory's exact source pins and prior progress path/blob records. The older `app_theme.dart` blob `cec193...` is already pinned and is not duplicated. No new INV/SRC identifier is created in this provenance-only round.
- **Evidence boundary:** Read-only exact branch-ref, commit/tree, compare, file and commit-diff retrieval; all three recursive-tree checks relevant to this round are complete. No tests, CI, build, APK, emulator, phone, PDF or print operation was performed. No product requirement, implementation acceptance or production adoption is inferred.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, all application/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Begin a bounded exact path/blob crosswalk for `prototype/initial-version-ui-fixes`. Earlier Round 039 only classified it as a broad historical UI prototype (including a cancelled historical run); the Round 087 census provides its exact head/tree, but no prior round in this progress log records its changed-path/source-category crosswalk. Reuse all existing historical conclusions, inspect only the exact branch delta and uncovered path/blob provenance, and do not rerun its cancelled workflow, tests or build. Do not modify the cumulative inventory, infer acceptance, close C or begin D.



## Round 106 — Historical UI prototype branch path/blob crosswalk (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round continues the exact source/ref crosswalk authorized by Round 105 for `prototype/initial-version-ui-fixes`. It records one branch snapshot's changed paths and exact provenance; it does not reopen the cancelled historical run or claim semantic review of all 243 ahead commits.
- **Exact branch/tree identity:** Current branch head `abda79c8818434d7e3f5a721c9c276866ea627a0` matches Round 087. Recursive tree `31b9c6238fafdd5c2a7badf7e5aa5e587cd20e53` is complete (`truncated=false`, 88 entries: 67 files and 21 directories). Against frozen production `feature/purple-template-programmatic` at `217a9cb4169d6d64522e8ecfdbcd16417408a039`, the branch is 243 ahead / 2,034 behind and diverged. Round 039 already records the historical Run #1389 / `47386600088` as CANCELLED and no PR; neither was rerun or reopened.
- **Changed-path comparison:** The exact compare endpoint returns 34 paths: 33 present in the prototype tree and one deleted path (`assets/images/school_logo.jpg`, with no current tree blob). The 33 current path/blob pairs were reconciled against the cumulative inventory and earlier progress:
  - 22 of the exact blob SHAs already occur in the cumulative inventory.
  - 20 exact blob SHAs already occur in the progress log.
  - 13 are present in both records; therefore 29 of the 33 path/blob observations are already represented by at least one of those records and are reused without duplicate source IDs.
  - **Four exact path/blob pairs are absent from both the cumulative inventory and prior progress records:**
    - `.github/workflows/artifact-audit.yml` — `216a8eb5208c5fbafe7f2dedee3800a3d1636076`.
    - `docs/BRANCHING_AND_MAIN_FREEZE_RULE.md` — `b4fd7b74361840c7017898526f30f9c48162e248`.
    - `docs/project/PROJECT_AUDIT_REGISTER.md` — `04de0699641b16b6fd096198df315d244061a5ba`.
    - `docs/project/PROJECT_HANDOFF_AND_AUDIT_REGISTER.md` — `186a58b91dadaac7770d8ed05189e0c02ac81e8d`.
- **Direct verification and limitations:** Direct `fetch_file` retrieval reproduced 32 UTF-8 text-file SHAs exactly. The binary `assets/images/school_logoV2.jpg` was confirmed by its exact recursive-tree blob SHA `c480cfc2d7b9d0b46a774271a7b0c8701d694057`, which is already pinned in the inventory; the UTF-8 file reader does not decode that binary asset. The deleted `school_logo.jpg` has no blob in this branch tree. No file content was inferred for either image from its filename.
- **Interpretation boundary:** The four new pairs are provenance-only. The artifact-audit workflow is administrative tooling; its presence does not establish a run or artifact deletion. The branch-freeze rule and two project audit-register blobs are historical branch-local document versions; they do not supersede the current controlling references merely by appearing in this prototype. The 29 reused pairs retain their existing source/decision dispositions. The branch's 34-path compare is a merge-base snapshot comparison, not a semantic audit of every historical commit and not evidence of production acceptance.
- **Evidence boundary:** Read-only current branch-ref verification, complete recursive tree metadata, exact compare path list, direct retrieval of 32 UTF-8 files, exact SHA crosswalk against the cumulative inventory and progress log, and reuse of the previously pinned binary asset SHA. No test, workflow, CI, build, APK, emulator, phone, PDF or print operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** R0/R1/R2 remain NOT READY FOR CLOSURE; C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Continue the bounded exact path/blob crosswalk with `recovery/base-1594-selective-1622-fixes` (Round 087 head `ad3da4f194f452e6225ae4ce4182e33ca2d2a608`, tree `1b211004e0d8605e3113e72ba5b5f0997effe734`). Round 040 classified it only as a historical recovery/source ref; no later progress round records its exact changed-path/source-category crosswalk. Reuse all settled conclusions and record only uncovered exact provenance. Do not rerun the cancelled prototype workflow, modify the cumulative inventory, infer acceptance, close C or begin D.



## Round 107 — Recovery baseline UI branch exact path/blob crosswalk (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round follows Round 106's next permitted action and records the exact source delta for `recovery/base-1594-selective-1622-fixes`. It is provenance-only and does not reopen earlier Run/phone results or claim that this branch is current production.
- **Exact branch/tree identity:** Current branch head `ad3da4f194f452e6225ae4ce4182e33ca2d2a608` matches Round 087. Recursive tree `1b211004e0d8605e3113e72ba5b5f0997effe734` is complete (`truncated=false`, 98 entries: 75 files and 23 directories). Against frozen production `feature/purple-template-programmatic` at `217a9cb4169d6d64522e8ecfdbcd16417408a039`, this ref is 3 ahead / 292 behind and diverged.
- **Exact changed-file set:** The compare endpoint returns five paths; direct retrieval reproduced all five tree blob SHAs:
  - `lib/app/exam_editor_app.dart` — `53f693be3b2ea6200d8e6f46648e4ca88f16b954`.
  - `lib/features/home/noon_home_page.dart` — `bea71fc3900ba8e3fb5e5bdd228023e08cdb51e7`.
  - `lib/features/settings/settings_page.dart` — `816dbb04b55e2c5ebc7bf971651a7886d533c28d`.
  - `test/noon_home_page_test.dart` — `fe2a416ef974cbcb9aafbd1dcddfe50c4120036d`.
  - `test/settings_navigation_test.dart` — `6ec398e9208f1c916e137ab1be60204486565782`.
- **Frozen-production comparison:** The corresponding exact blobs at the frozen production ref are, respectively, `ac70dde116a81bd15bc9bffb263468a15268d569`, `9f4f2a2b5d5b29c0deb385cd119cf67e3cdd648d`, `f0cc7fff7754b268c23a77169961f169f1ff98a4`, `81e3ed035630ca6dacd482f6b6a9104ae5b5b772`, and `430a80569023354eab24c6ed867f4dca67958d70`. All five prototype/recovery branch blobs differ from their frozen-production counterparts.
- **Inventory/progress crosswalk:** None of the five exact branch blobs appears in the cumulative inventory or earlier progress records. The corresponding paths are known source categories, but the exact branch-specific blob provenance was not previously pinned. No new INV/SRC identifier is created.
- **Interpretation boundary:** Exact blob differences establish distinct source revisions only. They do not prove that a particular behavior is absent from production, that the branch's behavior is correct, or that any of its UI changes were accepted. No semantic implementation review, test-result inference or production-acceptance claim is made in this round.
- **Evidence boundary:** Read-only branch-ref/head verification, complete recursive tree metadata, compare-commit path list, direct retrieval of all five changed files, and direct retrieval of the corresponding five frozen-production files. No tests, CI, build, APK, emulator, phone, PDF or print operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** R0/R1/R2 remain NOT READY FOR CLOSURE; C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Continue the bounded exact path/blob crosswalk with `restore/exam-language-dialog-from-run-1306` (Round 087 head `27f1f1d7ce37c3df0514c2401111b75723a67ed4`, tree `b47071c39803ec30dce25cb76ece8124560864d5`). Round 039 classifies it as a one-file Home language-dialog ref, and Round 084 records PR #27 as closed/unmerged; no prior progress round records its exact changed-file blob. Reuse those settled PR/branch facts and inspect only the exact current delta. Do not rerun historical workflows/tests, modify the cumulative inventory, infer acceptance, close C or begin D.



## Round 108 — Historical exam-language dialog restore ref path/blob verification (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round completes the exact one-file source crosswalk identified in Round 106's next permitted action. It reuses the prior PR disposition and does not reopen that PR or its historical CI state.
- **Exact branch/tree identity:** Current branch head `27f1f1d7ce37c3df0514c2401111b75723a67ed4` matches Round 087. Recursive tree `b47071c39803ec30dce25cb76ece8124560864d5` is complete (`truncated=false`, 85 entries: 64 files and 21 directories). Compared with frozen production `feature/purple-template-programmatic`, the branch is 1 ahead / 613 behind and diverged.
- **Exact changed-file set:** The compare endpoint returns one modified path: `lib/features/exams/exam_home_page.dart`. Direct retrieval confirms branch blob `e38c4c7513a5b407e5d6e0d5c91e82522d5797db`. The corresponding frozen-production blob is `96ac3d113b2e975f2dd6fcf071e13aff91fab50d`; the exact source revisions differ.
- **Commit-diff scope:** The exact branch commit `27f1f1d7ce37c3df0514c2401111b75723a67ed4` changes only this Home-page file. Its diff replaces the simple Arabic/English `AlertDialog` with a custom styled language-selection dialog and adds the private `_ExamLanguageChoice` widget. This is a source-diff description, not a runtime, usability or owner-acceptance finding.
- **Inventory/progress crosswalk:** The exact branch blob `e38c4c7513a5b407e5d6e0d5c91e82522d5797db` is absent from the cumulative inventory and prior progress records. The path is already known; no new INV/SRC identifier is created.
- **Prior PR disposition reused:** Round 039 records this as a one-file Home language-dialog change with PR #27 CLOSED / UNMERGED and no CI. Round 084 preserves the exact PR metadata. This round does not re-fetch or reinterpret the PR and does not claim the branch was merged or accepted.
- **Evidence boundary:** Read-only branch-ref/head verification, complete recursive tree metadata, compare-commit path list, direct retrieval of the branch and frozen-production files, and exact commit-diff retrieval. No test, CI, build, APK, emulator, phone, PDF or print operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** R0/R1/R2 remain NOT READY FOR CLOSURE; C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Continue the bounded exact path/blob crosswalk with `experiment/replay-batch-1` (Round 087 head `ffbe328ea75ae6e694e98bc85ce86e1821e69bab`, tree `c1fac95982785bef4fb8c7f6add0909eff7600df`). Round 039 classified it as a small historical Home/Settings/theme branch (2 ahead / 193 behind, no PR/CI); no prior progress round records its exact changed-path/blob set. Reuse that historical classification and inspect only the exact current delta and uncovered source provenance. Do not rerun CI/tests, modify the cumulative inventory, infer acceptance, close C or begin D.



## Round 109 — Replay-batch-1 UI/theme experiment exact path/blob crosswalk (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round performs the exact path/blob crosswalk for the already-classified `experiment/replay-batch-1` ref. It does not rerun or reinterpret its historical CI status.
- **Exact branch/tree identity:** Current branch head `ffbe328ea75ae6e694e98bc85ce86e1821e69bab` matches Round 087. Recursive tree `c1fac95982785bef4fb8c7f6add0909eff7600df` is complete (`truncated=false`, 112 entries: 86 files and 26 directories). Against frozen production, the branch is 2 ahead / 193 behind and diverged. Round 039 already classified it as a small historical Home/Settings/theme branch with no PR/CI; that disposition is reused.
- **Compare-semantics correction:** The raw GitHub compare endpoint uses the common merge base `1a334661b0e890ae9a5cc08f27c38d56a6eeeb4c` for its three-dot file list. It returned seven path entries. A direct exact-tree/blob comparison against the frozen production tree shows that one listed path, `lib/features/settings/settings_page.dart`, has the identical blob on both refs (`f0cc7fff7754b268c23a77169961f169f1ff98a4`). It is not a content change relative to frozen production; its appearance in the compare file list is due to the merge-base comparison. The remaining six paths have distinct blobs from frozen production.
- **Six branch-specific path/blob pairs, directly fetched and absent from both the cumulative inventory's exact blobs and prior progress blobs:**
  - `.github/workflows/flutter-ci.yml` — branch `99885a15f4005db4cc0102c144ac3bcefb6392c4`; frozen production `fbbcef3b296ef3ce4fb205ba42b0819d5c3e0386`.
  - `lib/app/app_theme.dart` — branch `ffe191be9f8c30b0f1edf729f419417c6a36df22`; frozen production `6d95a11c3f1e114e4af587ca9cc1b725d4521566`.
  - `lib/app/exam_editor_app.dart` — branch `857a198c501681e5542e7c24e63c76b8117d4c88`; frozen production `ac70dde116a81bd15bc9bffb263468a15268d569`.
  - `lib/features/home/noon_home_page.dart` — branch `b25fd5ba64ea48bdcaff18ea92aee0a12df7827e`; frozen production `9f4f2a2b5d5b29c0deb385cd119cf67e3cdd648d`.
  - `lib/main.dart` — branch `c22941e3685992cd45f5c449c0888b837086da46`; frozen production `8abf6762f5a2da4f517ce3f5cf7f2f575a214b6b`.
  - `test/settings_navigation_test.dart` — branch `bdcac2da8cace4902db8480c51090c683597c8b3`; frozen production `430a80569023354eab24c6ed867f4dca67958d70`.
- **Reused exact pair:** `lib/features/settings/settings_page.dart` — `f0cc7fff7754b268c23a77169961f169f1ff98a4` is already recorded in Round 105 and is identical to frozen production. It is not counted as a new branch-specific content delta.
- **Interpretation boundary:** The six distinct blobs identify a historical UI/theme/Material migration source set and its workflow/test companions. The branch is not merged into the frozen production baseline; no implementation acceptance, runtime behavior, test success or migration completion is inferred. No new product requirement or INV/SRC identifier is created.
- **Evidence boundary:** Read-only exact branch-ref/head and complete tree verification, raw compare/merge-base metadata, direct retrieval of all seven branch files and all seven frozen-production counterparts, and exact blob comparison. No test, CI, build, APK, emulator, phone, PDF or print operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** R0/R1/R2 remain NOT READY FOR CLOSURE; C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Reassess the remaining branch/ref queue against prior path/blob and semantic coverage. The next candidate is `release/initial-exam-ready-2026-12-03` (Round 087 head `279833ddfce552f52f24bb86e68bc3860656995d`, tree `12e156a59e3ab41dbcf86b46eb7568a07de62ca9`), whose PR/branch metadata is already covered in Rounds 022 and 083–084 but whose exact tree/path provenance has not been separately crosswalked. First verify whether its tree is shared with the already-reviewed `fix/ci-trigger-release-prs` snapshot and record no new item if it adds no unique source content. Do not rerun CI/tests, modify the cumulative inventory, infer acceptance, close C or begin D.



## Round 110 — Initial-release branch shared-tree and CI-only provenance check (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round resolves the exact tree/path question carried forward in Round 109 for `release/initial-exam-ready-2026-12-03`. It reuses prior PR/branch dispositions and does not re-review the release feature history.
- **Exact branch/tree identity:** Current release branch head `279833ddfce552f52f24bb86e68bc3860656995d` matches Round 087. `fix/ci-trigger-release-prs` remains at head `3f2632fbc879126470df7040da26dd3ffaabbcfb`. Both refs resolve to the same exact tree `12e156a59e3ab41dbcf86b46eb7568a07de62ca9`; the recursive tree is complete (`truncated=false`, 85 entries: 64 files and 21 directories). Thus the two branch names do not represent separate source-tree contents at this snapshot.
- **Frozen-production comparison:** The release ref compares as 1 ahead / 721 behind the frozen production baseline. The compare endpoint returns one path, `.github/workflows/flutter-ci.yml`. Direct retrieval confirms the shared release/CI-branch blob is `2e393b4a3410a4e8f8ff0e70f491a471b9575826`; the frozen-production counterpart is `fbbcef3b296ef3ce4fb205ba42b0819d5c3e0386`. The exact release workflow blob is not present in the cumulative inventory or prior progress records.
- **Source-category disposition:** The shared release/CI branch tree adds no unique application-source, test, asset or architecture-document path beyond the already reviewed snapshot. Its only compare-listed content delta against frozen production is the Flutter CI workflow. The workflow change is administrative/CI configuration, not a teacher-facing product requirement or application implementation.
- **Prior PR disposition reused:** Rounds 083–084 record Build PR #25 as CLOSED / MERGED into `release/initial-exam-ready-2026-12-03`, with its body limiting the change to release-branch Flutter CI triggers and explicitly not merging PR #24. The merge target is not the frozen production branch. No PR action or CI run is repeated here.
- **Evidence boundary:** Read-only current branch-ref verification, shared complete recursive tree identity, compare-commit path list, and direct retrieval of the release, CI-branch and frozen-production workflow files. No workflow, test, CI, build, APK, emulator, phone, PDF or print operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** R0/R1/R2 remain NOT READY FOR CLOSURE; C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Continue the bounded exact path/blob crosswalk with `fix/zoom-fit-bounds-centering` (Round 087 head `4a0ed026dd392e381c90da1dbce87109c07b2af6`, tree `6d6ce30021d3fe75264554dbc93fb1fa1488f773`). Rounds 027/029 already record its PR #28, alternate-branch merge and historical CI disposition, but no prior progress round records its exact changed-path/blob crosswalk. Reuse those settled findings and inspect only uncovered source provenance. Do not rerun historical CI/tests, modify the cumulative inventory, infer acceptance, close C or begin D.



## Round 111 — Zoom-fit-bounds branch exact path/blob provenance (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round completes the exact path/blob crosswalk for `fix/zoom-fit-bounds-centering` identified in Round 110. It reuses the earlier PR/CI disposition and does not promote the alternate-branch merge to production acceptance.
- **Exact branch/tree identity:** Current branch head `4a0ed026dd392e381c90da1dbce87109c07b2af6` matches Round 087. Recursive tree `6d6ce30021d3fe75264554dbc93fb1fa1488f773` is complete (`truncated=false`, 89 entries: 67 files and 22 directories). Compared with frozen production, the branch is 11 ahead / 409 behind and diverged.
- **Exact changed-file set:** The compare endpoint returns two paths; direct retrieval confirmed both branch blobs and both frozen-production counterparts:
  - `.github/workflows/flutter-ci.yml` — branch blob `073b1f78f18d58c25757a05b2a088840df17ce95`; frozen-production blob `fbbcef3b296ef3ce4fb205ba42b0819d5c3e0386`.
  - `lib/features/editor/exam_editor_page.dart` — branch blob `ca062ad899bdd55ec51ef058aaebe526dbd606d1`; frozen-production blob `11f1024b34ece9275b46ce5e03ee33458b8b3712`.
- **Inventory/progress crosswalk:** Both exact branch path/blob pairs are absent from the cumulative inventory and prior progress records. The paths are known; the branch-specific blob provenance was not. No new INV/SRC identifier is created.
- **Prior PR/CI disposition reused:** Rounds 027/029 record PR #28 as merged only into the alternate `fix/question-reflow-grade-grid-drag-drop` branch, not into frozen production, and retain its historical CI runs. Round 084 independently records the PR metadata. No CI run or test was repeated here.
- **Interpretation boundary:** The two exact blob differences establish a branch-specific editor/workflow source revision only. They do not establish correct zoom behavior, current production inclusion, owner acceptance or physical-device acceptance. No semantic implementation conclusion is added.
- **Evidence boundary:** Read-only current branch-ref/head verification, complete recursive tree metadata, compare-commit path list, direct retrieval of both branch files and both frozen-production counterparts, and exact SHA matching. No test, CI, build, APK, emulator, phone, PDF or print operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** R0/R1/R2 remain NOT READY FOR CLOSURE; C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Continue the bounded exact path/blob crosswalk with `fix/arabic-grade-total-words` (Round 087 head `3b46e2a686d40728d5d9c5e48e5a63dca900ea68`, tree `e5dbf4e007ff2b91af3c5ed356243c03bb4bbc3b`). Rounds 022 and 083–084 already record its PR/run metadata, but no prior progress round records its exact changed-path/blob set. Reuse those settled facts and inspect only uncovered source provenance. Do not rerun historical CI/tests, modify the cumulative inventory, infer acceptance, close C or begin D.



## Round 112 — Arabic grade branch / PR #24 / frozen-production ancestry reconciliation (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round follows Round 111's exact path/blob crosswalk and resolves a newly exposed branch/PR/production-history distinction. It does not infer that PR #24 was merged or accepted.
- **Exact branch/tree identity:** `fix/arabic-grade-total-words` remains at head `3b46e2a686d40728d5d9c5e48e5a63dca900ea68`, tree `e5dbf4e007ff2b91af3c5ed356243c03bb4bbc3b`; the recursive tree is complete (`truncated=false`, 85 entries: 64 files and 21 directories).
- **Frozen-production ancestry fact:** Raw GitHub comparison of frozen production `217a9cb4169d6d64522e8ecfdbcd16417408a039` against the grade branch head returns `status=behind`, `ahead_by=0`, `behind_by=693`, and `merge_base_commit.sha=3b46e2a686d40728d5d9c5e48e5a63dca900ea68`. Therefore the exact grade-branch head is an ancestor of the frozen-production commit. This is a commit-ancestry fact; it does not establish that PR #24 was merged or that every branch-era file behavior remains in current production.
- **Current PR #24 metadata:** Direct raw PR retrieval confirms PR #24 is OPEN, non-draft, `merged=false`, and `merged_at=null`. Its base is `release/initial-exam-ready-2026-12-03` at `e375ede3d9e62f1d8025e15b56d96e40f3d93c1c`; its head is `fix/arabic-grade-total-words` at `3b46e2a686d40728d5d9c5e48e5a63dca900ea68`. The API also supplies `merge_commit_sha=69f97bd55a92d0034dead384af09ac5152b290f1`, but because `merged=false` and `merged_at=null`, that field is not evidence of a completed PR merge.
- **Branch-to-release comparison:** Comparing the release branch as base with the grade branch as head gives 28 ahead / 1 behind and merge base `e375ede3d9e62f1d8025e15b56d96e40f3d93c1c`. The six paths in that branch-relative comparison were directly fetched from both the grade branch and frozen production:
  - `docs/GRADES-ISSUE-1-PROGRESS.md`: grade branch `cbb29f319f1f6ff6b7dfb4a8b2094a94a09ff674`; frozen production has the same blob.
  - `lib/features/editor/exam_editor_page.dart`: grade branch `0069d26794046c6a4d3d69885a426777f1771227`; frozen production `11f1024b34ece9275b46ce5e03ee33458b8b3712`.
  - `lib/widgets/exam_grade_grid.dart`: grade branch `d707678fe786e1a78a60cf4a5cf0c89b2037771e`; frozen production `181b19f7653a36e173af2e459ecd80d3e9a0da96`.
  - `lib/widgets/exam_paper_template.dart`: grade branch `c5cfcddf60ce57f29d2a72251d1fffa9ac541af8`; frozen production `eb5af2c2c85ef9e1044b8dbc1ce9ab31c5639df9`.  - `test/exam_grade_grid_test.dart`: grade branch `d60d52de268d10685bfc0e1152b7ba35a8b3107e`; frozen production `10a2a028231de861572ab2ae584b9b634deb6f99`.
  - `test/question_side_panels_test.dart`: grade branch `b316903e0ede2722ba383aaae98ea15e00007b74`; frozen production `eb249757610e7a7072c9a758f1bfac77f184f869`.
- **Blob disposition:** One of the six branch files (the progress document) is byte-identical to frozen production; the five source/test files have different exact blobs in frozen production. All six grade-branch blob SHAs are absent from the cumulative inventory and earlier progress records. The exact paths are already known for the five source/test files; the grade-progress document path is new to this crosswalk. No new INV/SRC identifier is created.
- **Reconciliation boundary:** The verified facts are compatible: PR #24 itself remains unmerged, while its head commit is nevertheless in frozen production's ancestry. The ancestry may reflect the frozen branch being based on that head or another route outside PR #24; this round does not identify which. The five later frozen-production blob revisions establish that those files changed after the grade-branch snapshot; they do not, by themselves, establish whether a specific Arabic grade-label behavior was retained, modified or removed.
- **Evidence boundary:** Read-only exact branch/tree verification, raw compare merge-base and ancestry metadata, raw PR #24 state/base/head metadata, branch-to-release compare, and direct retrieval of six branch files plus six frozen-production counterparts. No PR action, test, CI, build, APK, emulator, phone, PDF or print operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branches, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** R0/R1/R2 remain NOT READY FOR CLOSURE; C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Trace the exact commit ancestry path by which grade-branch head `3b46e2a686d40728d5d9c5e48e5a63dca900ea68` became an ancestor of frozen production, while preserving PR #24's verified OPEN / UNMERGED state. Reconcile the five changed source/test file lineages only enough to distinguish retained, superseded or changed behavior; do not infer that PR #24 merged, edit the cumulative inventory, close C or begin D.


## Round 113 — Direct ancestry path from grade-branch head into frozen production (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round resolves the ancestry question left open in Round 112. It does not change or reinterpret PR #24's state.
- **Ancestry verification:** Raw comparison of `fix/arabic-grade-total-words` head `3b46e2a686d40728d5d9c5e48e5a63dca900ea68` to frozen production `217a9cb4169d6d64522e8ecfdbcd16417408a039` reports the grade head itself as the merge base and 693 commits on the frozen-production side. Paginated compare results return 693 commits in chronological sequence. The first commit after the grade head is `caa771d428a92b5a2062cf2815f1af533d2e64bd`.
- **Direct-child proof:** Direct commit retrieval confirms `caa771d428a92b5a2062cf2815f1af533d2e64bd` has exactly one parent, `3b46e2a686d40728d5d9c5e48e5a63dca900ea68`. Its message is `Fix editor controls and home action layout`, dated `2026-12-03T22:11:58Z`; it modifies only `lib/features/editor/exam_management_pages.dart` (6 additions, 1 deletion; blob `4e98618f87c9d79f2aca73473ff5482c633e0453`).
- **PR distinction preserved:** Raw PR #24 metadata remains OPEN, `merged=false`, `merged_at=null`, base `release/initial-exam-ready-2026-12-03` at `e375ede3d9e62f1d8025e15b56d96e40f3d93c1c`, and head `fix/arabic-grade-total-words` at `3b46e2a686d40728d5d9c5e48e5a63dca900ea68`. Therefore the verified history is: frozen production continues directly from the grade-branch head, but PR #24 itself was not merged. The ancestry route is the production branch's direct continuation from that commit, not evidence of PR completion or owner approval.
- **Reconciliation outcome:** The apparent contradiction is resolved at the commit-graph level. Do not label PR #24 MERGED, do not treat its `merge_commit_sha` field as a merge, and do not infer that the exact grade-branch source blobs are still present in the current production tree. Round 112's five changed source/test blobs remain later, distinct production revisions requiring path-specific lineage review.
- **Evidence boundary:** Read-only raw compare pagination, exact merge-base verification, direct retrieval of the first descendant commit and its parent list, and reuse of the raw PR #24 metadata from Round 112. No PR action, test, CI, build, APK, emulator, phone, PDF or print operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** R0/R1/R2 remain NOT READY FOR CLOSURE; C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Trace the exact post-`3b46e2a` commit history for the five grade-branch source/test paths whose frozen-production blobs differ: `lib/features/editor/exam_editor_page.dart`, `lib/widgets/exam_grade_grid.dart`, `lib/widgets/exam_paper_template.dart`, `test/exam_grade_grid_test.dart`, and `test/question_side_panels_test.dart`. Identify only the commits that alter those paths between the branch head and frozen production, then classify the source revision lineage without re-running tests or inferring retained/removed behavior from hashes alone. Do not modify the cumulative inventory, close C or begin D.



## Round 114 — Grade-branch source lineage: retained labels, six-slot replacement and safe legacy mapping (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round completes the bounded path-history review authorized in Round 113 for the five grade-branch source/test files. It distinguishes retained, superseded and added behavior from exact source diffs; no test execution or acceptance inference is made.
- **Path-history scope:** For each of the five paths, the GitHub commit-history endpoint was queried on frozen production `217a9cb4169d6d64522e8ecfdbcd16417408a039`, filtered from the first direct-child commit timestamp `2026-12-03T22:11:58Z`, with `per_page=100`. Returned counts were: `exam_editor_page.dart` 77; `exam_grade_grid.dart` 7; `exam_paper_template.dart` 39; `test/exam_grade_grid_test.dart` 6; `test/question_side_panels_test.dart` 3. The five path lists contain 128 distinct commit SHAs after overlap removal. This is a path-history metadata census; it is not semantic review of all 128 commits.
- **Selected exact commit diffs reviewed:** The following commits directly establish the grade-specific transitions:  - `05d9cb06d7262a874c6cec1702a22798edee9e58` — use six physical question slots in the grade grid.
  - `ac9b7085556546c23a9f1273c563eed73bbd572f` — cap grade capacity at six questions per page / 18 across three pages.
  - `bf2476407748ffcda8e2749c894f37e757d1c419` and `4b7190fb8eebb618302ef21de5be405d8e040d5f` — replace seven-slot expectations with six-slot capacity tests.
  - `e371d64e96fc3960eb11277f0e02e5df168ff84b` and `643fbb3f24dfd35453a91515be3fb44d9759ec70` — derive page-local grade-grid question indexes from logical question identity / first page occurrence.
  - `e5f313ee1256d97df92446e01015a5dcca7127a3` — retain the legacy grade fallback only when there are no logical question elements.
  - `a20ee7ceb3607dec771e596a0f135802c56ede9c` — permit legacy question-grade resolution only for a complete positional list when identity-bound labels are all empty.
  - `0335767486748b92fd09f84279731bbfc2676709` — preserve segmented questions and hydrate legacy grades into question identity only under that exact unambiguous condition.
  - `33f98b2f68045223d1267c0b5e6ad7ce6ebf3020` — render legacy question grades with exact positional compatibility.
  - `4e4904842d946f01b04685dab0a63a9d6ceb7365`, `86cb241c9c9427dd7da62eeb3fcb7cb135baa81e`, and `0854ade425eeb7254567740bfdad72de1c6193b4` — test safe legacy resolution, visible-order rendering and repair the regression-test delimiters.
  - `220bc7a6d04368afa9d5001b65bdb086e3879723` — simplify first-occurrence question-index collection.
- **Behavior classification grounded in source and test content:**
  - **Retained in frozen production:** Arabic word-based grade labels for singular and dual values (for example, `درجة واحدة` and `درجتان`) remain in the production `ExamGradeGridLayout` formatting/parsing code. Current production tests still assert these Arabic labels; the side-panel test's corresponding wording assertions also remain. The original branch's wording behavior was therefore not removed by the later grid work.
  - **Superseded:** The original branch's seven-question-per-page score-grid model was replaced by six physical slots per page. The later source uses six-slot indexing and a total capacity of at most 18 over three pages; current production tests assert capacities 6, 12 and 18. The branch's seven-slot page layout is historical, not the current source contract.
  - **Added/modified later:** Legacy grades are mapped to logical question identity only when the legacy grade list is complete and its count matches the logical-question count, while all identity-bound grade labels are empty. The page template maps visible questions to stable logical indexes, and the editor hydrates legacy grades only under that unambiguous condition. Mixed or partial identity/legacy data is rejected by the source guard. Current production code and tests contain this later logic.
  - **Not fully semantically reviewed:** The remaining editor-page and paper-template history includes toolbar/RTL, date, PDF export, zoom, storage, Material UI and purple-template geometry work. The current round did not re-audit all those changes; their separate source families remain governed by the earlier bounded rounds.
- **Test evidence boundary:** Test files were inspected as source. None of the tests was run in this round. Authored test expectations are not reported as execution or CI success.
- **Inventory/progress disposition:** This is a lineage classification of source already represented by the exact branch/prod blobs in Round 112. No new INV/SRC identifier or cumulative inventory edit is required.
- **Interpretation boundary:** The findings describe the frozen source snapshot at Run #1967 only. They do not reopen or change any owner decision, do not prove device behavior, and do not treat PR #24 as merged. PR #24 remains OPEN / UNMERGED as verified in Rounds 112–113.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branches, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** R0/R1/R2 remain NOT READY FOR CLOSURE; C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Reconcile the second open-PR ancestry candidate `fix/question-editor-layout-and-home-actions`: PR #26 is currently OPEN / UNMERGED with base `fix/arabic-grade-total-words` and head `4079dfb4e6ac022a4f323e29d1df762302d2e5ae`; raw comparison also identifies that exact head as the merge base with frozen production. Determine the branch-to-production ancestry and the exact PR/branch distinction before treating any source as merged or accepted. Do not modify the cumulative inventory, infer PR completion, close C or begin D.



## Round 115 — PR #26 branch-head ancestry versus unmerged PR state (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round verifies the second open-PR ancestry candidate identified in Round 114. It records commit-graph facts only and does not infer that PR #26 was merged.
- **Current PR #26 metadata:** Raw GitHub PR retrieval confirms PR #26 is OPEN, non-draft, `merged=false`, and `merged_at=null`. Its base is `fix/arabic-grade-total-words` at `3b46e2a686d40728d5d9c5e48e5a63dca900ea68`; its head is `fix/question-editor-layout-and-home-actions` at `4079dfb4e6ac022a4f323e29d1df762302d2e5ae`.
- **PR branch range:** Raw compare of the grade-branch base to the PR head reports 219 commits ahead / 0 behind, with the grade-branch head as the merge base. Paginated results show the first commit in that range is `caa771d428a92b5a2062cf2815f1af533d2e64bd`, whose direct parent is the grade-branch head; the last commit is the PR head `4079dfb4e6ac022a4f323e29d1df762302d2e5ae`. The PR head commit's direct parent is `82bcf67ba531a97b4539ea874d3de799d4be6583`.
- **Frozen-production ancestry:** Raw comparison of frozen production `217a9cb4169d6d64522e8ecfdbcd16417408a039` against PR head `4079dfb4e6ac022a4f323e29d1df762302d2e5ae` returns `status=behind`, `ahead_by=0`, `behind_by=474`, and `merge_base_commit.sha=4079dfb4e6ac022a4f323e29d1df762302d2e5ae`. Therefore the exact PR #26 head is also an ancestor of frozen production.
- **Reconciliation boundary:** The facts are compatible: PR #26 itself remains OPEN / UNMERGED, while its head commit is present in frozen production's ancestry. This does not establish that PR #26 was merged, that its 219-commit range was approved as a PR, or that its exact source blobs remain unchanged in the frozen tree. The frozen production line continues from the PR head through a separate branch-history path; the exact source path/blob reconciliation remains pending.
- **Evidence boundary:** Read-only raw PR #26 metadata, raw compare/merge-base results in both directions, paginated 219-commit range metadata, and direct parent verification for the first and last commits. No PR action, test, CI, build, APK, emulator, phone, PDF or print operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** R0/R1/R2 remain NOT READY FOR CLOSURE; C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Perform the exact 17-path/blob crosswalk for the PR #26 branch delta relative to its grade-branch base, comparing each branch blob with the corresponding frozen-production blob. Reuse the verified OPEN / UNMERGED PR state and ancestry facts. Do not treat any path as a PR merge, infer acceptance, modify the cumulative inventory, close C or begin D.



## Round 116 — PR #26 branch source-tree/blob crosswalk against frozen production (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round completes the exact 17-path crosswalk authorized in Round 115. It keeps the PR #26 OPEN / UNMERGED state separate from the branch's production ancestry.
- **Exact branch/tree identity:** `fix/question-editor-layout-and-home-actions` remains at head `4079dfb4e6ac022a4f323e29d1df762302d2e5ae`. Its exact commit tree is `6a7574a39a8cb2f0762a101cea51d0eadde1de8b`; recursive tree is complete (`truncated=false`, 86 entries: 65 files and 21 directories).
- **Branch-relative changed-path set:** Comparing its PR base `fix/arabic-grade-total-words` at `3b46e2a686d40728d5d9c5e48e5a63dca900ea68` with the PR head returns 17 paths: 16 files present at the PR head and one removed path, `lib/app/app_locale.dart`.
- **Direct branch/frozen-production blob crosswalk:** All 16 present paths were directly fetched at both refs:
  - `.github/workflows/flutter-ci.yml`: branch `6d684f78898d258b637f13a8ba70bdc330d162ad`; frozen production `fbbcef3b296ef3ce4fb205ba42b0819d5c3e0386` (different).
  - `docs/UI-FOLLOWUP-PROGRESS.md`: `ff172f2f41f101af20f99fea329134b0f567d2a3` on both refs (identical).
  - `lib/app/exam_editor_app.dart`: branch `aa16330089fbdd6d59a0b7403ccf3cea978cae18`; frozen production `ac70dde116a81bd15bc9bffb263468a15268d569` (different).
  - `lib/data/exam_database.dart`: branch `2cf5757406fd0c8bf9e41024e65190c2c91d65d4`; frozen production `1180cb0ee79b938a7f6bf66c61654a8315cd906b` (different).
  - `lib/features/editor/exam_editor_page.dart`: branch `120fd8658a048eb9bb717aed9d3956ff785c166c`; frozen production `11f1024b34ece9275b46ce5e03ee33458b8b3712` (different).
  - `lib/features/editor/exam_management_pages.dart`: branch `660bfada60daf820292921eb36091ac59a86b227`; frozen production `015340275e663cecd9723f2a458abe394c846aa0` (different).
  - `lib/features/exams/exam_home_page.dart`: branch `fcfe8cb4a2a8c03a5f2969a13b18895e89df09ce`; frozen production `96ac3d113b2e975f2dd6fcf071e13aff91fab50d` (different).
  - `lib/features/settings/settings_page.dart`: branch `0582ba8a830108c70e3ac9a21745d69e2be08359`; frozen production `f0cc7fff7754b268c23a77169961f169f1ff98a4` (different).
  - `lib/main.dart`: branch `5f316423996b02d38e5df9d384cd807ae6c7637f`; frozen production `8abf6762f5a2da4f517ce3f5cf7f2f575a214b6b` (different).
  - `lib/models/exam_document.dart`: `c2de7278a9556f21ae9c5e9a781e0f1f266ea4ee` on both refs (identical).
  - `lib/widgets/exam_paper_template.dart`: branch `c0a3b2bef713b3ae10e923936f32518af622411d`; frozen production `eb5af2c2c85ef9e1044b8dbc1ce9ab31c5639df9` (different).
  - `lib/widgets/samsung_style_date_picker.dart`: branch `00d49a89a98ebd33263fec71067ef5f5f633a126`; frozen production `5d891e289fe4485eb0f8acc48784759c3701fd8b` (different).
  - `test/bilingual_exam_test.dart`: `99d24f0298efc8041d610e4cc06a4bcae3d4e802` on both refs (identical).
  - `test/exam_document_test.dart`: `a54ba2e1063431e521309d4897a4c7edf8bcfbde` on both refs (identical).
  - `test/models/exam_document_test.dart`: `0c50f3c16539da2ac9ec081b8153742a4dbde599` on both refs (identical).
  - `test/widget_test.dart`: branch `2377ab8b7cce4ccdfc831c14359652d009082356`; frozen production `58fb0ec873f4543f162dc82c4ddcd6946da56c87` (different).
- **Deleted path:** `lib/app/app_locale.dart` is absent from both the PR branch tree and frozen production tree. No current blob is assigned to the removed path.
- **Inventory/progress crosswalk:** Five exact branch blobs are already present in earlier progress records and are reused: `lib/data/exam_database.dart`, `lib/models/exam_document.dart`, `lib/widgets/samsung_style_date_picker.dart`, `test/exam_document_test.dart`, and `test/models/exam_document_test.dart`. The remaining 11 exact branch blobs are absent from both the cumulative inventory and earlier progress records; they are recorded here as uncovered source provenance. No new INV/SRC identifier is created.
- **Interpretation boundary:** Five paths are byte-identical to frozen production, 11 paths have different exact blobs, and the removed locale file is absent from both trees. The branch head is an ancestor of frozen production, but this does not imply that all 219 branch-era file contents remain current. The exact PR #26 state remains OPEN / UNMERGED; no merge or acceptance is inferred from ancestry.
- **Evidence boundary:** Read-only exact branch-ref/head and commit-tree verification, complete recursive tree metadata, branch-relative changed-path list, direct retrieval of all 16 branch files and 16 frozen-production counterparts, and exact blob comparison. No test, CI, build, APK, emulator, phone, PDF or print operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** R0/R1/R2 remain NOT READY FOR CLOSURE; C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Reconcile the next grade-persistence ref `fix/question-grade-persistence-from-216` (Round 087 head `f39b2195630859c5b1c219e6bd9f1c51387e94f1`, tree `ffc4a4654fa6bb0cb38b06564c77fa6d9753751c`) against its recorded PR #22 state and frozen-production ancestry. Rounds 053/055 already contain its earlier source investigation; reuse those findings and inspect only any unresolved branch/PR/production lineage. Do not repeat the earlier source investigation, infer PR merge, modify the cumulative inventory, close C or begin D.



## Round 117 — Correct PR #22 / PR #23 association for question-grade-persistence branch (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round corrects the next-action reference in Round 116 before any further branch interpretation. It reuses Round 053's settled source review rather than repeating it.
- **Correct branch-to-PR mapping:** `fix/question-grade-persistence-from-216` at head `f39b2195630859c5b1c219e6bd9f1c51387e94f1` belongs to PR #23, not PR #22. Raw PR #23 metadata confirms OPEN / DRAFT / UNMERGED, base `main` at `0aa64ee251eb328ac7c1d01dc44d9c6a37479777`, head `fix/question-grade-persistence-from-216` at `f39b2195630859c5b1c219e6bd9f1c51387e94f1`, and `merged_at=null`.
- **PR #22 is unrelated:** Raw PR #22 metadata confirms its head is `exception/document-core-g3-unblock-2026-12-02` at `2d8031babb045acb15ce58fdf50975f7f4a4eba8`, with base `g3-closeout-work-2026-12-01` at `36471f6a8fdd8cca6a8673e2e4c761a9016f1cdd`. It is OPEN / DRAFT / UNMERGED and is not the grade-persistence branch.
- **Exact PR #23 delta:** Comparing PR base `main` with the grade-persistence branch head returns 1 ahead / 34 behind and exactly one modified file: `lib/features/editor/exam_editor_page.dart`, one addition and zero deletions. This agrees with Round 053's direct source review of the `sideLabelLeft` fallback assignment.
- **Frozen-production relationship:** The grade-persistence branch's complete tree `ffc4a4654fa6bb0cb38b06564c77fa6d9753751c` has 84 entries (`truncated=false`). Against frozen production it is 218 ahead / 2,034 behind and diverged; it is not an ancestor of the frozen baseline. The 31-path compare against frozen production is a comparison across divergent branch histories, not the one-file PR #23 delta. No production inclusion is inferred.
- **Prior source/CI evidence reused:** Round 053 already reviewed the one-line source change and records exact Run #1296 / `47175763879` as successful on the exact PR head. No source review or CI run is repeated. The run does not change PR #23's OPEN / DRAFT / UNMERGED state or establish product acceptance.
- **Correction to Round 116:** Its next-action wording incorrectly said to reconcile this branch against PR #22. The correct reference is PR #23. No PR #22 facts are attributed to the grade-persistence branch.
- **Evidence boundary:** Read-only current branch/tree verification, raw PR #23 and PR #22 metadata, compare of PR #23's exact base/head, and reuse of Round 053's source/CI evidence. No PR action, test, CI, build, APK, emulator, phone, PDF or print operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow files, branches, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** R0/R1/R2 remain NOT READY FOR CLOSURE; C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Return to the Round 087/088 source-ref coverage matrix and select the next genuinely uncovered source/ref family. Do not repeat the settled PR #23 source review, do not associate PR #22 with grade persistence, and do not modify the cumulative inventory, close C or begin D.



## Round 118 — Reuse of previously reviewed dependency-roadmap and Material UI diagnostic refs (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round resolves the source-selection check after Round 117. It records no new source and prevents reopening already settled material.
- **Dependency-roadmap ref:** `docs/noon-dependency-priority-matrix-v0.3` remains at head `d55eb7ce03ce9c3b69510792cc3bd91ed30f81a7`, complete tree `70197bb4de45710474c301ee4e1115f2cafd372f` (`truncated=false`, 176 entries). Its compare against `phase-2-engine-map` is 31 ahead / 1 behind and exposes one added path, `docs/architecture/NOON_PHASE_2_TO_4_COMPREHENSIVE_EXECUTION_ROADMAP.md`, blob `cfbdb81fb72c0b5fad41e24df8d9c7a1ba39edb5`. The same exact path/blob and its disposition were already recorded in Round 010 as cumulative V0.3 draft — NOT APPROVED, including the recorded conflicts with the current Phase 3 roadmap and the user-designated V5 authority. This round reuses Round 010 and does not re-read, re-adjudicate or adopt the draft.
- **Material UI diagnostic refs:** The five refs `diagnostic/ab-material-ui`, `diagnostic/c-material-ui-gapless-artwork`, `diagnostic/isolate-material-app-root`, `diagnostic/isolate-material-ui-bridge`, and `diagnostic/runtime-isolation-panel` already have exact branch/tree/path/blob crosswalks in Round 094. `diagnostic/ab-flutter-material` already has its exact Material/UI crosswalk in Rounds 088, 090 and 093. No ref or source pair from this family is reopened or duplicated.
- **Correction to the preceding user-visible progress note:** The initial selection note described these Material UI refs as not yet having equivalent path/blob documentation. The direct progress-log check showed that Round 094 had already completed that work. The correct disposition is reuse, not a new investigation.
- **Inventory/source disposition:** The dependency-roadmap document's exact blob and the Material UI diagnostic source pairs are already recorded in prior progress. No new path/blob pair, SRC/INV identifier, product requirement or approval is created by this round.
- **Next permitted action:** Inspect PR #22 as a separate PR-only source family: its current head is `exception/document-core-g3-unblock-2026-12-02` at `2d8031babb045acb15ce58fdf50975f7f4a4eba8`, base `g3-closeout-work-2026-12-01` at `36471f6a8fdd8cca6a8673e2e4c761a9016f1cdd`. It is not the grade-persistence branch and is not among the current branch refs in Round 087's 101/35 census. Retrieve only PR #22's exact changed-file set and source blobs, then classify them as proposal/evidence without treating OPEN / DRAFT as approval. Do not reopen V5, modify the cumulative inventory, infer merge/acceptance, close C or begin D.
- **Evidence boundary:** Read-only exact branch/tree and compare metadata, prior progress-log source lookup, and reuse of the existing Round 010 / Rounds 088–094 findings. No source document was re-reviewed; no test, CI, build, APK, emulator, phone, PDF or print operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, all source/test/workflow files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** R0/R1/R2 remain NOT READY FOR CLOSURE; C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.


## Round 119 — PR #22 authorization clarification and bounded historical disposition (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round resolves the owner-authorization ambiguity raised while inspecting PR #22. It does not reopen Document Core design, authorize implementation, close G3, or change the Phase C scope.
- **Owner clarification:** The project owner clarified on 2026-12-25 that the 30-minute period on 2026-12-02 was given to the assistant as a deadline to complete the requested review after the owner considered the assistant's preceding responses repetitive and circular. The deadline therefore authorized completion of the bounded analytical review described in the contemporaneous work record; it must not be mischaracterized as an unverified, separate request by the owner to create an architectural exception. The user's clarification confirms the time allowance and the review purpose, not blanket approval of every technical proposal recorded in the document.
- **PR #22 identity/state (as inspected):** PR #22 is titled “Exceptional bounded scope: Document Core prerequisite for G3 unblock”; it is OPEN / DRAFT / UNMERGED, with `merged_at=null`. Base: `g3-closeout-work-2026-12-01` at `36471f6a8fdd8cca6a8673e2e4c761a9016f1cdd`. Head: `exception/document-core-g3-unblock-2026-12-02` at `2d8031babb045acb15ce58fdf50975f7f4a4eba8`.
- **Exact PR delta:** The PR adds one file only: `docs/architecture/EXCEPTIONAL_DOCUMENT_CORE_G3_UNBLOCK_SCOPE.md`, blob `3b562356c1da31cb92550ee96e709a4ae0a2e87a` (93 lines). The document records a bounded contract/source reconciliation concerning Document Core as a prerequisite to G3; it records Document Core OPEN, L1/L2 NOT MET, Command & History PHASE HOLD, G3 NOT MET, and technical execution NOT PROVEN. It does not record production code implementation or G3 closure.
- **Scope recorded in the document:** The 30-minute review covers contract/source reconciliation, identifying the smallest potential implementation slice, and specifying future proof/test/CI gates. It explicitly excludes production implementation of Command & History, changes to the protected/main baseline, new product requirements, assumed schema/API freeze, device/L3, PDF/print, and any closure claim without exact evidence. No code, test, CI, build, APK, device or PR mutation was performed as part of this round.
- **Owner-approved disposition now established:** (1) Retain the PR #22 document as a historical record of the analytical review performed within the 30-minute deadline. (2) Do not classify the deadline as an unverified authorization claim. (3) Treat the document's technical designs and proposals—including its proposed acceptance-receipt, SHA-256 identity/fingerprint, atomic persistence validation and route-unification details—as reference material only, not approved architecture or binding implementation requirements. Each such proposal requires its own later review and explicit decision if it becomes relevant. (4) The review does not authorize code/contracts/API edits, tests, CI, builds, APK/device work, or G3 closure.
- **Correction to prior discussion:** The earlier characterization that the 30-minute authorization itself was unverified was incorrect. The owner has now clarified the purpose of the deadline. The remaining uncertainty concerns approval of individual technical proposals, not whether the deadline was granted.
- **Evidence boundary:** This entry combines the exact PR #22 metadata, its one-file changed-path/blob verification and the owner's explicit clarification in this conversation. The PR and its document were not modified; no merge, test, CI, build, APK, device, PDF or print operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. PR #22, its source document, the cumulative inventory, methodology, V5, functional audit register, extraction document, code, tests, workflows, branch refs, frozen Run #1967 baseline and all other project files remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% are carried forward unchanged; no percentage is recalculated.
- **Next permitted action:** Resume the Round 087/088 source-ref coverage matrix at the next genuinely uncovered source/ref family. Reuse the PR #22 classification from this round; do not repeat its review, adopt its proposals, reopen settled sources, modify the cumulative inventory, close C or begin D.

## Round 120 — PDF-import navigation branch exact path/blob provenance (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round resumes the Round 087/088 source-ref coverage matrix after the PR #22 disposition in Round 119. It selects the already-classified `fix/1596-pdf-import-navigation` ref and records its complete bounded changed-path provenance; it does not reopen the PDF-import investigation or claim branch acceptance.
- **Exact branch/tree identity:** `fix/1596-pdf-import-navigation` remains at head `96bf8ba6c5b2acaefe4dd1e9b2db25b57ea4396e`; its recursive tree is `7a5fd619e2cfd7aaa98fee2239e30c3b3ae3618f` (complete tree, `truncated=false`, as recorded in the Round 087 census). Compared with frozen production `feature/purple-template-programmatic` at `217a9cb4169d6d64522e8ecfdbcd16417408a039`, the branch is 12 ahead / 407 behind and diverged. This is branch metadata, not production acceptance.
- **Exact changed-path set:** The direct compare of frozen production to the branch head returns eight paths. Each branch file was fetched and its blob SHA recorded; each existing counterpart was fetched from frozen production:
  - `.github/workflows/flutter-ci.yml` — branch `47939df7611f9d68908f0636f595aa704e996347`; frozen `fbbcef3b296ef3ce4fb205ba42b0819d5c3e0386` (different).
  - `assets/images/noon_app_icon.jpg` — branch `b3febb2903503c13278f589db60adda619d33d11`; absent at this path in frozen production.
  - `lib/app/app_page_route.dart` — branch `ad930789af3f1bf1d8bc32387ce6aeff6c555f53`; absent at this path in frozen production.
  - `lib/app/exam_editor_app.dart` — branch `56bcd1d436a39b5579340ace0e44bee6730b06ff`; frozen `ac70dde116a81bd15bc9bffb263468a15268d569` (different).
  - `lib/features/editor/exam_editor_page.dart` — branch `0b71506038eb76112129d873b6802cdb85e6eca1`; frozen `11f1024b34ece9275b46ce5e03ee33458b8b3712` (different).
  - `lib/features/exams/exam_home_page.dart` — branch `3b0774f552eefc270fca7db000c1c389b73182e1`; frozen `96ac3d113b2e975f2dd6fcf071e13aff91fab50d` (different).
  - `lib/features/settings/settings_page.dart` — branch `54d9f0dbda981b9cf1df2ae78853bef1811d9794`; frozen `f0cc7fff7754b268c23a77169961f169f1ff98a4` (different).
  - `pubspec.yaml` — branch `6a0d6ecafeac39079858f320ad9485f031745413`; frozen `2772b2d8fa2477fc210d3de1f637dfd93c0a60a1` (different).
- **Inventory/prior-round crosswalk:** The cumulative inventory on `phase-2-engine-map` was fetched at exact blob `bd77d0f13f2d37a63444d23ced0c84528b096ec6` (4,111 lines). None of the eight branch blob SHAs appears in that inventory. The exact editor-page blob `0b71506038eb76112129d873b6802cdb85e6eca1` was already recorded in Rounds 090/092 and its bounded semantic review is reused from Round 036. The other seven exact path/blob pairs are newly recorded in this progress log; no duplicate is created for the editor-page pair and no new product requirement or INV/SRC identifier is inferred.
- **Interpretation boundary:** The branch contains a dedicated 200 ms fade-through `AppPageRoute`, app-root/theme wiring, editor/Home/Settings revisions, a launcher-icon asset and dependency/CI configuration. These are path/source observations only. The already-completed Round 036 editor-page review is reused; this round does not re-evaluate PDF parser/rasterizer behavior, import correctness, navigation acceptance, route-snapshotting causes, settings acceptance or UI design. The two paths absent from frozen production are not treated as accepted production features.
- **Evidence boundary:** Read-only current branch/head/tree verification, direct compare path list, exact file retrieval and blob comparison for all eight paths, plus exact cumulative-inventory blob search. No test, CI workflow, build, APK, emulator, phone, PDF-output or print operation was performed. Authored workflow steps are not execution evidence.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow/assets, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged; no denominator-based percentage recalculation is justified.
- **Next permitted action:** Return to the Round 087/088 branch/ref coverage matrix and select the next source family with a genuinely uncovered exact path/blob set. Reuse prior semantic reviews and PR dispositions; do not repeat the PDF-import review, rerun tests/CI, modify the cumulative inventory, infer acceptance, close C or begin D.


## Round 121 — Round 113 formatting correction and question-reflow branch exact path/blob crosswalk (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round records the approved one-newline formatting repair and continues the Round 087/088 source-ref coverage matrix with the next branch family whose exact path/blob crosswalk was not yet recorded. It does not reopen the PDF-import semantic review or infer product acceptance.
- **Approved formatting correction:** In the historical Round 113 entry, inserted one newline between the final sentence of the Change boundary and the `- **Gate/status:**` bullet. No words, claims, values, or other rounds were changed. The resulting document was re-fetched at blob `c6ad2a1da4510bd5bf0488b5dccfb458c560d3c7`; direct line inspection confirms that the Round 113 Change boundary and Gate/status bullets now occupy separate lines.
- **Exact branch identity:** `fix/question-reflow-grade-grid-drag-drop` currently resolves to head `fa656bad30e7b4b8311fa110fec85831e0e2f899`, matching the Round 087 census; its recursive tree is `16010b23e5161afbedd4bfd91a7ff11bfa9828b7` (complete, `truncated=false`, as recorded in Round 087). Against frozen production `feature/purple-template-programmatic` at `217a9cb4169d6d64522e8ecfdbcd16417408a039`, the branch is 25 ahead / 407 behind and diverged. This is branch metadata, not production acceptance.
- **Exact changed-path set:** The direct compare against frozen production returns 12 paths. All 12 branch files were fetched from the current named branch ref and their blob SHAs recorded; all existing frozen-production counterparts were fetched:
  - `.github/workflows/flutter-ci.yml` — branch `a9c93b7fa4b2eb49cb75b9e2b2ba17e4a6c162b9`; frozen `fbbcef3b296ef3ce4fb205ba42b0819d5c3e0386` (different).
  - `README.md` — branch `a6ec9ccd949740add25d290f8b7bd26ed2a09627`; frozen `3c9b64acf3e9953e4d0fa7ec5a02790e48c4e514` (different).
  - `assets/images/noon_app_icon.jpg` — branch `b3febb2903503c13278f589db60adda619d33d11`; absent at this path in frozen production.
  - `docs/project/APP_NAVIGATION_TRANSITION_REVIEW.md` — branch `cfae5c0b090728f210402717445a8052f231e9a1`; absent at this path in frozen production.
  - `docs/project/AUTONOMOUS_REPAIR_POLICY.md` — branch `303971c0567a3bc649c36ea4e5bab6dc00397780`; absent at this path in frozen production.
  - `docs/project/PDF_IMPORT_FLOW_PROGRESS.md` — branch `1f9ca7f0b93d946586a2e07749d495e5af0bb534`; absent at this path in frozen production.
  - `lib/app/app_page_route.dart` — branch `b70387e1aef81e7789cc2e178732780d79fca917`; absent at this path in frozen production.
  - `lib/app/exam_editor_app.dart` — branch `48d7f8010fd9bccc392de2b6a2e726b46f397d6a`; frozen `ac70dde116a81bd15bc9bffb263468a15268d569` (different).
  - `lib/features/editor/exam_editor_page.dart` — branch `012511b1713bed9f5d58344359ec314e3e62bf3c`; frozen `11f1024b34ece9275b46ce5e03ee33458b8b3712` (different).
  - `lib/features/exams/exam_home_page.dart` — branch `ac983400d8a73d896767255dab94aa3e4fa379ab`; frozen `96ac3d113b2e975f2dd6fcf071e13aff91fab50d` (different).
  - `lib/features/settings/settings_page.dart` — branch `d7438f387cd557c60cc379f6d5a789751d1bc12c`; frozen `f0cc7fff7754b268c23a77169961f169f1ff98a4` (different).
  - `pubspec.yaml` — branch `6a0d6ecafeac39079858f320ad9485f031745413`; frozen `2772b2d8fa2477fc210d3de1f637dfd93c0a60a1` (different).
- **Inventory/prior-round crosswalk:** The exact `PDF_IMPORT_FLOW_PROGRESS.md` blob, launcher-icon blob and `pubspec.yaml` blob are reused from the existing Round 092 / Round 120 provenance; they are not duplicated. The other nine exact branch path/blob pairs are absent from both the cumulative inventory at blob `9b03b6507059254298ce3b4666e7192ed2a541d5` and the progress log before this round; they are recorded here as newly uncovered provenance. No new product requirement or INV/SRC identifier is inferred.
- **Interpretation boundary:** This records source-tree identity only. The already-completed PDF-import review is reused from prior rounds; no parser/rasterizer correctness, import acceptance, navigation behavior, app settings acceptance, autonomous-repair policy adoption, or UI design is re-evaluated. Paths absent from frozen production are not treated as accepted features. Prior PR #30/#31 branch-local dispositions remain as recorded in earlier rounds; no PR merge into frozen production is inferred.
- **Evidence boundary:** Read-only current branch/head retrieval, exact compare path list, direct retrieval of all 12 branch files and all existing frozen-production counterparts, and exact blob comparison. No test, CI workflow, build, APK, emulator, phone, PDF-output or print operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow/assets, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Return to the Round 087/088 source-ref coverage matrix and select the next source family with a genuinely uncovered exact path/blob set. Reuse prior semantic reviews and PR dispositions; do not repeat PDF-import review, rerun tests/CI, modify the cumulative inventory, infer acceptance, close C or begin D.


## Round 122 — Predictive-back image-stream investigation exact path/blob crosswalk (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round resumes the Round 087/088 source-ref matrix after Round 121. It records exact provenance for the already-classified `investigation/image-stream-lifecycle-predictive-back` ref only; it does not reopen the settled image/route root-cause investigation.
- **Exact branch identity:** The named branch currently resolves to head `d981110ff53472f1235108ccd5dedbd7c6665187`, matching the Round 087 census. Its recursive tree is `80091c129adae0878ea285a278e9923aeb487c28` (complete, `truncated=false`, as recorded in Round 087). Compared with frozen production `feature/purple-template-programmatic` at `217a9cb4169d6d64522e8ecfdbcd16417408a039`, it is 111 ahead / 0 behind; the merge base is the frozen production commit itself. This is branch ancestry metadata, not a claim that the branch's investigation work was accepted.
- **Exact changed-path set:** The direct compare returns 10 paths. Each branch file was fetched by exact path and its blob SHA checked against the corresponding frozen-production file where present:
  - `.github/workflows/flutter-ci.yml` — branch `78bb1039bd8cbf3aa7f0f53993df188c281bbd47`; frozen `fbbcef3b296ef3ce4fb205ba42b0819d5c3e0386` (different).
  - `docs/ROUTE-SNAPSHOTTING-RETURN-INVESTIGATION.md` — branch `5cec3a419c6dc8888d09fada38b964aea26c3868`; absent at this path in frozen production.
  - `docs/plans/ROUTE_SNAPSHOTTING_INVESTIGATION_PROGRESS.md` — branch `df7c7eff56460773853d228faff5ad0f95f29d9c`; absent at this path in frozen production.
  - `docs/plans/ROUTE_SNAPSHOTTING_ROOT_CAUSE_INVESTIGATION_PLAN.md` — branch `e2248f61dfafb667c0c643df58b9928ecf738680`; absent at this path in frozen production.
  - `lib/app/exam_editor_app.dart` — branch `76625c0cf937f1e287485e837e50e889d3e3c78c`; frozen `ac70dde116a81bd15bc9bffb263468a15268d569` (different).
  - `lib/diagnostics/route_snapshotting_diagnostics.dart` — branch `243d45042430ecc0d03fd984929426a05458b6b9`; absent at this path in frozen production.
  - `lib/features/editor/exam_editor_page.dart` — branch `fab308fbcd530449608cdecf83829f293b4bf17c`; frozen `11f1024b34ece9275b46ce5e03ee33458b8b3712` (different).
  - `lib/features/exams/exam_home_page.dart` — branch `3e2b69989cd570e2ba634c630ca85696678526cf`; frozen `96ac3d113b2e975f2dd6fcf071e13aff91fab50d` (different).
  - `lib/features/home/noon_home_page.dart` — branch `d3dc1647ca00351e38e5a3d2fc08dbfaf082fead`; frozen `9f4f2a2b5d5b29c0deb385cd119cf67e3cdd648d` (different).
  - `lib/widgets/exam_paper_template.dart` — branch `30c9637d03020e49ed88aa7c6f7c8f7df8db2323`; frozen `eb5af2c2c85ef9e1044b8dbc1ce9ab31c5639df9` (different).
- **Inventory/prior-round crosswalk:** Four exact branch path/blob pairs are absent from both the cumulative inventory at blob `9b03b6507059254298ce3b4666e7192ed2a541d5` and the progress log before this round: `.github/workflows/flutter-ci.yml` `78bb1039bd8cbf3aa7f0f53993df188c281bbd47`; `docs/ROUTE-SNAPSHOTTING-RETURN-INVESTIGATION.md` `5cec3a419c6dc8888d09fada38b964aea26c3868`; `lib/diagnostics/route_snapshotting_diagnostics.dart` `243d45042430ecc0d03fd984929426a05458b6b9`; and `lib/features/home/noon_home_page.dart` `d3dc1647ca00351e38e5a3d2fc08dbfaf082fead`. The other six exact branch path/blob pairs already occur in earlier progress records and are reused without duplication. No new product INV/SRC identifier is inferred.
- **Interpretation boundary:** The 10 paths are workflow, investigation documents, diagnostics instrumentation and app/UI source. This round records only source identity and path provenance. It does not assess the correctness of route-snapshotting hypotheses, reinterpret device logs, validate the diagnostic implementation, or establish production acceptance. The route/image root-cause findings remain settled and are not reopened.
- **Evidence boundary:** Read-only current branch-head retrieval, reuse of the complete Round 087 tree identity, direct compare against frozen production, direct retrieval of all 10 branch files and all existing frozen-production counterparts, and exact blob comparison. No diagnostic probe, test, CI workflow, build, APK, emulator, phone, PDF-output or print operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction document, source/test/workflow/diagnostic files, branch refs, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% remain carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Return to the Round 087/088 source-ref coverage matrix and select the next source family with a genuinely uncovered exact path/blob set. Reuse prior semantic reviews and PR dispositions; do not reopen route/image diagnostics, rerun tests/CI, modify the cumulative inventory, infer acceptance, close C or begin D.

## Round 123 — Phase C execution roadmap and sequencing (2026-12-25)

- **Purpose:** Record an operational route and closure map for Stage C in this progress log, as requested by the owner. This is a planning/organization entry; it does not claim that any C workstream has been completed, that any percentage has increased, or that the C exit gate has passed.
- **Governing objective and output:** Complete the **Existing Phase Scope Extraction** for all relevant existing Phase 2 and Phase 3 scope without omission. Preserve each item’s exact source and location, applicable entry/exit/acceptance conditions, decisions and constraints, duplication/overlap/gaps, historical/current disposition, and evidence-supported implementation status. Preserve historical ordering without treating the old phase order as binding. Do not recreate development packages for existing capabilities unless a documented gap, change or reason justifies it.
- **Current verified stop point:** Round 122 is the latest recorded evidence round. Its permitted next action remains resuming the Round 087/088 source-ref coverage matrix and selecting the next genuinely uncovered source/ref family. Round 122's predictive-back/image-stream source-provenance work is closed for purposes of this sequence and must not be reopened absent new evidence. The frozen application baseline remains Run #1967 / commit `217a9cb4169d6d64522e8ecfdbcd16417408a039`; it is not replaced by a newer commit or run.
- **Workstream map (R0–R9):**
  1. **R0 — Repository identities, refs, baseline commits and source map (91% carried forward):** close remaining branch/tree/source coverage gaps; record inaccessible or unreviewed refs. Branch census alone is not semantic review.
  2. **R1 — Legacy documentation and requirements (99% carried forward):** complete the final omission check; preserve exact traceability and disposition for every relevant legacy decision and requirement.
  3. **R2 — Legacy implementation, assets, tests, history and branches (99% carried forward):** finish remaining branch-tree/source-pin checks and unresolved implementation/evidence provenance gaps; distinguish authored tests, executed tests and acceptance evidence.
  4. **R3 — Build-repository roadmap, requirements and global architecture (PARTIAL):** reconcile current Phase 2/3 scope, roadmap variants, gates and owner decisions; close the explicit E1–E7/five-shared-system traceability gap.
  5. **R4 — E1–E7 engine specifications, research, decisions and PoCs (PARTIAL):** trace every engine item to its controlling specification/decision; keep PoCs, authored tests, executed tests and acceptance evidence distinct.
  6. **R5 — Five shared systems and cross-boundary/integration records (PARTIAL):** reconcile Document Core, Command & History, Persistence, Page Flow, and PDF & Print, preserving settled ownership boundaries and recording technical evidence gaps.
  7. **R6 — Feature requests, reference-derived capabilities, UI/template, curriculum, PDF/print, migration and deferred packages (PARTIAL):** complete the remaining omission sweep and reconcile each relevant package, deferred item, migration requirement and owner decision to its canonical inventory disposition.
  8. **R7 — Build-repository source, tests, workflows, branches, commits and implementation evidence (PARTIAL):** complete remaining non-E1 branch/commit semantic review and exact-source provenance checks; previously completed bounded families remain closed unless new evidence appears.
  9. **R8 — Duplicate, supersession, conflict, omission and phase-assignment reconciliation (PARTIAL):** adjudicate duplicates, superseded records, unresolved conflicts, unexplained omissions and incorrect/unresolved phase relations across the full inventory; escalate owner decisions where evidence cannot decide.
  10. **R9 — Dual-repository and all-known-decision-record completeness verdict (PARTIAL):** perform the final completeness check across both repositories and known decision records; issue a no-omission verdict only when supported by evidence.
- **Execution sequence and gates:** (A) Complete the remaining R0–R2 legacy-source and evidence closure; (B) complete R3–R6 roadmap, architecture, engine, shared-system and feature-source reconciliation; (C) complete R7 repository implementation/evidence provenance; (D) complete R8 duplicate/conflict/omission adjudication; (E) complete R9 cross-repository and decision-record completeness verification. These are sequencing gates for managing the work, not new approval of scope or a claim that the workstreams are strictly independent. Dependencies discovered during evidence review must be recorded rather than bypassed.
- **Stage C exit gate:** Every in-scope Phase 2/Phase 3 item is extracted and traceable to its exact source/location; conditions, decisions and constraints are captured; implementation status uses only the methodology’s defined categories (Not Implemented; Partially Implemented; Implemented but Unverified; Completed and Sufficiently Verified; Requires Correction or Completion); overlaps, duplicates, supersession, conflicts and gaps have explicit dispositions; inaccessible or ambiguous sources are disclosed; and the no-omission conclusion is evidence-supported. The completed Existing Phase Scope Extraction is then presented to the owner for review/approval. Stage D remains blocked until C is complete and the owner approves its output.
- **Execution controls:** Continue from the last evidenced stop point; reuse prior verified source/blob crosswalks and semantic reviews; do not repeat settled investigations or tests without new evidence; do not infer product acceptance from branch presence, code, authored tests or CI configuration; do not silently turn proposals into requirements; preserve historical records; stop and escalate any conflict with an owner-approved architectural decision. No code, test, CI, build, APK, device, merge, branch-ref or frozen-baseline changes are authorized by this roadmap.
- **Status preservation:** C remains **IN PROGRESS** and the no-omission gate remains **OPEN**. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL, and overall 85% are carried forward exactly as last recorded; no percentage is recalculated by this planning entry.
- **Next permitted evidence action:** Resume the Round 087/088 source-ref coverage matrix at the next genuinely uncovered source/ref family, after excluding exact path/blob pairs already documented in prior rounds. Record the selected family, exact branch/head/tree identity, complete changed-path set, exact blob identities, prior-round/inventory crosswalk, evidence boundary and next uncovered family. Do not reopen the settled Round 122 investigation, alter the cumulative inventory without a separately established reason, close C, or begin D.
- **Change boundary:** This entry is the only intended change. The methodology, cumulative inventory, V5, functional audit register, extraction source documents, application source, tests, workflows, branches and frozen Run #1967 baseline remain unchanged.

## Round 124 — Restore-concurrency review branch exact path/blob provenance crosswalk (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round resumes the Round 087/088 source-ref coverage matrix after Round 122. It records the exact changed-path provenance of the already-classified `review/restore-concurrency-policy-final-review` branch only; it does not reopen the earlier technical review, adopt a proposal, alter V5, or authorize implementation.
- **Exact branch/tree identity:** The current branch ref resolves to head `e1d95ee49e34d90953a00b56871f78e1d2762d18`, matching the Round 087 census. Its commit tree is `b2c8e6ab8c7661848ec01a9d0be587695f30bab1`; recursive tree retrieval is complete (`truncated=false`, 180 entries: 151 files and 29 directories).
- **Frozen-production comparison:** Comparing the branch head with frozen production `feature/purple-template-programmatic` at `217a9cb4169d6d64522e8ecfdbcd16417408a039` returns 49 ahead / 743 behind, diverged, with merge base `600e59bcb427ff9a7b11c093e73f534a62fc41c2`. The exact compare returns five added paths. These are branch/ancestry facts, not production inclusion or acceptance.
- **Exact five-path/blob set:** All five files were directly fetched from the named branch ref and their returned blob SHAs recorded:
  - `docs/architecture/NOON_MASTER_ARCHITECTURE_V4_9_2_INDEPENDENT_SOURCE.md` — `f6fb899a4a5dd5a0cb095cf4425cb87b70342328` (**new path/blob pair**).
  - `docs/architecture/NOON_MASTER_ARCHITECTURE_V4_9_2_REFERENCE.md` — `f6fb899a4a5dd5a0cb095cf4425cb87b70342328` (**new path/blob pair; byte-identical content to the preceding V4.9.2 path**).
  - `docs/architecture/NOON_MASTER_ARCHITECTURE_V5_INDEPENDENT_SOURCE.md` — `5b5ebe8b6090b202e5527b7c42dafa9fdb6ab1cf` (**new branch-specific path/blob pair**).
  - `docs/architecture/PHASE-2_RESTORE_CONCURRENCY_POLICY_AXIS_3_SOURCE.md` — `3649a408d08462f3b5a47855c6936b1238cdd172` (exact pair already recorded in the earlier progress review; reused).
  - `docs/architecture/PHASE-2_RESTORE_CONCURRENCY_POLICY_REVIEW_TRACKER.md` — `faa4582bb4947c59e5b2d76139036d0767ed6458` (exact pair already recorded in the earlier progress review; reused).
- **Inventory/prior-round crosswalk:** The two V4.9.2 paths and the branch-specific V5 path/blob are not recorded in the cumulative decision/feature inventory at blob `bd77d0f13f2d37a63444d23ced0c84528b096ec6` or in earlier progress entries. The Axis 3 source and review-tracker exact hashes are already present in the earlier review record and are not duplicated. No new INV/SRC identifier is assigned and no cumulative-inventory edit is made.
- **V5 authority boundary:** The branch-specific V5 blob `5b5ebe8b6090b202e5527b7c42dafa9fdb6ab1cf` differs from the user-approved V5 source blob `cabce9176060b4799c65f2238844fc544d2251cb` on `fix/v5-master-architecture-review`. This round records only that exact identity distinction. The branch copy is retained as historical branch provenance; it is not substituted for, re-reviewed as, or used to modify the approved V5. No architectural conclusion is drawn from the differing hashes.
- **Reuse and interpretation boundary:** The earlier progress entry already records the branch's Axis 3 technical-review status, its open items, the distinction between technical review and owner adoption/architecture issuance/implementation, and the source/tracker provenance mismatch. Those findings are reused without repeating the semantic review. The V4.9.2 and branch-specific V5 documents are not opened or re-adjudicated in this round. No proposal is adopted, no owner decision is inferred, and no application requirement, implementation or acceptance is established by file presence.
- **Evidence boundary:** Read-only branch-ref/head and commit-tree verification, complete recursive tree metadata, compare-commit path list and ancestry metadata, direct retrieval of all five changed files, exact prior-progress hash matching, and exact comparison of the branch V5 blob identity with the approved V5 source blob identity. No PR action, test, CI, build, APK, emulator, phone, PDF or print operation was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, approved V5 source, functional audit register, extraction document, branch source files, PRs, branch refs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% are carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Return to the Round 087/088 source-ref coverage matrix and select the next genuinely uncovered exact path/blob family. Reuse this branch's prior technical-review disposition and the exact Axis 3/tracker pins; do not reopen V5 or the concurrency-policy merits, alter the cumulative inventory, infer acceptance, close C or begin D.



## Round 125 — V4.9.2 revision-scope provenance crosswalk against the approved V5 baseline (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round follows Round 124's next-source selection and checks only the two newly exposed V4.9.2 path/blob entries. It does not reopen the settled concurrency-policy merits, perform a comprehensive V5 review, close C, or authorize D.
- **Exact source identity:** On `review/restore-concurrency-policy-final-review`, both `docs/architecture/NOON_MASTER_ARCHITECTURE_V4_9_2_INDEPENDENT_SOURCE.md` and `docs/architecture/NOON_MASTER_ARCHITECTURE_V4_9_2_REFERENCE.md` resolve to the same blob `f6fb899a4a5dd5a0cb095cf4425cb87b70342328`; their retrieved contents are byte-identical (155,732 characters). They are two paths to one exact source, not two distinct revisions.
- **Approved-V5 crosswalk — controlling identity:** The V5 source was fetched from `fix/v5-master-architecture-review` and returned the established approved-source blob `cabce9176060b4799c65f2238844fc544d2251cb`. The user's approval and the progress-log rule remain controlling: pending/not-approved wording inside V5 is historical only; V5 is not re-reviewed, edited, reformatted or relabeled in this round.
- **Cross-Layer Result and Error Contracts:** The complete §2.2 section in V4.9.2 is byte-for-byte identical to the corresponding V5 section (8,393 characters). No difference or correction is identified in this bounded comparison.
- **Backup and Restore Ownership Boundaries:** V5 retains the V4.9.2 responsibility split across Application, Command & History, Persistence, E6, other responsible engines and Document Core, with two bounded refinements in the E6/Persistence wording:
  - E6's asset responsibility is expressed in V5 as semantic asset-byte integrity and content-equivalence rules, rather than the shorter V4.9.2 phrase "asset bytes and their integrity".
  - V5 adds the explicit statement that Persistence owns the authoritative durable revision and commit boundary, database/schema migration mechanisms, backup container and physical recovery mechanisms, subject to §12 while Document Core retains final candidate acceptance and each engine retains its domain semantics.
  These are recorded as the later V5 formulation. No V5 defect or owner decision requiring correction was found in this comparison.
- **Authority and interpretation:** V4.9.2 is retained as historical/revision-scope provenance for the two clarifications; it does not replace the user-approved V5 source. V5's own pending/not-approved status wording is not treated as current status. No new architecture approval is inferred from branch presence or document metadata.
- **Inventory/prior-record crosswalk:** The two V4.9.2 paths and blob were absent from the cumulative inventory at `phase-2-engine-map` blob `bd77d0f13f2d37a63444d23ced0c84528b096ec6`. Their first exact path/blob provenance is Round 124; this round adds the bounded content crosswalk only. No new product INV or SRC identifier is assigned, and the cumulative inventory is not modified.
- **Evidence boundary:** Direct retrieval of both V4.9.2 paths, byte-identity comparison, targeted extraction/comparison of the two revision-scope sections against the exact approved V5 source, and exact path/blob lookup in the cumulative inventory and prior progress log. No source implementation, tests, CI, build, APK, device, PDF, print, branch ref, PR, merge or frozen Run #1967 baseline was changed or tested. Documentation presence does not establish implementation conformance.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The methodology, cumulative inventory, approved V5, functional audit register, extraction source documents, application source, tests, workflows, branches, PRs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% are carried forward unchanged. No denominator-based percentage recalculation is justified.
- **Next permitted action:** Return to the Round 087/088 source-ref coverage matrix and select the next genuinely uncovered exact path/blob family. Reuse this V4.9.2/V5 crosswalk and do not reopen V5 or the concurrency-policy merits. Do not modify the cumulative inventory, infer acceptance, close C or begin D.


## Round 126 — Legacy phase-2-engine-map complete changed-path/blob crosswalk (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round resumes the Round 087/088 source-ref matrix with the Legacy `phase-2-engine-map` branch. It records exact source provenance for the branch's complete changed-path set; it does not treat the Legacy branch as current production, supersede V5, or authorize implementation.
- **Exact repository/ref identity:** Repository `Xhdkxnnd/exam-editor-pro`; branch `phase-2-engine-map` remains at head `27b93826711765e24bc46d777c784fb9f69f3b9f`, matching the Round 087 census; commit tree `594d131941eecc95a73799105a7c2f0c6d31d063`. The recursive tree was re-fetched and is complete (`truncated=false`, 108 entries: 84 files and 24 directories). Comparison base is the current Legacy `main` head `c19c812240860829660ee26c32b1469bb970260c`; the refs are diverged (224 ahead / 177 behind), with merge base `584393bc48ee25e2b31fd08186d62026211382ad`. This is a Legacy branch comparison, not a comparison against or change to the frozen Build Run #1967 baseline.
- **Complete changed-path set:** The exact branch-to-main compare returns 42 paths: four modified and 38 added. All 42 branch files were directly retrieved from the named branch and their returned blob SHAs were matched to the complete compare path list.
- **Four modified paths and exact branch/main blobs:**
  - `.github/workflows/flutter-ci.yml` — branch `147cd6a536919bd2c55ef275df5f230184b629b8`; Legacy main `1aadb6703552af335dbb813f37ee58be86cdf75d`.
  - `lib/data/exam_database.dart` — branch `5f30513263c4ba2f590436e06f084b65e43f0e5c`; Legacy main `e9eb91619ab7817757e94d1aa5e3c9672ec3082a`.
  - `lib/features/editor/exam_editor_page.dart` — branch `fa121a1df84291e5c92ce5b176aa2c25bf3540f5`; Legacy main `a88a8bc4c8b53c22fdd5c90bf4592d1c5cea96c5`.
  - `pubspec.yaml` — branch `90cd5149b94b31d270a7475d94f574b289de20b6`; Legacy main `7e839baf2536f905bdb1296ec49e1943a3a81ea9`.
- **Thirty-eight added paths:** The exact branch blobs are:
  - `docs/architecture/ADR-001-LICENSE-CENTER-AND-MONETIZATION.md` — `29817c84416251667c69089caaf0b9084a70500a`.
  - `docs/architecture/ADR-002-PERMANENT-RELEASE-CONTROL-AND-IN-APP-UPDATES.md` — `7343cb346377b30058b7a37e5d52c7c8098efb28`.
  - `docs/architecture/PHASE-2_CHEMISTRY_ENGINE_RESEARCH.md` — `46c226901900d7e5b33135187e2a4404a8d77ca9`.
  - `docs/architecture/PHASE-2_COORDINATE_UNIT_ANGLE_CONTRACT_REVIEW.md` — `f42454b4b9431d97575ef6213a2614759d6fec12`.
  - `docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md` — `fb3a319732b93bed0c8ab76512c3df94273cc46a`.
  - `docs/architecture/PHASE-2_FINAL_CLOSURE_REVIEW.md` — `69417b9262eb2d8339dcddd8d8c25c01f9d474a9`.
  - `docs/architecture/PHASE-2_GEOMETRY_ENGINE_RESEARCH.md` — `dbc0c3573860ecb5be1551f5e260d5a752b1acf3`.
  - `docs/architecture/PHASE-2_GEOMETRY_INTERSECTION_TEST_MATRIX.md` — `07d6816aab2127c7100324988785a39d16413821`.
  - `docs/architecture/PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md` — `b623e39eb7c343589c62674117f897bc72e21043`.
  - `docs/architecture/PHASE-2_MATH_ENGINE_CANDIDATE_RESEARCH.md` — `eaf85218bc98a42bdcb3f4d67f5a187e17240e77`.
  - `docs/architecture/PHASE-2_PAGE_CANVAS_ENGINE_RESEARCH.md` — `57f5bbfc249302a2e12171ea4c26acc7ee2dbb05`.
  - `docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md` — `97bf95cf1b88a28fbef06c2214145a348a54e0e3`.
  - `docs/architecture/PHASE-2_TEXT_ENGINE_RESEARCH.md` — `63607dd390bd85b2a330223032b8c9158876f3c1`.
  - `docs/architecture/PHASE-2_TEXT_ENGINE_RTL_PDF_SHAPING_RESEARCH.md` — `c1f388286c812bfd6a01ea4aa5c5a87fa0c657eb`.
  - `docs/architecture/PHASE-3_EXECUTION_ROADMAP.md` — `a39e263e9e4f3cd5bfc557c72c774690cb9f3c11`.
  - `docs/architecture/PROJECT_HANDOFF_AND_CONTINUITY.md` — `6e84a1d3e09f1fd54867be3d130d532c3e8c9579`.
  - `docs/requirements/EXAM_TEMPLATE_LAYOUT_REQUIREMENTS.md` — `bc9132ecf46e84b4d7aa4efbd0fcf32caf4a4fad`.
  - `docs/requirements/REQUIREMENTS_SPEC.md` — `20bf11a6977187366d823523805e35c9335df4b4`.
  - `lib/data/exam_pdf_export_service.dart` — `2070f34d6647238741094df9eb55190e0f90d0bc`.
  - `test/engine_poc/assets_registry_poc_test.dart` — `5b8e223c536ba8b33e686df10e4e817eb674525f`.
  - `test/engine_poc/canvas_gesture_poc_test.dart` — `5c6e7fb52cffa7572cd4f12b15d0970c300c8753`.
  - `test/engine_poc/canvas_resize_handle_poc_test.dart` — `c6223c07ffe669f778fd04f1f7b5802f09f3044e`.
  - `test/engine_poc/canvas_selection_resize_poc_test.dart` — `f4e1e5705a8ab69fde8ca6142973b00439075bf3`.
  - `test/engine_poc/canvas_snap_move_poc_test.dart` — `9d217fd3d8f687c725a8a58cd6b81843569bca51`.
  - `test/engine_poc/canvas_transform_poc_test.dart` — `74c547c3fa53413393ac92af230c088fa5e2ada9`.
  - `test/engine_poc/canvas_viewport_poc_test.dart` — `5f317d89feee885ba14d17deed2ac7caae420b86`.
  - `test/engine_poc/geometry_primitives_poc_test.dart` — `6d657bfe005733e3167a4b8df626b877d428427a`.
  - `test/engine_poc/question_model_poc_test.dart` — `a6cb987b47e829f64794257bd0ecf86e5af9ecc9`.
  - `test/engine_poc/text_rtl_poc_test.dart` — `1258fdc89cb1445345a7b48998d6db3c0d477720`.
  - `test/exam_database_test.dart` — `ba6d2cb891d960a97018935f355ebd8c39875ae8`.
  - `test/exam_pdf_export_integration_test.dart` — `38739caf29deb4c6f44d1307b5ca15478440be9f`.
  - `test/fixtures/legacy_documents/README.md` — `73e3affc899b156e6eb74618839a73491cbd129f`.
  - `test/fixtures/legacy_documents/legacy-custom-decimals.json` — `de81509f5c4719c0fe657edf133850be1766a5a7`.
  - `test/fixtures/legacy_documents/legacy-defaults.json` — `00226ed98f9ffce91d8bc4d1fef01cea89f711b0`.
  - `test/fixtures/legacy_documents/legacy-imported-multipage.pdf-pages.json` — `c8b0fbbf0d03196350b068d9d88f546603e988ad`.
  - `test/fixtures/legacy_documents/legacy-imported-pdf.json` — `8357aa3bd5c15646f82eb8fc1dc5e34c608f512e`.
  - `test/legacy_document_fixtures_test.dart` — `ebf8ab54522722b6b79cd331cf7d875cf7c18234`.
- **Inventory/progress crosswalk:** Of the 42 exact path/blob pairs, 19 exact pairs are already pinned in the cumulative inventory and are reused without duplication. The remaining 23 exact pairs are absent from both the inventory at blob `bd77d0f13f2d37a63444d23ced0c84528b096ec6` and the progress log before this round. Six of those 23 have a path already represented in the inventory but a distinct branch-specific blob: the workflow, Chemistry research, Geometry research, Project Handoff, PDF export service, and PDF export integration test. The other 17 are path names not present in the inventory. No new INV/SRC identifiers are assigned, and the cumulative inventory is not modified.
- **Source-category observations:** The ten `test/engine_poc` files comprise nine newly pinned PoC test blobs plus the already-pinned `math_renderer_poc_test.dart` blob. Their authored test names cover Page & Canvas viewport/gesture/selection/resize/snap/transform, Geometry primitives, Assets registry, Question model validation/serialization, and Arabic RTL text. The legacy-document fixture suite covers schema-v1 defaults, custom dimensions/fractional geometry, imported-PDF page data, page order, and database save/reopen compatibility. The PDF export service and integration test are source artifacts only. These are authored tests and fixtures; no test execution or pass result is claimed.
- **Document-status boundary:** The branch-local Chemistry research records candidate selection as not approved; the Geometry research records research as open and no package selected; the handoff records its own historical Phase 2/Phase 3 checkpoint. These are historical source statements from this Legacy branch snapshot, not current authority or evidence of owner approval. No Phase 2/3 status is inferred from branch presence alone.
- **Evidence boundary:** Read-only Legacy branch/main head retrieval, complete recursive tree retrieval, exact compare path list and ancestry metadata, direct retrieval of all 42 changed branch files, direct retrieval of the four modified-path main counterparts, and exact path/blob matching against the cumulative inventory and progress log. No test, CI workflow, build, APK, emulator, phone, PDF output, print, PR action, branch mutation, or merge was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, extraction documents, Legacy repository files, Build source, tests, workflows, PRs, branch refs, and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% are carried forward unchanged. No denominator-based percentage recalculation or workstream closure is claimed.
- **Next permitted evidence action:** Reconcile the 23 newly pinned exact pairs into the existing source-category map, beginning with the newly exposed Legacy PoC and schema-fixture tests and their relationship to the already-recorded engine/test sources. Preserve the no-execution boundary; do not create duplicate inventory IDs, infer test success or owner acceptance, close C, or begin D.


## Round 127 — Legacy PoC and schema-fixture test source review; Round 126 count correction (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round semantically classifies the newly exposed Legacy test/fixture source files from Round 126. It reads authored source only; it does not execute tests or infer implementation acceptance.
- **Correction to Round 126:** The sentence stating that ten `test/engine_poc` files comprised nine new blobs plus the already-pinned Math renderer test was inaccurate. The 42-path delta contains ten `test/engine_poc` files, and all ten have newly pinned exact blobs in Round 126. `test/engine_poc/math_renderer_poc_test.dart` is a separate unchanged file in the branch tree; its exact blob `bbc166c66d44b5f1376141dd88dbb0d7f84a2c96` is already pinned in the inventory and is not one of the 42 changed paths.
- **Direct source review and exact-blob confirmation:** Re-fetched the ten changed `test/engine_poc` files, `test/legacy_document_fixtures_test.dart`, `test/exam_database_test.dart`, `test/exam_pdf_export_integration_test.dart`, the fixture README and all four JSON fixtures from Legacy `phase-2-engine-map`. Their returned blobs match the exact Round 126 pins.
- **Authored test coverage found in source:**
  - Ten new PoC files contain 49 authored test cases: Page & Canvas viewport transforms, zoom bounds, pan/pinch, hit testing, drag coordinates, selection order, grid snapping, resizing and page-bound constraints; Geometry primitive hit-testing, degeneracies, arcs, triangles, angles and control-point edits; Assets stable IDs, byte-preserving round trips, duplicate-ID rejection and missing-reference handling; Question typed-model JSON round trips, subpart marks and validation; and Arabic RTL paragraph layout/editing.
  - `test/legacy_document_fixtures_test.dart` contains seven cases for schema-v1 defaults, custom dimensions and fractional geometry, imported-PDF page/background/text data, multi-page order, database map save/reopen, A4 output bounds and custom PDF page-size round trips.
  - `test/exam_database_test.dart` contains one SQLite create/save/reopen/update/delete case.
  - `test/exam_pdf_export_integration_test.dart` contains one multi-page PDF export case with editable project data.
  - The separate unchanged Math renderer PoC file contains two authored smoke tests for representative formula mounting and malformed-formula containment; its source explicitly limits what those tests prove.
- **Evidence limits and fixture provenance:** The README explicitly identifies the four legacy JSON fixtures as synthetic source-shaped regression inputs, not copies of a user's production database. Their asset paths are placeholders; fixture tests cover model persistence, not existence/recovery of external files or actual PDF re-import. The PDF page-size tests do not invoke the private editor export method, render a Flutter widget to PNG, compare visual output, or verify physical printing. Across the newly pinned test files, 58 authored cases are visible (49 + 7 + 1 + 1); none was executed in this round, and no pass/fail result is claimed. The two Math renderer smoke tests are separately pinned source, also not executed here.
- **Phase/source classification:** The source tests provide historical evidence categories across E1 Page & Canvas, E2 Text, E4 Geometry, E6 Assets, E7 Exam & Question, Document Core/Persistence, and PDF & Print. The unchanged Math renderer test is a separate existing E3-related research artifact. This classification does not imply that any engine/system contract is complete or that a PoC was accepted.
- **Inventory disposition:** No additional exact path/blob pair beyond Round 126 was discovered. No duplicate INV/SRC identifier was created; the cumulative inventory, methodology, V5, functional audit register, application source and all tests remain unchanged.
- **Evidence boundary:** Read-only direct source retrieval and content review of the exact Round 126 test/fixture blobs. No test runner, CI workflow, build, APK, emulator, phone, PDF output, print, PR action, branch mutation or merge was used.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% are carried forward unchanged. No closure or denominator-based percentage recalculation is claimed.
- **Next permitted evidence action:** Review the remaining newly pinned Legacy source variants that are not test/fixture files—especially the PDF export service and the branch-specific workflow/document variants—against their already-recorded source-category dispositions. Reuse exact pins and prior semantic findings; do not execute tests, infer acceptance, modify the cumulative inventory, close C or begin D.


## Round 128 — Legacy/Build source-variant reconciliation and Run #1967 boundary (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round completes the bounded cross-repository comparison of the six newly pinned branch-specific path/blob variants identified in Round 126 and checks the newly exposed PoC/test paths against the frozen Build baseline. It does not adopt Legacy sources or alter the application baseline.
- **Six paths already represented by name in the inventory, with newly pinned Legacy branch blobs:**
  - `.github/workflows/flutter-ci.yml`: Legacy branch blob `147cd6a536919bd2c55ef275df5f230184b629b8` differs from Build `phase-2-engine-map` blob `e01a6e4d104a55bf5c8cb36830aaf1855f9abc95`; the Legacy workflow source includes analyze, test, APK build and artifact-upload steps, but no workflow execution is established here.
  - `docs/architecture/PHASE-2_CHEMISTRY_ENGINE_RESEARCH.md`: Legacy blob `46c226901900d7e5b33135187e2a4404a8d77ca9` differs from the inventory-pinned Build blob `b6dab310ab6fd8f4f12f74ce8e219150457c0364`.
  - `docs/architecture/PHASE-2_GEOMETRY_ENGINE_RESEARCH.md`: Legacy blob `dbc0c3573860ecb5be1551f5e260d5a752b1acf3` differs from the inventory-pinned Build blob `bfa18454a2c335d6ff5effaffcf095076aed4ac4`.
  - `docs/architecture/PROJECT_HANDOFF_AND_CONTINUITY.md`: Legacy blob `6e84a1d3e09f1fd54867be3d130d532c3e8c9579` differs from Build `phase-2-engine-map` blob `8ebee82d8c2f618018277fb784c53690746a92cb`; the inventory also contains a separate historical blob variant. These are branch-local continuity snapshots, not controlling current status.
  - `lib/data/exam_pdf_export_service.dart`: Legacy and Build `phase-2-engine-map` both resolve to the identical blob `2070f34d6647238741094df9eb55190e0f90d0bc`.
  - `test/exam_pdf_export_integration_test.dart`: Legacy and Build `phase-2-engine-map` both resolve to the identical blob `38739caf29deb4c6f44d1307b5ca15478440be9f`.
- **PDF export source classification:** The identical export-service source takes page-image bytes, creates A4 PDF pages, embeds an editable project JSON attachment and embeds available image/PDF-background/logo assets as base64 data. Its integration test checks a two-page PDF, one project-data attachment, document restoration and asset payload. This is authored branch source, not proof of a successful run or accepted production behavior.
- **Run #1967 path-presence check:** All 17 path names newly exposed by Round 126 and absent from the cumulative inventory were checked against frozen Build `feature/purple-template-programmatic` at Run #1967's commit. All 17 returned NOT_FOUND. The two PDF export paths above, although their names occur in the inventory, also returned NOT_FOUND at the frozen baseline. Thus these Legacy/Build phase-map test, fixture and PDF-export artifacts are not present at the frozen production baseline. This is path-presence evidence only; it does not infer why they are absent or authorize their adoption.
- **Evidence limits:** The fixture README states the legacy JSON fixtures are synthetic source-shaped inputs, not copies of a production database; fixture asset paths are placeholders. The fixture suite does not establish actual recovery of external assets or PDF re-import. The PDF tests do not invoke the private editor export method, render the editor widget to PNG, compare visual output or verify physical printing. No test or workflow was run.
- **Inventory disposition:** The six branch-specific variants and the 17 new path names remain recorded in Round 126; no further unique path/blob pair was found. No INV/SRC identifiers were created, and the cumulative inventory remains unchanged.
- **Evidence boundary:** Read-only retrieval of the Legacy and Build source variants, content review of the PDF service/test/workflow, exact inventory hash checks, and 19 frozen-baseline path-presence checks (17 new path names plus the two PDF paths). No test, CI, build, APK, emulator, phone, PDF output, print, PR action, branch mutation or merge was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, Legacy repository, Build application source, tests, workflows, PRs, branch refs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% are carried forward unchanged. No closure or denominator-based percentage recalculation is claimed.
- **Next permitted evidence action:** Return to the Round 087/088 matrix and inspect the remaining Legacy branch-family path/source-category coverage, reusing Rounds 017–045 and the already-recorded semantic reviews. Do not repeat completed reviews, infer acceptance from branch content, modify the cumulative inventory, close C or begin D.


## Round 129 — Legacy E1 minimum-core branch exact path/blob and production-boundary crosswalk (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round checks the Legacy `feature/e1-minimum-core` ref from the Round 087 census. It reuses the E1 contract/acceptance findings from Rounds 017–018 where exact blobs match, and separately identifies the Legacy branch's distinct source variants. It does not reopen E1 scope decisions or authorize implementation.
- **Exact Legacy ref/tree:** Repository `Xhdkxnnd/exam-editor-pro`; branch head `0ee86efa8e65c2b3dc03b82e57d2605eec83536f`, matching Round 087; tree `5f497efab859784193979a25cd66a2d76c3a5d4e`. The current branch ref and recursive tree were re-fetched; tree complete (`truncated=false`, 89 entries: 67 files and 22 directories). Current Legacy `main` is `c19c812240860829660ee26c32b1469bb970260c`. The branch is diverged (42 ahead / 5 behind), merge base `e3f3217cd0d05fa4fedf77263c49793aaf73d41d`.
- **Complete changed-path set:** The exact branch-to-main compare returns 17 paths: ten modified and seven added. All 17 branch files were directly fetched and their returned blob SHAs matched the compare path list.
- **Ten modified paths — branch blob / Legacy main blob:**
  - `.github/workflows/flutter-ci.yml` — `404169dfd1877fdfdb21838f0784a11916142867` / `1aadb6703552af335dbb813f37ee58be86cdf75d`.
  - `docs/architecture/PHASE-3_EXECUTION_ROADMAP.md` — `c53d213a14340db8e1b9a9f91fb556fa4eab8b71` / `53bedbf6406302a4fa174cde322acffeb730f389`.
  - `docs/project/PROJECT_HANDOFF_AND_AUDIT_REGISTER.md` — `1ae6080a5dc230c5665a813115bcf325ed82db78` / `7d8e54fddf0ba63b907ce2897ce9527a557eb6fe`.
  - `lib/features/editor/exam_editor_page.dart` — `cff2237d648c2b824f9e6926d6d1c06752d18424` / `a88a8bc4c8b53c22fdd5c90bf4592d1c5cea96c5`.
  - `lib/features/editor/exam_management_pages.dart` — `ee67a7535ddece5decbd06ba9f148fea081cf09a` / `caf366347279c8e797b28056e986d4d0cee3db42`.
  - `lib/models/exam_document.dart` — `130e092e141a149d0f8e591de9cd468411530ce6` / `2a12f0a849f459bd6c351db05c94ed9747bc14a0`.
  - `lib/widgets/exam_grade_grid.dart` — `3b34e01da93fc78798b408b3b6ec26b6d5d27758` / `7c3388e98e53736178a022bcf413477ec4cdcf9c`.
  - `lib/widgets/exam_paper_template.dart` — `f84bdfccb2d1f27262fc193693a95e2e2a148d3c` / `bf0263ae8fa30319a7ba853260e62b277494361a`.
  - `test/exam_document_test.dart` — `3e05b8f78c98c9c0740742f0271d1187d44c177b` / `6f87656449f154dee4cc7c12bb12fcad7d62a3fb`.
  - `test/exam_grade_grid_test.dart` — `a518a5e1fae6fc04af13d9ef2a9bcd25b2d25a5c` / `68da0983c16a84dbe6767afcf87bb26fac32653c`.
- **Seven added paths and exact branch blobs:**
  - `docs/architecture/E1_MINIMUM_CORE_CONTRACT.md` — `47db6d70f0b6a189b9fd30cee94b4138403ac159`.
  - `lib/features/editor/canvas/canvas_viewport_controller.dart` — `a0461394c488ca604dd5cb12b3b017ccbf5afa51`.
  - `lib/features/editor/canvas/page_canvas.dart` — `f85d840837b4ce6fc49768439be0ed8a8454932f`.
  - `lib/features/editor/canvas/page_coordinate_system.dart` — `6950f7d787a01876c30e377832a2d3bc9b68beaf`.
  - `test/canvas_viewport_controller_test.dart` — `d2b4dd6fd905fb7e1480146eca2c919586d673c2`.
  - `test/page_canvas_test.dart` — `eaeb1d89331d09e59cf64247d75d7d75f2604a3b`.
  - `test/page_coordinate_system_test.dart` — `254ee8a2d61a7c18cd7c456773c5eac28ed392fb`.
- **Inventory and Build-branch reuse:** Seven exact path/blob pairs are already pinned in the cumulative inventory and are reused: the E1 contract, three canvas source files, and three canvas tests. Ten exact branch path/blob pairs are absent from both the inventory at `bd77d0f13f2d37a63444d23ced0c84528b096ec6` and the progress log before this round: workflow, Phase 3 roadmap, project handoff, editor page, exam management pages, exam document model, grade grid, paper template, exam-document test and grade-grid test. No new INV/SRC identifiers are assigned.
- **Cross-repository identity check:** Compared the 17 exact Legacy blobs with the same paths on Build `feature/e1-minimum-core` at the previously reviewed Build branch. Ten exact blobs are shared across repositories (E1 contract, Phase 3 roadmap, project handoff, three canvas source files, and four test files). Seven are distinct Legacy variants: workflow, editor page, exam management pages, exam document model, grade grid, paper template and grade-grid test. Thus Rounds 017–018's Build-branch source review is reusable for the shared exact blobs, but not a substitute for recording these seven Legacy-specific source revisions.
- **Run #1967 boundary:** Checked all 17 path names against frozen Build `feature/purple-template-programmatic`. Seven are absent: the E1 contract, three canvas source files and three canvas tests. Ten paths exist at the frozen baseline but resolve to different blobs: workflow, Phase 3 roadmap, project handoff, editor page, exam management pages, exam document model, grade grid, paper template, exam-document test and grade-grid test. This establishes branch/source divergence only; it does not promote the Legacy E1 branch to production or alter the frozen baseline.
- **Authored test-source observation:** The five test files contain 26 authored cases covering viewport focal-point zoom/pan, coordinate conversion, canvas selection/drag/resize/pinch, document round trips and PDF attachment persistence, and grade-grid layout. The grade-grid test variant includes historical seven-slot/Q14/Q21 assumptions; it is not a current requirement and does not supersede the owner-approved 12-item matrix. No test was executed.
- **Template/source boundary:** The Legacy branch's paper-template source references the official template image, while the frozen Run #1967 source uses its programmatic template implementation. This is a historical branch difference only; it does not reopen or alter the frozen template decision.
- **Prior PR disposition reused:** Legacy PR #29 remains OPEN / DRAFT / UNMERGED as recorded in Rounds 083–084. No PR metadata was reinterpreted, and no merge or acceptance is inferred.
- **Evidence boundary:** Read-only current branch/head/tree retrieval, complete recursive tree metadata, exact compare, direct retrieval of all 17 changed Legacy files and ten modified-path main counterparts, cross-check against Build `feature/e1-minimum-core`, inventory/progress hash lookup, and frozen Run #1967 path/blob checks. No test, CI, build, APK, emulator, phone, PDF output, print, PR action, branch mutation or merge was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, Legacy and Build application source, tests, workflows, PRs, branch refs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% are carried forward unchanged. No closure or denominator-based percentage recalculation is claimed.
- **Next permitted evidence action:** Continue the Legacy branch-ref matrix with `phase-2/textpainter-parity-isolation` at the exact Round 087 head, reusing Round 036's Build-side diagnostic findings only where exact path/blob identity matches. Inspect the Legacy ref's own changed-path provenance and PR #27 disposition; do not repeat the settled BiDi investigation, infer Text Engine completion, modify the cumulative inventory, close C or begin D.


## Round 130 — Legacy TextPainter parity branch exact diagnostic path/blob crosswalk (2026-12-25)

- **Stage:** C — Existing Phase Scope Extraction; remains IN PROGRESS. This round checks the Legacy `phase-2/textpainter-parity-isolation` ref from the Round 087 census. It reuses Round 036's settled Build-side diagnostic conclusion only where exact content matches; it does not reopen the BiDi root-cause investigation or classify diagnostic tests as production Text Engine implementation.
- **Exact Legacy ref/tree:** Repository `Xhdkxnnd/exam-editor-pro`; branch head `e18e3b5705ad9fb998c09bdc42d411698a00e87d`, matching Round 087; tree `b8e39b32efe89d060909a58f13e97dd14c452a39`. Current branch and recursive tree were re-fetched; tree complete (`truncated=false`, 100 entries: 79 files and 21 directories). Current Legacy `main` is `c19c812240860829660ee26c32b1469bb970260c`; compare status DIVERGED, 207 ahead / 90 behind, merge base `f0a90befb9d8eeeefecff7e0f239985c9085c59d`.
- **Complete changed-path set:** The exact branch-to-main compare returns 26 paths: three modified and 23 added. All 26 branch files were directly fetched and their returned blob SHAs matched the compare path list. No application source file appears in the changed-path set.
- **Three modified paths — branch blob / Legacy main blob:**
  - `.github/workflows/flutter-ci.yml` — `2c2ce0abe272a4bba76fa89b455df46253852c49` / `1aadb6703552af335dbb813f37ee58be86cdf75d`.
  - `docs/project/PROJECT_AUDIT_REGISTER.md` — `270945ee4b5ab958d309536e3b763061cdebb18e` / `99a4e017a9b2815d9b02fb504287358cc532b834`.
  - `docs/project/PROJECT_HANDOFF_AND_AUDIT_REGISTER.md` — `6f7426ead891e3cecfe52d86d589cd1d2d397e9b` / `7d8e54fddf0ba63b907ce2897ce9527a557eb6fe`.
- **Twenty-three added paths and exact branch blobs:**
  - `docs/ROOT_CAUSE_INVESTIGATION.md` — `dc0cbc968e9f157812b7ba97746f916d4fee69d6`.
  - `docs/offset_probe_deltas_run705.csv` — `06e1c2820ca067053f68a82f0d0fe760d721dd63`.
  - `test/engine_poc/letter_spacing_confirmatory_isolation_test.dart` — `f8d29aae7de740771db86d286170451ae565b652`.
  - `test/engine_poc/material_theme_letter_spacing_parity_test.dart` — `ae3cac455b94b7252e98b1fd1e39f257c4265863`.
  - `test/engine_poc/production_bidi_wrap_reproduction_test.dart` — `43979f27a9e17cf14719ff2b8b0487fff236749c`.
  - `test/engine_poc/question_layout_config_factorial_test.dart` — `499c3b8af2d1024d69bb8429ef531a90f03e9f12`.
  - `test/engine_poc/question_layout_font_width_confirmatory_test.dart` — `be3832f38ee5481d56702474f6e09081f4e43c1a`.
  - `test/engine_poc/question_layout_inherited_style_isolation_test.dart` — `a7b6753beadeb3a3dd768cd2971d2e690a64d7ad`.
  - `test/engine_poc/question_layout_input_provenance_test.dart` — `6fd7558ec8f0472a37909c580aa8fc893235c5e7`.
  - `test/engine_poc/question_layout_letter_spacing_confirmation_test.dart` — `598a714d44428073c70c9d6ecbb5a9a92c59efef`.
  - `test/engine_poc/question_layout_locale_fontfamily_isolation_test.dart` — `55779180490541a7c4e9e953a427d31e6a1fdd89`.
  - `test/engine_poc/question_layout_production_mirror_input_isolation_test.dart` — `3a8fe9eaf83fc0b7eb33d393fc6d39512866db6f`.
  - `test/engine_poc/question_layout_production_mirror_test.dart` — `1a278955360399e7535c0dea595c7212d5aa4a9d`.
  - `test/engine_poc/question_layout_production_pair_confirmation_test.dart` — `6a6ef7a6b44d9c3ba16b06ab6b5b0b43c1be88f8`.
  - `test/engine_poc/question_layout_production_parity_matrix_test.dart` — `208820a630bc9bc011d6c1e4f72eb7405eac1876`.
  - `test/engine_poc/question_layout_production_textstyle_mirror_test.dart` — `ced64788e38c8920e47b5fb702e64b0a79f4a8f1`.
  - `test/engine_poc/question_layout_style_factorial_interaction_test.dart` — `649f6179a2fb4b4d0f51fc5090473a812c02dde9`.
  - `test/engine_poc/question_layout_style_locale_isolation_test.dart` — `49d2fb74f726f580fb111f9e5e745dc9eb49502d`.
  - `test/engine_poc/question_layout_textstyle_property_isolation_test.dart` — `30845eb40fdf07710c34febaa4984a0537029afd`.
  - `test/engine_poc/question_layout_vertical_geometry_decomposition_test.dart` — `9cea9ed2102d6cd156acdbded8afa7d3d8d74c3f`.
  - `test/engine_poc/question_layout_width_only_isolation_test.dart` — `a44aaad015751731bcb9d39e37ed416e083a6c5e`.
  - `test/engine_poc/question_layout_width_provenance_test.dart` — `9a6530eb7e33a9b4bbef8062089787e942d06334`.
  - `test/engine_poc/question_layout_word_punctuation_offset_parity_test.dart` — `e9bb37829ca64237fc89de8515d0069da8223f2f`.
- **Inventory/progress crosswalk:** Two exact added path/blob pairs are already pinned in the cumulative inventory and are reused without duplication: the root-cause investigation document and Run 705 CSV. The other 24 exact path/blob pairs (the three modified paths and 21 test files) are not pinned by exact blob in the inventory. The production-BiDi test path is already known, but its Legacy blob differs from the earlier Build-side blob. No new INV/SRC identifiers are assigned and the cumulative inventory is not modified.
- **Build/Legacy test-content reuse:** Direct retrieval of the same 21 test paths from Build `phase-2/textpainter-parity-isolation` shows 20 exact test blobs are shared across Build and Legacy. Only `production_bidi_wrap_reproduction_test.dart` is a distinct Legacy blob; the earlier Build-side blob is `4fcf989242eda4345875d6d45157de897e6a49d6`, while this Legacy blob is `43979f27a9e17cf14719ff2b8b0487fff236749c`. Round 036's semantic findings can be reused for the identical investigation/test content; the distinct Legacy file is recorded as a separate source revision, not a new root-cause conclusion.
- **Diagnostic source classification:** The 21 authored tests isolate letter spacing, Material theme inheritance, RTL mixed-language wrapping and punctuation, font width, inherited TextStyle, input provenance, locale/font-family, production-mirror inputs, TextStyle property interactions, vertical geometry and width-only factors. The branch changes no application source file. These files are diagnostic/test artifacts, not production Text Engine implementation, and their presence does not prove test execution or acceptance.
- **Run #1967 boundary:** Checked all 26 changed path names against frozen Build `feature/purple-template-programmatic`. Three paths exist there but have different blobs: the workflow (`fbbcef3b296ef3ce4fb205ba42b0819d5c3e0386`), project audit register (`6104428e828a60b179068edea7119b0209075478`) and project handoff (`34298fd06a1526c123fdf5471769b525f0d0a5e4`). The other 23 paths—the root-cause document, CSV and all 21 test files—are absent. This confirms the Legacy branch is diagnostic/documentary evidence, not a source change in the frozen production baseline.
- **Correction to the preceding user-visible count:** The changed-path list contains 21 test files, not 22. The correct breakdown is 26 total paths = three modified paths + two added documents/data files + 21 added test files.
- **Prior investigation/PR disposition reused:** Round 036 records the Build-side TextPainter/BiDi investigation as root cause UNCONFIRMED and its diagnostic run as failed; that settled boundary is reused. Legacy PR #27 remains OPEN / DRAFT / UNMERGED as recorded in Round 084. No test, diagnostic run, CI, or PR action was repeated.
- **Evidence boundary:** Read-only branch/head/tree retrieval, complete recursive tree metadata, exact compare, direct retrieval of all 26 changed Legacy files, exact test-blob comparison against the Build diagnostic branch, inventory/progress hash lookup, and frozen Run #1967 path-presence checks. No test, diagnostic probe, CI workflow, build, APK, emulator, phone, PDF output, print, PR action, branch mutation or merge was performed.
- **Change boundary:** Only this progress log is appended on `docs/roadmap-preparation-package`. The cumulative inventory, methodology, V5, functional audit register, Legacy and Build application source, tests, workflows, PRs, branch refs and frozen Run #1967 baseline remain unchanged.
- **Gate/status:** C remains IN PROGRESS; no-omission gate OPEN; D remains blocked. R0 91%, R1 99%, R2 99%, R3–R9 PARTIAL and overall 85% are carried forward unchanged. No closure or denominator-based percentage recalculation is claimed.
- **Next permitted evidence action:** Reconcile the remaining Legacy `architecture/modular-editor-foundation` ref against the exact path/blob coverage in Rounds 030 and 045, reusing prior source dispositions and fetching only any uncovered exact paths. Do not reopen the settled PDF ownership decision, infer implementation acceptance, modify the cumulative inventory, close C or begin D.
