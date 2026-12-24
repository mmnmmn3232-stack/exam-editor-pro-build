# Architecture & Functional Reference Analysis

**Preparation stage:** B — Analysis of governing references  
**Disposition:** COMPLETE — PASS WITH DOCUMENTED OPEN CARRY-FORWARDS  
**Repository:** mmnmmn3232-stack/exam-editor-pro-build  
**Working branch:** docs/roadmap-preparation-package  
**Date:** 2026-12-24

## 1. Authority, sources and scope

### 1.1 Controlling sources

| Authority | Exact source | Ref / version | Content SHA |
|---|---|---|---|
| Architecture | docs/architecture/NOON_MASTER_ARCHITECTURE_V5_INDEPENDENT_SOURCE.md | fix/v5-master-architecture-review | cabce9176060b4799c65f2238844fc544d2251cb |
| Functional audit | docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md | phase-2-engine-map | 9b03b6507059254298ce3b4666e7192ed2a541d5 |

Both complete files were retrieved as UTF-8 in the preparation workflow. The source identities and earlier retrieval evidence are recorded in Round 003 of the progress log.

### 1.2 User authority over V5

V5 is approved by the Project Owner. Under the explicit user direction recorded in Rounds 004 and 006 of the progress log, any V5 wording describing V5, the architecture, or its decisions as pending approval, not approved, or awaiting final approval is historical wording and does not describe the current approval state.

V5 was not edited, reformatted, or relabeled. Its unresolved design questions remain unresolved where the document explicitly records them as open; approval of the architecture does not invent missing technical parameters or close implementation/evidence gates.

### 1.3 Analysis boundary

This is the Phase B reference analysis required by the approved preparation methodology. It is not a new comprehensive review of V5, a code audit, an implementation assessment from fresh source inspection, a roadmap, or a final phase allocation. The analysis cross-references the architecture ownership model with the functional audit's current controlling dispositions. No code, tests, CI, build, APK, device, merge, or base-branch operations were performed.

## 2. Architecture model and ownership structure

V5 defines the following project structure:

- **Four logical layers:** Presentation, Application, Domain, and Infrastructure.
- **Composition Root:** outside the four layers; wires concrete implementations to inward-facing contracts.
- **Four functional features:** Home, Exam Management, Editor, and Settings. Features are product boundaries, not extra architecture layers.
- **Seven specialized engines:** E1 through E7.
- **Five shared systems:** Document Core, Command & History, Persistence, Page Flow, and PDF & Print.
- **Shared Presentation Foundations:** Central Design & Theme System and Responsive & Adaptive Layout Framework. They are Presentation responsibilities, not additional engines or shared document systems.

The architecture and audit register agree on the count and separation of seven engines and five shared systems. The audit register's owner-approved classification in §18 explicitly prohibits combining the five systems into the engine list or treating Page Flow as E8.

### 2.1 Engine ownership crosswalk

| Engine | V5 architectural ownership | Functional register's current specification/audit status | Current implementation / evidence disposition |
|---|---|---|---|
| E1 — Page & Canvas | Page workspace, page-space coordinates, transforms, selection/interaction geometry, rendering coordination; not question semantics, text shaping, pagination, persistence or output | READY — owner-reviewed and approved three-level baseline (§54) | Production integration and separately required tests, Android, PDF and print evidence remain open; READY is not implementation acceptance |
| E2 — Text | Text structures, shaping, bidi/Arabic-English behavior, measurement and text layout semantics; not page identity, pagination, question identity, persistence or PDF file generation | READY — owner-reviewed and approved baseline (§54) | TextBlock + TextRun conceptual model, 11 mandatory PoC capabilities and comparison method are owner-approved; execution is not demonstrated, numeric tolerances and technology/package choices remain open; RTL/Android/PDF evidence remains open |
| E3 — Mathematics & Matrix | Mathematical expression and matrix semantics, validation and structured representation; not generic layout, persistence or image capture as canonical representation | READY — owner-reviewed and approved three-level baseline (§54) | Integrated authoring/model lifecycle, matrix behavior, renderer/output integration and execution/device/PDF evidence remain open; CAS selection is deferred; calculus is outside current scope |
| E4 — Geometry | Geometric shape meaning, relationships, constraints and validation; not general canvas transforms, page flow or persistence | READY — owner-reviewed and approved baseline (§54) | Dynamic 2D production behavior and test/Android/PDF/print evidence remain open; 3D pre-launch work is architectural foundation only, not an operational 3D editor |
| E5 — Chemistry | Chemical formulas/equations, reactants/products, coefficients, notation and domain validation; not generic text rendering, asset lifecycle, pagination or output composition | CLOSED — functional/specification audit only (§54; controlling redesign in §8.0 and closure in §8.14.9) | C1–C4 and F1–F4 are the current approved release-one design; legacy C1–C6 material is historical where superseded. Implementation, curriculum coverage, technology evaluation, executable tests, CI, device/PDF/print and production acceptance remain open |
| E6 — Assets | Asset identity, AssetId, metadata, references, integrity and asset lifecycle; not durable database/storage implementation or whole-document admission | CLOSED — functional/specification audit only (§54; controlling approved allocation and closure in §9.11) | Production AssetId registry/lifecycle, path-based migration, managed import, retention/deletion, backup/restore integrity, executable tests and runtime acceptance remain open. The audit summary records production as still path-based in the inspected source |
| E7 — Exam & Question | Exam/question semantics, identity, groups/segments, ordering and grade association; not whole-document acceptance, pagination, text shaping or persistence | CLOSED — by explicit owner decision (§55) | Typed production implementation, integration, executable tests, CI and Android/device/PDF/print acceptance remain separate open gates |

**Status interpretation:** E1–E4 READY means their reviewed specification baselines are accepted and preserved. E5–E7 CLOSED means their functional/specification audits are closed. Neither label establishes production implementation, conformance, executed tests, CI success, device behavior, PDF/print fidelity, or production acceptance.

The current engine status authority is functional-register §54, supplemented by the explicit E7 closure in §55. Earlier status labels inside individual engine sections that conflict with these later controlling reconciliations are historical snapshots, not grounds to reopen the accepted baselines.

### 2.2 Shared-system ownership and maturity crosswalk

| Shared system | V5 responsibility | Functional audit disposition | Current technical/system state |
|---|---|---|---|
| Document Core | Document envelope/state, document/page identity and canonical graph integrity; coordinates validation and is the sole final candidate admission authority | Six-round bounded audit/planning deliverable complete | OPEN / NOT CLOSED technically; L1 and L2 NOT MET; L3 not assessable as approved scope; C-L2-A…E remain open; OER-DC-01…13 prepared but not issued |
| Command & History | Logical mutation lifecycle, command execution, Undo/Redo, history semantics and operation coordination; does not own final admission or durable document commit | Functional audit CLOSED at G6 Round 17 | Production implementation/conformance not established; PHASE HOLD; IG-01…IG-08 remain open; Core prerequisite and separate owner authorization remain |
| Persistence | Durable document state, exact accepted-candidate commit, revision/CAS, storage transactions, backup and recovery; owns outer backup container/package assembly | G6 formal review CLOSED for audit purposes | Production conformance not established; executed acceptance evidence not provided/run; P-01…P-09 and S-01…S-08 plus technical obligations remain; whole-document retention/purge policy undefined |
| Page Flow | Cross-engine measurement aggregation and derived pagination, fragmentation, continuation, overflow and reflow | Five-round bounded functional audit CLOSED; 9/9 bounded closure conditions passed | L1 PARTIAL; L2 NOT MET; L3 not assessable; production conformance not established; PF-CF-01…09 open; PF-E6 conditional/provisional |
| PDF & Print | Output composition, renderer/resources, artifact lifecycle, print/share hand-off and output fidelity | Five-round bounded functional audit CLOSED | L1 PARTIAL; L2 NOT MET; L3 not assessable; NOT READY / NOT ACCEPTED; stable snapshot binding, upstream matching, managed assets, renderer/artifact/print lifecycle and measurable acceptance remain open |

**Status interpretation:** the word CLOSED in the audit column means the bounded audit question was adjudicated and its remaining obligations were assigned. It does not mean that the system is technically closed, implemented, production-conformant, or accepted. The controlling shared-system status is §18.1 of the functional register.

## 3. Cross-boundary contracts and dependency relationships

### 3.1 Canonical document mutation and persistence

The architecture and functional register establish the following responsibility boundaries:

1. E1–E7 own their respective domain rules and validate their own semantic contributions.
2. Command & History coordinates the logical mutation/operation lifecycle.
3. Document Core evaluates the whole candidate and alone admits or rejects the complete candidate.
4. Persistence commits the exact Core-admitted candidate and owns durable revision/storage outcomes.
5. Command & History separately manages applicable session History and the durable post-commit History Publication obligations.

No engine or presentation feature may bypass Document Core admission or write directly to Persistence as a competing canonical-state path.

### 3.2 History ordering — apparent difference reconciled, not a defect

V5 §7 describes the accepted command/session-history step after Core acceptance. V5 §12.3, subsection 7, separately defines durable History Publication as a post-commit obligation tied to the exact committed DocumentRevision, and explicitly states that it does not replace or redefine the session-scoped History commitment described in §§7 and 13.

The functional register's owner-approved post-commit policy and §18.3 use the same distinction: successful durable Persistence commit is not undone by a later History Publication failure; the publication remains pending and is retried/recovered idempotently; reads remain available while new mutations and Undo/Redo are suspended during the pending interval.

**Finding:** the initial apparent ordering difference is resolved by two distinct History responsibilities (session-scoped command/history commitment versus durable post-commit History Publication). It is not a demonstrated contradiction between V5 and the functional register, and no correction to V5 is indicated by this finding.

### 3.3 Page Flow and output

Page Flow consumes a stable Document Core-accepted source and derives pagination/reflow. E7, E2 and E1 are its principal contributors; E3/E4/E5 provide conditional content-extent inputs, and E6 may provide conditional resource information. Page Flow does not acquire the semantic ownership of those engines.

PDF & Print composes output from one stable Core-accepted snapshot and matching Page Flow, engine and E6 resource projections. An unsaved but Core-accepted candidate may be used where the applicable contract permits; output success is not save success. The audit register explicitly does not define a direct Persistence-to-Page Flow authority edge.

### 3.4 Asset and backup/restore boundaries

- E6 owns AssetId, asset-domain manifest content, metadata, bytes, references, integrity and asset lifecycle.
- Persistence owns durable storage, the outer technical backup container/version and physical package assembly/extraction.
- Command & History coordinates the operation lifecycle.
- Document Core alone admits or rejects the reconstructed candidate.
- Other engines validate their own domain-specific payloads.

Backup/Restore is a cross-system workflow, not an additional shared system. Cross-store staging, promotion, compensation and crash/indeterminate recovery remain technical carry-forward obligations.

### 3.5 Presentation foundations and features

Home, Exam Management, Editor and Settings are feature boundaries. Settings owns preference interaction, not theme implementation or preference storage. Central Design & Theme and Responsive & Adaptive Layout are shared Presentation responsibilities. Responsive viewport policy must not redefine document geometry or Page Flow; application theme changes must not alter document content, exam-template geometry or PDF semantics.

The functional audit register is centered on E1–E7 and the five shared systems. It is not a separate functional closure record for all four product features or the two shared Presentation Foundations; their detailed feature/UI acceptance inputs must be sourced from the relevant supporting specifications when those become necessary.

## 4. Capability state and evidence classification

The four labels below are used carefully and only for the dimension supported by the source:

- **Specification baseline ready/closed:** the functional specification or bounded audit has reached its recorded owner-reviewed/closed state.
- **Partial:** the controlling technical disposition explicitly says PARTIAL (currently Page Flow and PDF & Print L1).
- **Open / not met:** the controlling technical register explicitly records an unmet gate or open carry-forward.
- **Unproven / not established:** the required implementation, executed test, runtime, CI, device, PDF or print evidence is absent, not run, or not established.

A capability is not classified as implemented merely because its requirement, contract, acceptance test, PoC plan or audit entry exists. A written test is not an executed test. A branch-specific CI result is not current integrated production evidence. A source observation is limited to the source/version inspected.

### 4.1 Evidence boundaries

The functional register separates:
- repository/source observations;
- engineering assessment and proposed classification;
- owner-approved decisions;
- authored test specifications;
- executed tests and exact CI runs;
- manual/physical-device verification;
- PDF/print/output acceptance.

Round 49 (§57) further preserves branch/commit-specific evidence pins and explicitly prevents promotion of branch CI, PoC results or artifacts into current-branch integration or physical acceptance. V5's repository mapping is anchored to its stated baseline commit and its Appendix H states that source inspection was selective, not an exhaustive review of every file and call path. No current code inspection was performed as part of this Phase B reference analysis.

### 4.2 Material current gaps and open decisions

The controlling register identifies, among other items:
- E2: numeric text/PDF comparison tolerances and editor/PDF technology selection remain evidence-gated; the approved comparison method and PoC requirements are not proof of execution.
- E3: CAS selection is deferred; integrated editor/model, matrix, rendering, offline, recovery and PDF evidence remain open.
- E4: production dynamic-2D behavior and its numerical, integration and output evidence remain open; operational 3D is not part of the pre-launch commitment.
- E5: curriculum coverage, technology evaluation, implementation and execution/acceptance evidence remain open despite specification-audit closure.
- E6: production AssetId registry/lifecycle, migration from path-based implementation, managed import, retention/deletion and backup/restore integrity remain open.
- E7: production implementation, integration and execution/acceptance evidence remain open.
- Document Core: technical L1/L2 closure, candidate-bound admission proof, no-bypass evidence and owner acceptance remain open.
- Command & History: PHASE HOLD and IG-01…IG-08 remain open.
- Persistence: production conformance, commit/reconciliation/recovery and backup/restore evidence remain open; whole-document retention/purge requires an explicit owner decision.
- Page Flow: PF-CF-01…09 remain open and PF-E6 remains conditional/provisional.
- PDF & Print: stable snapshot binding, matching projections/resources, renderer/artifact lifecycle and measurable output/platform/print acceptance remain open.

The consolidated shared-system carry-forward register CF-01…CF-12 in §18.6 is the current cross-system summary of these obligations and their owners/gates. It does not itself issue OERs, freeze interfaces/schemas, create implementation tasks or authorize execution.

## 5. Historical wording and supersession handling

The following apparent status conflicts inside the functional register are resolved by its own later controlling reconciliations and are not active contradictions:

- Earlier E1–E4 preliminary/proposed/open labels are superseded for current status by §54: E1–E4 READY.
- Earlier E7 OPEN/DRAFT wording is superseded by the explicit owner closure in §55.
- E5 legacy C1–C6 and older audit-closure snapshots are historical where they conflict with the owner-approved C1–C4/F1–F4 redesign in §8.0 and the controlling specification closure in §8.14.9.
- E6's first-pass L1/L2/L3 proposal in §9.6 is superseded by the owner-approved allocation and closure in §9.11.
- The five shared-system current dispositions are controlled by §18.1, not by earlier interim snapshots.

V5's internal pending-approval wording is treated as historical solely because of the user's explicit direction. V5 remains unchanged.

## 6. Supporting sources required for later detail

The two governing references are sufficient to establish the architecture/functional ownership crosswalk and current audit maturity at the level required for Phase B. The following specialist sources are identified for later targeted use where a downstream stage needs their finer-grained material; their contents are not silently inferred from their filenames:

- PHASE-2_THREE_LEVEL_AND_CROSS_BOUNDARY_AUDIT_PLAN.md — detailed L1/L2/L3 allocation, cross-boundary audit outcomes and allocation traceability.
- PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md — edge-by-edge ownership/dependency traceability and acceptance crosswalk.
- PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md and the Document Core adjudication records — detailed Core criteria, evidence gates and technical closure boundaries.
- PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md — Command & History system-specific obligations and evidence.
- PHASE-2_PERSISTENCE_AUDIT_EXECUTION_PLAN.md — Persistence-specific obligations and evidence.
- PHASE-2_PAGE_FLOW_AUDIT_EXECUTION_PLAN.md — Page Flow-specific obligations and evidence.
- PHASE-2_PDF_PRINT_AUDIT_EXECUTION_PLAN.md — PDF & Print-specific obligations and evidence.
- UPDATED_PHASE_2_ENGINE_MAP_RESEARCH.md — E6 source-level reconciliation behind the path-based implementation observation.
- PHASE-2_TEXT_ENGINE_RESEARCH.md and PHASE-2_TEXT_ENGINE_RTL_PDF_SHAPING_RESEARCH.md — E2 technology/RTL/PDF research evidence.

These are supporting sources within their stated scope; they do not become parallel architectural authorities to V5. They should be retrieved only when the next stage requires their specific evidence or contract detail.

## 7. Phase B findings and gate assessment

### 7.1 Findings

1. V5's architectural counts, layers, features, engine/system split and core ownership boundaries align with the functional register's owner-approved classification.
2. The functional register's latest controlling status sections distinguish specification/audit closure from technical implementation and production acceptance consistently.
3. The apparent History ordering difference is resolved by V5's explicit separation of session-scoped History commitment and durable post-commit History Publication, corroborated by the owner-approved functional-register policy.
4. Historical status wording within the functional register is superseded by its later controlling status sections as identified above.
5. No specific substantive V5 architectural decision requiring correction was established by this bounded Phase B cross-reference. This is not a claim that every implementation or technical contract has been verified.
6. The material open items are explicitly assigned to their architectural owners and remain visible as evidence, design, integration or owner-decision carry-forwards.

### 7.2 Phase B gate

**Disposition: COMPLETE — PASS WITH DOCUMENTED OPEN CARRY-FORWARDS.**

The two governing references have been identified and their relevant architecture, ownership, functional maturity, dependency and evidence boundaries have been cross-referenced. The key status differences and the investigated History sequencing ambiguity are classified; no unresolved contradiction requiring an immediate V5 correction was found in this analysis scope.

The open technical/design/evidence items listed above do not prevent completion of this reference-analysis stage because they are explicitly classified and assigned. They remain constraints for later preparation stages and must not be represented as completed capabilities.

**Phase C is not started and remains blocked pending the user's review and explicit approval of this Phase B output.**

## 8. Scope and change-control record

- V5 was not modified.
- The functional audit register was not modified.
- The approved preparation methodology was not modified.
- Only this Phase B analysis artifact and the preparation progress log are intended to be written on docs/roadmap-preparation-package.
- No roadmap was built; no final phase distribution or Phase 4 approval was produced.
- No code, tests, CI, build, APK, device, merge, or base-branch change was performed.
