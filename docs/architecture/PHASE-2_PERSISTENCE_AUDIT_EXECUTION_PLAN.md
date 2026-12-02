# PHASE 2 — Persistence Audit Execution Plan

> **Document class:** Approved audit-planning document; audit-only  
> **Plan version:** 1.2  
> **Approval status:** APPROVED  
> **Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
> **Branch:** `phase-2-engine-map`  
> **Reference register:** `docs/architecture/PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md`  
> **Audit status at approval:** G0 — NOT STARTED  
> **Approval date:** 2026-12-02

> **Current audit status (2026-12-02): G6 — CLOSED FOR AUDIT PURPOSES ONLY (Round 3 complete).** G0–G5 are closed for audit purposes under their respective scope limits. G2's authoritative user-approved closure is recorded in §19.14 and the canonical G2 closure record; earlier non-closure wording in §§19.7–19.13 is historical and superseded. G6's nine formal criteria have passed within the declared evidence boundaries, following the cross-register review in §36. This closes the Persistence audit's formal review gate only. Critical production integration, implementation conformance and executed acceptance evidence remain open and are not represented as complete. The whole-document retention/purge policy remains an explicitly undefined Project Owner decision; it is not inferred from the E6 asset trash policy and must be resolved before implementing document-level retention/purge behavior.
>
> **Current implementation disposition:** Production conformance is **NOT ESTABLISHED**. Material implementation gaps remain open across P-01–P-09 (P-03 and P-06 are partial; the remaining families are not demonstrated). G3 closure closes the audit gate only; it does not close Persistence, establish implementation readiness, close Document Core, or authorize design or implementation.
>
> **Current work boundary:** Do not reopen G3 or repeat its completed assessment. Preserve its findings as carry-forward items for the consolidated roadmap after the remaining shared-system audits. No application code, database, schema, tests, CI, build, APK, device, PDF, or print work is authorized by this status update.

## 1. Purpose and intended outcome

This plan governs an independent functional audit of Persistence. Its purpose is not merely to inspect SQLite or confirm that saving currently works. It must establish what Persistence currently contains and does, what responsibilities and obligations apply to it, what is missing or deficient, and where its boundaries lie relative to Document Core, Command & History, the engines, Page Flow, and the Assets system.

The governing question is: **what do we have, and what are we responsible for?** The audit is an evidence-based assessment of the current project state and its already-established obligations—not a design or construction exercise.

The audit must produce evidence-based answers to these questions:

- Which state is Persistence authorized to store?
- How does it prove that the persisted data is exactly the candidate accepted by Document Core?
- How are document identity, Revision, and concurrency handled?
- How is data integrity maintained across failed saves and restores?
- How are database, document, and engine-payload versions evolved?
- How are assets, pages, elements, and cross-system relationships preserved?
- Can a persisted document be restored without unintended loss or mutation?
- How does Persistence integrate with Command & History, Page Flow, PDF & Print, and E1–E7?

**Target outcome:**  
`AUDIT SUFFICIENT TO ACCOUNT FOR PERSISTENCE — STOP EXPANDING THE AUDIT`

This outcome is an audit-readiness decision only. It does not mean Persistence has been implemented, operationally verified, or authorized for implementation.

### Audit mandate — inspect and account, do not design or build

The sole purpose of this work is to discover, classify, and report:

- What is already present in the repository and authoritative project records.
- What currently works or is evidenced, what is partial, missing, unverified, or blocked.
- What responsibilities and obligations have already been assigned to Persistence by approved architecture decisions, requirements, and system boundaries.
- What obligations are not currently met, cannot be evidenced, or have no clear owner.
- What dependencies and owner decisions remain unresolved.

The audit must **not** create, design, negotiate, freeze, or implement new APIs, schemas, interfaces, technical contracts, transaction protocols, recovery mechanisms, or implementation plans. It must not turn a discovered gap into a newly invented requirement. Where an obligation is unclear or absent from authoritative records, record it as an ambiguity, gap, or owner decision required—not as an approved contract.

Existing contracts and requirements may be located, quoted, compared, and assessed as evidence. Audit registers may summarize findings and obligations, but they are not new engineering contracts. No design, contract definition, construction, or implementation may begin after completing the Persistence audit alone. These activities are deferred until the audits of **all five shared systems** are complete: Document Core / Schema, Command & History, Persistence, Export / Print, and Test Infrastructure. Completion of all five audits is a prerequisite—not automatic permission. Design, contract definition, construction, and implementation still require a separate explicit project-owner authorization after the five-system audit set is complete.

## 2. Non-negotiable boundaries and authority

### 2.1 Document Core

- Document Core is the authority that accepts or rejects a candidate.
- Persistence does not decide semantic validity of document content.
- Persistence must not independently invent document or page identity where that identity belongs to Core.
- Persistence must establish that the data it stores corresponds to the accepted candidate.
- Persistence must not silently transform an accepted candidate into a materially different state while storing it.

### 2.2 Command & History

- Command & History coordinates the operation lifecycle.
- Persistence owns durable storage, persistence-level Revision/concurrency behavior, storage transactions, and recovery from indeterminate persistence outcomes.
- Persistence does not publish Undo/Redo history records or define reversal semantics.
- A save request is not proof that an operation has been durably committed.
- History publication/cursor movement must respect the outcome boundary established by the approved Command & History audit.

### 2.3 Engines and other shared systems

| Party | Responsibility in relation to Persistence |
|---|---|
| E1–E7 | Define the semantic data owned by each engine and its persistence/restore requirements |
| E6 Assets | Asset identity, bytes, metadata, references, and lifecycle |
| Page Flow | Durable page state and ordering; distinction between canonical content and derived layout |
| PDF & Print | Define the document state consumed to produce output |
| Document Core | Document structure, identity, and candidate-acceptance decision |
| Command & History | Operation coordination and change history |

A storage location does not confer domain ownership. Persistence must not absorb another system's responsibility merely because that system's data is stored through Persistence.

### 2.4 Execution prohibition

This plan authorizes audit planning and, after approval, evidence inspection only. It does not authorize:

- Creating or designing APIs, schemas, interfaces, technical contracts, or contract freezes.
- Database or document-file modification.
- Migrations or refactoring.
- Implementation of new transaction or recovery mechanisms.
- Running tests, CI, builds, or APK workflows.
- Device, PDF, or print testing.
- Finalizing a storage design before dependency review and explicit project-owner approval.

## 3. Audit scope

### In scope

- Discovery of all read, write, delete, restore, and import routes.
- Data ownership and storage responsibility for each data category.
- Accepted-candidate and durable-commit boundaries.
- Revision, concurrency, and compare-and-swap (CAS).
- SQLite transactions and atomicity as currently implemented and as required.
- Document serialization and reconstruction.
- Database, document, and engine-payload versioning.
- Legacy-document compatibility.
- Backup, restore, and legacy import.
- Asset integrity and consistency with document references.
- Delete, duplicate, import, and replacement behavior.
- Failure recovery and indeterminate outcomes.
- Integration with shared systems and engines.
- Evidence needed to establish the current state and to identify whether existing obligations are met.

### Out of scope

- Implementing or repairing Persistence.
- Final API or JSON/SQLite schema design.
- Implementing Document Core.
- Re-auditing Command & History.
- Repeating individual E1–E7 investigations.
- Adopting new backup or retention policy without an owner decision.
- Operational performance measurement on a device before explicit authorization.

## 4. Audit control model

The audit consists of seven sequential gates. A gate cannot be skipped because a possible implementation solution has been identified. An unresolved question must not be converted into an implicit decision.

| Gate | Name | Purpose |
|---|---|---|
| G0 | Baseline & Audit Control | Fix the reference baseline and inventory authoritative sources |
| G1 | Storage Route Discovery | Discover all persistence read/write/delete/import/restore routes |
| G2 | Ownership & Architecture | Establish data ownership and authority boundaries |
| G3 | Existing Obligations & Failure Semantics | Audit existing save, atomicity, Revision, and recovery behavior against approved requirements and observed implementation |
| G4 | Serialization, Schema & Lifecycle Coverage | Examine serialization, upgrades, compatibility, and lifecycle coverage |
| G5 | Cross-System Integration & Feasibility | Examine integration with Core, Command & History, E6, Page Flow, engines, and output |
| G6 | Formal Closure Review | Apply formal audit-closure criteria |

## 5. Gate procedures

### G0 — Baseline & Audit Control

**Objective:** Ensure all evidence is tied to a specific repository revision.

Required work:

- Record repository, branch, and commit SHA.
- Identify the code baseline separately from the documentation baseline.
- Inventory Persistence source files.
- Inventory data models and serialization code.
- Inventory backup, restore, and import code.
- Inventory database and compatibility tests without executing them.
- Inventory relevant Document Core, Command & History, E6, and Page Flow records.
- Create an evidence ledger for every finding.

Required outputs:

- Baseline Record.
- Source Inventory.
- Test Inventory.
- Contract Inventory.
- Evidence Ledger.
- Unknowns Register.

**Exit criterion:** Every relevant source is identified and tied to the baseline, or explicitly marked `Unverified` with the search boundary recorded. G1 must not begin before G0 is formally closed.

### G1 — Storage Route Discovery

**Objective:** Establish what the current baseline actually does before judging what it should do.

Route families to inspect:

| Route family | Trace requirements |
|---|---|
| Create | New-document creation and first durable save |
| Open / Load | Read path and document reconstruction |
| Edit / Save | Candidate creation and subsequent persistence |
| Delete | Document deletion and related side effects |
| Duplicate / Copy | Copy behavior and identity assignment |
| Page Operations | Page add, delete, reorder, and persistence |
| Import | External document/data import |
| Backup / Restore | Backup creation and restoration |
| Legacy Migration | Conversion of older stored data |
| Assets | Asset bytes, metadata, references, and recovery |
| PDF Project | Persistence of project data associated with PDF input |
| Recovery | Recovery after failure or interruption |

Trace call chains, not merely occurrences of methods named `save()`, `insert()`, or similar.

For each route, record:

- Entry point.
- Data source.
- Document identity.
- Candidate construction path.
- Whether Document Core is involved.
- Whether Command & History is involved.
- Durable write point.
- Success behavior.
- Failure behavior.
- Effects on assets and related data.

**Exit criterion:** All material route families are documented, or undiscovered routes are explicitly identified with the search limits and evidence gaps recorded.

### G2 — Ownership & Architecture

**Objective:** Establish responsibility boundaries and prevent authority overlap.

#### A. Document ownership

Determine who owns:

- Document ID.
- Page ID.
- Revision.
- Document schema version.
- Database version.
- Engine-payload version.

#### B. Data ownership

For every field or data group, determine:

- Who defines its meaning?
- Who validates its semantics?
- Who owns changes to it?
- Who serializes it?
- Who restores it?
- Who determines its fate when a document is deleted?

#### C. Save authority

Keep these states distinct:

1. Candidate created by a product component or engine.
2. Candidate accepted by Document Core.
3. Candidate durably persisted by Persistence.
4. Operation outcome published to Command & History.

These states are not interchangeable.

#### D. Derived data

Classify data as:

- `Canonical / Persisted`
- `Derived / Recomputable`
- `Transient / Session-only`
- `External Asset`

Derived output must not silently become a source of truth without a documented justification and decision by its owner.

**Exit criterion:** No essential responsibility is ownerless; no authority is ambiguously shared; and no material ownership contradiction remains unresolved.

### G3 — Existing Obligations & Failure Semantics

**Objective:** Determine what save, atomicity, Revision, concurrency, and recovery obligations already exist in approved requirements and architecture decisions, then compare them with source evidence. Do not design or author a new Persistence contract, API, protocol, or target behavior. If the project has not defined an expected behavior, record that absence or ambiguity and identify who must decide it; do not fill the gap by invention.

#### G3 Round 1 — Historical working draft (superseded by formal G3 closure)

**Historical status at the time of this entry:** WORKING DRAFT — NOT APPROVED. This was the initial Round-1 working state only; it is retained as historical audit history and is not the current G3 status.

**Superseding disposition (2026-12-02):** G3 was subsequently completed through Rounds 1–5 and formally closed in §20 (G3 Round 5 — P-01–P-09 coverage, dependency and formal closure review). The Round-5 closure record is authoritative for the final G3 disposition. This historical draft is not an open approval item and must not be read as contradicting or reopening G3.

**Purpose of this round:** Establish the existing obligation set and identify the authoritative sources that will be used in the G3 assessment. This round does not assess production conformance, declare any P-01–P-09 finding, or create a new Persistence contract.

**Authority rule:** Existing approved project decisions and requirements define obligations. Source code and tests are evidence of implementation or intended coverage, not authority to invent requirements. Where approved sources do not define expected behavior, record an ambiguity and its decision owner. Static inspection does not establish runtime behavior; tests are not to be executed under the current audit authorization.

**Source register (initial; completeness to be confirmed during G3):**

| Source class | Use in G3 | Authority / limitation |
|---|---|---|
| Approved Persistence audit plan, especially §§2, 5 (G3), 6 and 19.14 | Scope, P-01–P-09, required scenarios, boundaries, and carry-forward obligations | Governing audit plan; not a new implementation contract |
| Approved Document Core admission authority decision (DC-ADM-001) | Core admission vs durable commit; accepted-candidate and expected-version obligations | Authoritative for the recorded Core/Persistence boundary; does not specify an unapproved mechanism |
| Approved ownership/architecture closure record and shared-system integration edge ledger | Ownership, Revision/CAS, recovery, E6 and Command & History boundaries | Architecture/ownership evidence; does not prove production conformance |
| Approved identity/relationship and other relevant system decisions | Identity, restore/copy, and cross-system obligations where they directly affect G3 | Use only the specific approved decision; unresolved details remain open |
| Persistence production source at the recorded code baseline | Observed save, transaction, Revision, retry, recovery, asset and lifecycle behavior | Implementation evidence only; static inspection cannot prove runtime outcomes |
| Existing test source and CI records | Identify assertions and evidence gaps for required scenarios | Source/record inspection only; no tests, CI, builds, APKs, or device operations run |
| Prior G0–G2 inventories and findings | Baseline, route map, ownership decisions, and explicit carry-forwards | Reuse with their recorded scope and limitations; do not treat as proof of G3 behavior |

**Initial obligation-to-authority map (source discovery remains open):**

| G3 family | Existing authoritative basis identified so far | Boundary / unresolved item |
|---|---|---|
| P-01 Accepted Candidate | DC-ADM-001 §§1–4: Core is final accept/reject authority; Persistence stores only the exact candidate bound to valid admission; producer paths include create, edit, legacy import and backup restore. | Detailed admission/receipt API and verification mechanism are explicitly unresolved. |
| P-02 Revision & CAS | DC-ADM-001 §§1, 3; approved ownership/architecture records assign durable Revision/concurrency to Persistence and expected-version binding to Core. | Exact Revision model and concurrency mechanism are not selected; assess only existing obligation and evidence. |
| P-03 Atomic Commit | DC-ADM-001 §§1, 3 assigns durable transaction/storage integrity to Persistence and requires race-preventing commit semantics for candidate binding. | Exact transaction boundary/mechanism is not selected; asset/document cross-store atomicity is not presumed. |
| P-04 Commit Outcome | Approved boundary records separate Core admission, Persistence durable commit, and Command & History operation/history publication. | Detailed success/failure/indeterminate result contract and acknowledgement/reconciliation behavior require source discovery; do not invent. |
| P-05 Idempotency | Approved identity/relationship decision §14.1 approves explicit restore conflict outcomes and retry-safe identity remapping as a policy boundary; the Persistence plan lists duplicate-effect scenarios. | Operation-key representation, deduplication mechanism, and behavior for other retries are not established by this source alone. |
| P-06 Serialization Integrity | DC-ADM-001 §§1, 3 requires exact admitted candidate/version to match committed data; approved identity/relationship decisions establish identity/reference preservation obligations for relevant lifecycle paths. | Serialization format, canonicalization/fingerprint and round-trip proof must be located in approved sources; no mechanism is selected here. |
| P-07 Recovery | Approved ownership/architecture closure and integration ledger assign Persistence durable storage/recovery responsibility; Persistence plan §5 G3 names failure/interruption scenarios. | Recovery policy/mechanism and runtime recoverability remain to be evidenced or recorded as unresolved. |
| P-08 Asset Consistency | Approved G2 closure addendum §19.14.2 assigns AssetId/bytes/metadata/reference lifecycle to E6, document graph/reference admission to Core, and durable document storage/recovery to Persistence. | Cross-store finalization, compensation, missing/corrupt asset handling and recovery remain implementation-evidence obligations; no single-system atomicity is assumed. |
| P-09 Delete & Lifecycle | Approved identity/relationship decision §14.1 records same-ID restore outcomes, copy identity remapping, semantic deletion boundaries, and distinct restore/replace-content semantics. | Retention duration/purge policy and unresolved lifecycle details are not settled by the identity decision; identify their owner rather than infer a policy. |

The map records only the authoritative basis located so far. The full source inventory, exact file/section citations for each obligation, and any additional approved requirements must be verified before Round 1 is considered complete. The companion identity/relationship record is used only for the items explicitly marked owner-approved; its remaining proposals are not treated as decisions.

**Round-1 source verification addendum (2026-12-02):** The following exact companion sources were fetched from this branch and their authority/status checked. This corrects the preliminary map above where it described an item as unresolved without distinguishing design approval from implementation proof.

| G3 family | Verified authoritative source / exact scope | Corrected interpretation |
|---|---|---|
| P-01 Accepted Candidate | `docs/architecture/PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md` (DC-ADM-001) §§1–4; `docs/architecture/DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md` §§2, 4–7, 9–10; source status: owner-approved architectural principle and owner-approved engineering design baseline, respectively. | Exact-candidate admission and producer-path coverage are approved at design level. Concrete API/receipt representation and production enforcement remain unverified. |
| P-02 Revision & CAS | `DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md`, “Owner-approved design decisions — DAC-DC-001,” OPEN-DAC-02 / “Persisted revision and compare-and-swap”; also §9.2. | Persistence-owned `DocumentRevision = (generationId, sequence)` and atomic expected-revision comparison are resolved at design level. Schema and implementation evidence remain pending; do not describe the revision model itself as undecided. |
| P-03 Atomic Commit | DC-ADM-001 §§1, 3, 6–7; `DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md` §§9.1–9.3 and DAC-05 under §14 / Round 1 approval. | Durable commit and exact-candidate/race prevention are approved obligations; detailed transaction and cross-store implementation/evidence remain open. E6 staging/verification/promotion and reference-aware recovery are approved policy direction, not proof of cross-store atomicity. |
| P-04 Commit Outcome | `DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md` §§9.3, 12; `PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md` §§2, 3.2 and 7. | Commit outcome is separate from admission; the design identifies committed, definitive non-commit, revision conflict and indeterminate outcomes. Runtime reconciliation and Command & History publication remain unverified. |
| P-05 Idempotency | `DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md` §§3, 8, 10–11 (owner-approved design baseline); `DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md` §§9.3, 12 and DAC-04 under §14 / Round 1 approval. | Restore/copy identity policy and same-operation receipt reconciliation are design-level sources. General retry/deduplication implementation and evidence remain open; do not infer a universal idempotency mechanism. |
| P-06 Serialization Integrity | DC-ADM-001 §§1, 3; `DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md` §§5.1, 9.2 and owner-approved OPEN-DAC-01 decision. | Versioned `exam-document-c14n-v1`, RFC 8785 canonical JSON and SHA-256 over trusted canonical UTF-8 bytes are approved at design level. Serialization/round-trip and exact committed-snapshot evidence remain unverified. |
| P-07 Recovery | `DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md` §§9.3, 12 and DAC-05 under §14 / Round 1 approval; G2 closure record §§3.2–3.4. | Recovery obligations and policy direction are documented; actual crash/restart recovery and execution evidence remain open. |
| P-08 Asset Consistency | G2 closure record §§3.2, 3.4; Persistence plan §19.14.2; `DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md` DAC-05 under §14 / Round 1 approval. | Ownership is resolved: E6 owns assets/lifecycle, Core admission/reference integrity, Persistence durable document storage/recovery. Cross-store consistency, compensation and recovery remain implementation evidence, not a new owner decision. |
| P-09 Delete & Lifecycle | `DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md` §§3, 8, 10–11; Persistence plan §19.14.2. | Restore/copy/replace identity boundaries are approved at design level. Retention/purge policy and other lifecycle details not stated in these sources remain unresolved and must not be inferred. |

**Source-authority boundary:** DAC-DC-001 is explicitly an owner-approved engineering baseline for design only; DIR-DC-001 is an owner-approved design baseline, not implementation evidence. DC-ADM-001 remains an approved architectural principle. The G2 closure record is authoritative for ownership closure only. None of these documents establishes production conformance or authorizes implementation, tests, CI, builds, APKs, or device operations. Round 1 remains open until the remaining approved source inventory and baseline-specific evidence references are accounted for.

**Round-1 work record:**
- G3 scope and nine audit families are taken from the approved plan above.
- G2 closure is limited to ownership/architecture. Its recorded implementation gaps remain evidence obligations for G3 and later gates; they are not treated as repaired.
- An initial obligation-to-authority map for P-01–P-09 is now recorded above. Exact source-section citations, baseline-specific source links, and any additional approved obligations remain to be verified; implementation evidence is deferred to the subsequent P-01–P-09 rounds.
- No P-01–P-09 conformance conclusion is made in this round.

**Round-1 disposition:** SOURCE REGISTER STARTED — NOT COMPLETE. Continue only by mapping each existing obligation to its authoritative decision/source and then to observable implementation evidence. Keep unresolved or unsupported expectations explicitly unapproved.

**Change boundary:** Documentation-only working draft. No application code, database, schema, assets, tests, CI, builds, APK workflows, or device operations were changed or executed.

Nine audit families:

| ID | Area | Governing question |
|---|---|---|
| P-01 | Accepted Candidate | How is it proven that Persistence stores exactly the candidate accepted by Core? |
| P-02 | Revision & CAS | How is an older version prevented from overwriting a newer one? |
| P-03 | Atomic Commit | What are the atomicity boundaries of a document save? |
| P-04 | Commit Outcome | How are success, failure, and indeterminate outcomes distinguished? |
| P-05 | Idempotency | How are duplicate effects prevented when an operation is retried? |
| P-06 | Serialization Integrity | How is integrity across serialization and reconstruction established? |
| P-07 | Recovery | How is a trustworthy state recovered after interruption or failure? |
| P-08 | Asset Consistency | How are references to incomplete or missing assets prevented? |
| P-09 | Delete & Lifecycle | How are delete, copy, replacement, and retention handled? |

Required failure scenarios:

- Failure before a transaction begins.
- Failure during a write.
- Successful write with lost success acknowledgement.
- Re-submission of an operation already applied.
- Attempt to save an old Revision.
- Two concurrent save attempts.
- Application interruption while saving a document with assets.
- Asset write succeeds but document write fails.
- Document write succeeds but acknowledgement to the coordinating system fails.
- Backup restoration fails after only part of its contents has been restored.

**Exit criterion:** For every material scenario, the audit records the existing authoritative obligation (if one exists), the observed implementation/evidence, the difference between them, and the owner of any unresolved ambiguity. Do not create a new expected behavior where no approved obligation exists. Any critical unowned or unassessed gap remains a blocker to audit closure.

### G4 — Serialization, Schema & Lifecycle Coverage

**Objective:** Establish whether persistence coverage includes all project data and its lifecycle.

#### 4.1 Document serialization

Inspect:

- Field completeness.
- Identity stability.
- Relationship preservation.
- Page ordering.
- Element data preservation.
- Decimal precision.
- Optional fields.
- Unknown fields.

#### 4.2 Schema evolution

Keep these version domains separate:

- SQLite Database Version.
- Document Schema Version.
- Engine Payload Version.
- Canonicalization Version.
- Persistence Revision.

Inspect:

- Upgrade paths and migration ordering.
- Idempotency of upgrades.
- Rollback or recovery after a failed upgrade.
- Unsupported data.
- Future-version documents.
- Prevention of silent field/data loss.

#### 4.3 Backup & Restore

Inspect:

- Document identity on restore.
- Identity collision with an existing document.
- Replace-versus-copy policy.
- Restoration of all assets.
- Reference integrity.
- Partial restore behavior.
- Reporting of failed items.
- Retry behavior without duplicate effects.

#### 4.4 Legacy compatibility

Inspect:

- Supported legacy versions.
- Known legacy sources.
- Documented transformations.
- Missing-data handling without invented values.
- Unknown information without silent dropping.
- Isolation of corrupt or unsupported data according to an approved policy.

#### 4.5 Asset persistence

Inspect the shared responsibility between Persistence and E6 for:

- Asset ID.
- Asset metadata.
- Asset bytes.
- References.
- Staging.
- Promotion.
- Compensation.
- Recovery.
- Retention.
- Safe purge.

Neither Persistence nor E6 may unilaterally settle shared lifecycle policy.

#### 4.6 Delete, copy & replace

Inspect:

- Deleting a document without leaving broken references.
- Copying a document without unintended identity sharing.
- Replacing content without losing required assets.
- Preserving page/element relationships.
- Policy for older copies and retained data.

**Exit criterion:** Each data category has a clear save, restore, and compatibility policy, or a justified deferral with an owner and a later gate identified.

### G5 — Cross-System Integration & Feasibility

**Objective:** Establish that Persistence can integrate with other systems without taking over their authority.

| Relationship | Question to resolve |
|---|---|
| Persistence ↔ Document Core | What evidence binds the accepted candidate to the persisted data? |
| Persistence ↔ Command & History | When is an operation durably saved so its outcome may be published to History? |
| Persistence ↔ E6 | How are document data and asset files kept consistent? |
| Persistence ↔ E1 | Which page data is persisted and which is recalculated? |
| Persistence ↔ E2–E5 | How is engine-owned data persisted without Persistence interpreting its semantics? |
| Persistence ↔ E7 | How are question identity, relationships, and grades preserved? |
| Persistence ↔ Page Flow | How is page ordering persisted, and which layout results are derived? |
| Persistence ↔ PDF & Print | Which document state is consumed by export and print? |

Cross-system scenarios to inspect:

- Edit a question, Undo, save, and reopen.
- Move a question to another page, then reopen.
- Edit an image-dependent element, save, and reopen.
- Delete a document containing assets.
- Restore a document and its assets.
- Export PDF after an edit that has not been saved.
- Persistence fails after Core has accepted a candidate.

Do not fabricate a complete dependency matrix across every system and engine. Record relationships only where supported by actual evidence or an authoritative decision.

**Exit criterion:** Every critical dependency is supported by a document or source evidence, or recorded as unresolved with an owner and resolution path.

### G6 — Formal Closure Review

**Objective:** Apply audit-closure criteria rather than treating completion of searching as closure.

Proposed formal closure criteria:

| # | Closure criterion |
|---|---|
| 1 | Reference baseline and evidence sources are completely identified |
| 2 | Storage, read, delete, and restore routes are covered |
| 3 | Ownership and authority boundaries are defined without overlap |
| 4 | Save, Revision, and failure-outcome contracts are characterized |
| 5 | Serialization, upgrade, and compatibility boundaries are characterized |
| 6 | Asset integrity, restore, and deletion requirements are documented |
| 7 | Critical dependencies with other systems are documented |
| 8 | Every critical gap is described against an existing obligation, or explicitly recorded as an undefined obligation requiring an owner decision; no new contract is authored |
| 9 | Decision, evidence, dependency, and limitation registers are complete |

Closure rules:

- Every critical criterion must pass.
- Only non-critical matters may be deferred, with an owner and reason.
- Any unresolved critical gap prevents audit closure.
- The existence of code or a written test is not proof that the behavior works.
- Audit closure does not close L1/L2/L3 requirements or authorize implementation.

## 6. Requirement and gate traceability

Map existing `CS02-L1/L2/L3` requirements to the gates while preserving their original identifiers and official statuses. Do not invent successful statuses.

| Level | Existing obligation area | Primary audit gate | Evidence used to assess current state |
|---|---|---|---|
| L1 | Storage ownership and boundaries | G2 | Existing approved ownership decisions + Ownership Findings |
| L1 | Accepted candidate and save | G3 | Existing Core/Persistence requirements and source evidence; record contract gaps only |
| L1 | Revision and concurrency | G3 | Existing Revision/concurrency obligations and source evidence |
| L1 | Atomicity and recovery | G3 | Existing failure/recovery obligations and observed behavior |
| L1 | Asset boundaries | G2/G3 | Existing E6/Persistence decisions and evidence; unresolved boundary recorded |
| L2 | Route coverage | G1/G4 | Route Coverage Matrix |
| L2 | Serialization and restore | G4 | Round-trip Coverage |
| L2 | Compatibility and upgrades | G4 | Compatibility Matrix |
| L2 | System integration | G5 | Cross-System Scenarios |
| L3 | Durability and recovery | Later authorized verification | Fault/Recovery Results |
| L3 | Performance and storage limits | Later authorized verification | Measured Device Evidence |

A planning/audit gate does not permit any requirement to be marked `Verified` or `Met`. The traceability table is an assessment map, not a contract-generation task.

## 7. Decision register

Each existing decision or unresolved owner question must have a unique tracking ID, status, owner, and evidence. The register records decisions; it does not make new architectural decisions.

| ID | Decision to investigate |
|---|---|
| DEC-PERS-001 | Persistence data-responsibility boundaries |
| DEC-PERS-002 | Relationship between Revision and document identity |
| DEC-PERS-003 | Verification of the Core-accepted candidate |
| DEC-PERS-004 | Atomic commit boundaries |
| DEC-PERS-005 | Indeterminate commit and reconciliation policy |
| DEC-PERS-006 | Concurrency and conflicting writes |
| DEC-PERS-007 | Separation of database, document, and payload versions |
| DEC-PERS-008 | Legacy and unsupported-document policy |
| DEC-PERS-009 | Document and asset restoration |
| DEC-PERS-010 | Delete, copy, replacement, and retention |
| DEC-PERS-011 | Relationship with Command & History |
| DEC-PERS-012 | State consumed by PDF & Print |

Decision statuses must distinguish:

- Confirmed by existing decision.
- Evidence-confirmed current behavior.
- Proposed recommendation.
- Owner decision required.
- Blocked by dependency.
- Deferred.

A technically plausible implementation is not, by itself, an approved decision.

## 8. Evidence model and verification statuses

Evidence categories:

| Category | Evidence type | What it establishes |
|---|---|---|
| A | Approved Decision | A decision approved by the project owner |
| B | Source Evidence | Presence of a source-level path or behavior |
| C | Test Evidence | Existence and, separately, execution result of a test |
| D | Integration Evidence | Evidence of integration between systems |
| E | CI Evidence | Result of a specific CI run |
| F | Device Evidence | Observed behavior on a target device |
| G | Recovery/Fault Evidence | Observed recovery under specified failure conditions |

Every finding must record:

- Evidence ID.
- Source.
- Repository path or document section.
- Commit SHA.
- Relevant symbol or section.
- What the evidence proves.
- What it does not prove.
- Confidence level.
- Related requirements.

Example: `ConflictAlgorithm.replace` is evidence of a replacement strategy on key conflict. It does not prove Revision control or prevention of lost updates.

Keep the evidence categories distinct. Do not treat a source declaration, test definition, CI result, device observation, and recovery result as interchangeable.

## 9. Audit round tracking

After every round, update a single tracking record:

| Field | Required content |
|---|---|
| Round ID | Round number |
| Gate | Current gate |
| Question | Question addressed |
| Scope | Files and routes inspected |
| Evidence | New evidence |
| Findings | Findings |
| Decisions | Decisions resolved |
| Blockers | Blocking issues |
| Unknowns | Unverified matters |
| Gate Status | Current gate status |
| Next Action | One specific next step |

Do not move to a new subject until the current question's result is recorded and its completion status is explicit.

## 10. Stop, defer, and escalate rules

**Continue investigation when:**

- Routes remain uninspected.
- Two authoritative documents conflict.
- Source evidence has not been mapped to requirements.
- An architectural dependency affects Persistence boundaries.

**Defer when:**

- A decision depends on an unresolved Document Core contract.
- A decision depends on an E6 asset policy that has not been approved.
- Verification requires operational testing that has not been authorized.
- The matter does not block current audit closure and can safely be assigned to a later gate.

**Raise a blocker and stop the affected decision when:**

- Data-loss exposure cannot be bounded.
- The persisted data cannot be shown to match the Core-accepted candidate.
- The outcome of an indeterminate save cannot be established.
- System authorities conflict.
- A critical document/asset restoration gap exists.
- Resolution requires a new project-owner decision.

## 11. Required final audit outputs

The audit is not complete until the following records exist:

- Persistence Baseline Record.
- Storage Route Inventory.
- Ownership & Authority Map.
- Existing Obligation & Contract Inventory (locate and assess existing records only; do not author new contracts).
- Serialization & Schema Matrix.
- Backup & Recovery Matrix.
- Asset Consistency Register.
- Cross-System Dependency Ledger.
- Evidence Ledger.
- Decision & Blocker Register.
- Formal Closure Report.

These are audit findings and evidence records only, not implementation deliverables, newly authored contracts, or design specifications.

## 12. Approval state and next action

**Plan status:** APPROVED — VERSION 1.2  
**Audit status:** G0 — CLOSED (inventory gate only); G1 — IN PROGRESS

| Gate | Status at plan approval (historical) |
|---|---|
| G0 — Baseline | IN PROGRESS — initial baseline and source inventory recorded in §13 |
| G1 — Route Discovery | IN PROGRESS — owner authorized; Round 1 recorded in §14 |
| G2 — Ownership | Not started |
| G3 — Existing Obligations & Failure Semantics | Not started |
| G4 — Schema & Lifecycle | Not started |
| G5 — Integration | Not started |
| G6 — Closure | Not started |

**Current gate state:** G0 — CLOSED (inventory gate only); G1 — IN PROGRESS following the project owner's explicit authorization on 2026-12-02. The authorized scope is Storage Route Discovery only, as recorded in §14. Do not advance to G2 or later gates without a separate authorization.

Approval of this plan does not authorize implementation, API/schema design, database changes, migrations, refactoring, tests, CI, builds, APK uploads, or device/PDF/print testing.

---


## 13. G0 execution record — baseline and source inventory

**Gate status:** CLOSED — inventory gate only, as reconciled in §13.14. G1 has since been explicitly authorized and is IN PROGRESS; see §14.

### 13.1 Fixed repository baseline

- Repository: `mmnmmn3232-stack/exam-editor-pro-build`
- Branch: `phase-2-engine-map`
- Baseline commit after the standing APK-upload rule was restored: `26c8d605cc15e6157d83a03accb048e71d78f4b5`
- Repository tree SHA: `26c8d605cc15e6157d83a03accb048e71d78f4b5`; 142 entries; not truncated.
- Plan version: 1.2. The plan content inspected before this execution-record update had blob SHA `8a9618295bb6e0bafc72c1ebcd0e3ed8593f830d`.
- No application source, database contents, schema, or test files were modified during this G0 pass.

### 13.2 Persistence source inventory — revision-bound

| Source | Baseline blob SHA | G0 classification |
|---|---|---|
| `lib/data/exam_database.dart` | `5f30513263c4ba2f590436e06f084b65e43f0e5c` | Database access source |
| `lib/data/backup_service.dart` | `304d595c89871e8f42ba301863e8a103be9b3a55` | Backup/restore source |
| `lib/data/legacy_import_service.dart` | `aff4d54e89d826a980d6fb562aacc8a5ca6cdde9` | Legacy import source |
| `lib/models/exam_document.dart` | `3c66573780d71ad7ac8b9b61fceddb81a7534cd1` | Document model and serialization source |
| `lib/data/exam_pdf_export_service.dart` | `2070f34d6647238741094df9eb55190e0f90d0bc` | Adjacent output source; ownership not presumed to be Persistence |

### 13.3 Related test and fixture inventory — not executed

| Source | Baseline blob SHA | G0 classification |
|---|---|---|
| `test/exam_database_test.dart` | `ba6d2cb891d960a97018935f355ebd8c39875ae8` | Database tests |
| `test/exam_document_test.dart` | `6f87656449f154dee4cc7c12bb12fcad7d62a3fb` | Document round-trip and related tests |
| `test/models/exam_document_test.dart` | `21f4de3a05789a43b02aee0a233905d7a97c42fe` | Model tests |
| `test/legacy_document_fixtures_test.dart` | `ebf8ab54522722b6b79cd331cf7d875cf7c18234` | Legacy fixture tests |
| `test/exam_pdf_export_integration_test.dart` | `38739caf29deb4c6f44d1307b5ca15478440be9f` | Adjacent PDF integration tests |
| `test/fixtures/legacy_documents/README.md` | `73e3affc899b156e6eb74618839a73491cbd129f` | Fixture documentation |
| `test/fixtures/legacy_documents/legacy-custom-decimals.json` | `de81509f5c4719c0fe657edf133850be1766a5a7` | Legacy fixture |
| `test/fixtures/legacy_documents/legacy-defaults.json` | `00226ed98f9ffce91d8bc4d1fef01cea89f711b0` | Legacy fixture |
| `test/fixtures/legacy_documents/legacy-imported-multipage.pdf-pages.json` | `c8b0fbbf0d03196350b068d9d88f546603e988ad` | Legacy PDF-page fixture |
| `test/fixtures/legacy_documents/legacy-imported-pdf.json` | `8357aa3bd5c15646f82eb8fc1dc5e34c608f512e` | Legacy PDF fixture |

The complete repository tree contains **20 Dart test files**. This is an inventory count only; no test was run and no test result is inferred.

### 13.4 Dependency and workflow inventory

| Source | Baseline blob SHA | G0 finding |
|---|---|---|
| `pubspec.yaml` | `90cd5149b94b31d270a7475d94f574b289de20b6` | Declares `sqflite`, `path_provider`, `file_picker`, and `sqflite_common_ffi` among dependencies |
| `.github/workflows/flutter-ci.yml` | `e01a6e4d104a55bf5c8cb36830aaf1855f9abc95` | Analyze, test, and APK build steps remain; APK artifact upload action removed |
| `.github/workflows/e5-renderer-poc.yml` | `8bfe87b00f3da4bd35e3bb1b4e40276da9ddc517` | Existing workflow contains an explicit comment that artifact upload is disabled |

### 13.5 Controlling and adjacent documents identified

- `docs/architecture/PHASE-2_PERSISTENCE_AUDIT_EXECUTION_PLAN.md` — audit mandate and gate controls.
- `docs/architecture/PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` — shared-system requirement and dependency register; Persistence requirements CS02-L1-001…CS02-L1-005, CS02-L2-001…CS02-L2-005, and CS02-L3-001…CS02-L3-002 are recorded as Unverified in the inspected revision.
- `docs/architecture/PHASE-2_DOCUMENT_CORE_FUNCTIONAL_AUDIT.md` — Core/Persistence boundary evidence.
- `docs/architecture/PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md` — adjacent system audit and existing integration questions.
- `docs/architecture/DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md` and `docs/architecture/DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md` — existing design records, not permission to create or implement new contracts.
- `docs/architecture/PHASE-2_FOUR_SHARED_SYSTEMS_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` and `docs/architecture/PHASE-2_REMAINING_FOUR_SYSTEMS_INDEPENDENT_COMPREHENSIVE_DEFINITION.md` — existing planning records, to be treated as evidence rather than new instructions to design/build.
- `docs/architecture/PHASE-2_PDF_IMPORT_AND_PRINT_BOUNDARIES_RESEARCH.md` — adjacent PDF/Print research, still marked Draft.
- `docs/requirements/REQUIREMENTS_SPEC.md` — repository copy is v1.1; the Document Core audit identifies an external v1.2 as the controlling approved requirements reference. The repository copy is therefore not silently promoted to controlling status.

### 13.6 Existing CI record and APK-upload control

The GitHub Actions run associated with the pre-correction documentation commit `2c0120195c725ecf75c51aeafb374dc09a777ed3` is run `46827354620`: Flutter CI failed at Analyze; Test and Build APK were skipped; Upload APK was skipped. This is an observed historical run, not a test executed as part of this audit.

The project owner reconfirmed on 2026-12-02 that APK artifact upload is disabled as a standing rule. It may be re-enabled temporarily only when a phone test is needed and explicitly authorized. The upload action was removed from `.github/workflows/flutter-ci.yml` in commit `26c8d605cc15e6157d83a03accb048e71d78f4b5`. The workflow was re-read after the change; no `actions/upload-artifact` action remains in it. The change commit message included `[skip ci]`; no new CI run was triggered by that workflow edit.

### 13.7 G0 limitations and remaining work

- This is a source/document/test/CI inventory only. No runtime behavior, save/load semantics, failure handling, data integrity, migration behavior, or ownership conclusions have been assessed in G0.
- The inventory is based on the complete, non-truncated repository tree and the named relevant files above. Remaining G0 work is to finish cross-referencing all candidate source and documentation paths, confirm the authoritative source boundary for any external requirement reference, and ensure each relevant item is either revision-bound or explicitly marked Unverified with its search boundary.
- No tests, builds, CI workflows, database operations, device tests, or PDF/print tests were initiated by the audit.
- No implementation, refactoring, API/schema design, contract construction, or migration work was performed.

**Historical G0 exit decision at initial inventory stage:** NOT CLOSED. This was superseded by the formal G0 exit assessment in §13.14, which records PASS and closes the inventory gate only.

## Approval record

The project owner approved this Persistence Audit Execution Plan, version 1.0, on 2026-12-02, and authorized its publication as a new, dedicated Persistence document on branch `phase-2-engine-map`.

On 2026-12-02, the project owner approved the controlling clarification recorded in version 1.1: **the purpose is audit only—to establish what exists and what obligations apply (what we have and what we are responsible for). The audit must not implement, design, or build contracts.** Version 1.1 supersedes version 1.0 for all subsequent audit work.

On 2026-12-02, the project owner added the cross-system sequencing condition in version 1.2: **design, implementation, construction, and contract definition for the shared systems must wait until audits of all five shared systems are complete**—Document Core / Schema, Command & History, Persistence, Export / Print, and Test Infrastructure. Completing those audits is a prerequisite only; it does not itself authorize subsequent work, which still requires explicit project-owner approval. Version 1.2 supersedes version 1.1.


### 13.8 Requirements authority and cross-document source binding

**Purpose:** close the G0 source-identification question for the controlling requirements reference and bind the principal adjacent architecture records to exact repository revisions. This remains inventory/provenance work only; no Persistence behavior was analyzed.

#### A. Controlling Requirements Specification v1.2 — recovered exact source

The immutable external pointer was verified against the actual file:

- Historical/read-only repository: `Xhdkxnnd/exam-editor-pro`.
- Exact commit recorded by the approved Document Core working audit §46: `c19c812240860829660ee26c32b1469bb970260c`.
- File: `REQUIREMENTS_SPEC_v1.2.md`.
- Blob SHA verified from the file: `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e`.
- Exact pinned source URL: https://github.com/Xhdkxnnd/exam-editor-pro/blob/c19c812240860829660ee26c32b1469bb970260c/REQUIREMENTS_SPEC_v1.2.md
- Controlling sections identified by the approved Core authority record: §2 (status definitions), §4 (REQ-DATA-001…006), §11 (REQ-LEGACY-001…004), §§17–19 (change control and approval/implementation separation), and §20 (version history).
- Source-control decision: Document Core working audit §46 explicitly records owner approval to retain v1.2 as an immutable external pointer; do not modify the historical repository or copy a duplicate v1.2 file into the active build repository.

The historical repository was accessed only to verify this exact referenced document and its blob identity. It remains historical/read-only and is not an implementation or active project baseline.

#### B. Active build repository copy — earlier snapshot

- Active repository: `mmnmmn3232-stack/exam-editor-pro-build`.
- Branch: `phase-2-engine-map`.
- Path: `docs/requirements/REQUIREMENTS_SPEC.md`.
- File header and version history identify it as v1.1.
- Blob SHA: `20bf11a6977187366d823523805e35c9335df4b4`.
- Classification: earlier in-repository snapshot; not the controlling source for current requirement IDs/statuses where v1.2 governs.

No replacement, copy, or modification of either requirements file was made.

#### C. Additional adjacent architecture records — revision-bound inventory

The following existing records were re-read or identified as relevant source material. Their presence is recorded for later authorized gates; this list does not authorize contract design or treat proposals as approved implementation contracts.

| Record | Blob SHA | G0 classification |
|---|---|---|
| `docs/architecture/PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md` | `e309ba8ee047ae024a860b8091a7f246cd6f21b0` | Core working audit; §§45–46 record requirement-source provenance and owner approval |
| `docs/architecture/PHASE-2_DOCUMENT_CORE_EVIDENCE_TRACEABILITY_REGISTER.md` | `bbca414120ef2619f4761ce73971e8df58bd231f` | Core evidence/traceability companion |
| `docs/architecture/DOCUMENT_CORE_IMPLEMENTATION_PRECEDENCE_DECISION.md` | `e7ace803971a5e8c309592e691dd0ca148f95a09` | Existing Core precedence decision |
| `docs/architecture/PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md` | `dc241c7732998dca1f04369a2f167cb8726c7e01` | Existing Core authority decision |
| `docs/architecture/PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` | `f0e5b129fb36b86831089dc04b04559da2219208` | Existing Core planning/definition record |
| `docs/architecture/PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` | `071e9ccfb3ad2b81114afe9800732b6b77568074` | Engine responsibility and audit traceability reference, including E6 |
| `docs/architecture/PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md` | `3bd1ce13efe80a7c1e213cfd00fb07a0255d8c3e` | Existing cross-system/engine relationship record |
| `docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md` | `fb3a319732b93bed0c8ab76512c3df94273cc46a` | Existing engine-map research record |
| `docs/architecture/PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md` | `55976af98e50a6d728505749c6402eda588c6053` | Adjacent Command & History audit record; not reopened |
| `docs/architecture/PHASE-2_COMMAND_HISTORY_G4_MUTATION_COVERAGE_MATRIX.md` | `9c3f1f7e7dc033f1f053250bb6b9e2abe21782d7` | Adjacent Command & History evidence matrix; not reopened |
| `docs/architecture/PHASE-2_FOUR_SHARED_SYSTEMS_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` | `8a07cae281b5f74b1951717bd7ba3d11400a37e0` | Existing shared-system planning record; evidence only |
| `docs/architecture/PHASE-2_REMAINING_FOUR_SYSTEMS_INDEPENDENT_COMPREHENSIVE_DEFINITION.md` | `84c01c8bce60d3f2b6f398129f1c51488f6bd5cc` | Existing shared-system planning record; evidence only |
| `docs/architecture/PHASE-2_PDF_IMPORT_AND_PRINT_BOUNDARIES_RESEARCH.md` | `6b7a175acd5eb19a9d5059320db1cf4717a50f18` | Adjacent PDF/Print research; Draft status retained |
| `docs/architecture/PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md` | `561d3886b851bf27df75300a8cf23fc81b6f763a` | Existing schedule/gate record; not an authorization to execute |
| `docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md` | `4ced018f45c38847d93ed37113900125900c0c1f` | Existing roadmap progress record |
| `docs/architecture/PROJECT_HANDOFF_AND_CONTINUITY.md` | `863aa836f3918b66721d1bf2d2e9d92455cf5ba2` | Existing handoff/continuity record |

#### D. G0 boundary and remaining inventory work

- The v1.2 source identity and its approved immutable-pointer treatment are now directly verified and revision-bound.
- The active v1.1 copy is explicitly classified as an earlier snapshot.
- The adjacent architecture records above are identified by exact blob SHA; their technical contents have not been re-audited as part of this G0 addition.
- The inventory does not determine whether any requirement is met, whether Persistence behavior conforms, or whether a proposed contract is approved.
- Remaining G0 work: finish reconciling the complete set of candidate Persistence source/documentation paths against the repository tree and the audit scope; for every candidate either record its exact revision and classification or mark it `Unverified` with the search boundary. Then assess the formal G0 exit criterion. G1 remains unauthorized until a separate G0 closure decision is recorded.


### 13.9 Repository-tree cross-reference — adjacent caller and asset-PoC candidates

The current branch tree was re-read after the §13.8 documentation update:

- Tree SHA / branch HEAD at this check: `59f174ca124f3de86c0538075657330166ed8e3c`.
- Tree result: not truncated.
- The filename-based candidate scan was limited to `lib/` and `test/` paths containing database, backup, restore, import, document, PDF, asset, storage, file, or editor terms. This is a discovery filter, not proof that no other call path exists.

Additional candidates identified and revision-bound:

| Source | Blob SHA | G0 classification |
|---|---|---|
| `lib/features/editor/exam_editor_page.dart` | `fa121a1df84291e5c92ce5b176aa2c25bf3540f5` | Adjacent editor producer/caller candidate; not classified as Persistence-owned |
| `lib/app/exam_editor_app.dart` | `2d487d83ded880e8f77ffb92d171885e5f0ad48e` | App-level entry/context candidate; ownership and route role deferred to G1 |
| `test/engine_poc/assets_registry_poc_test.dart` | `5b8e223c536ba8b33e686df10e4e817eb674525f` | Separate Assets PoC test candidate; test source only, not executed |

The tree scan also reconfirmed the already inventoried Persistence sources, tests, and legacy fixtures listed in §§13.2–13.3. No behavior, call chain, ownership, or test outcome was inferred from filenames. Those questions remain outside G0.

**G0 remains IN PROGRESS.** The filename-based scan is not the final completeness proof. The remaining inventory step is to reconcile source references and imports against the candidate list and record any additional paths or bounded search limitations, without tracing runtime routes (G1) or analyzing behavior.


### 13.10 Import-reference inventory across all production Dart files

A repository-tree scan identified **19 Dart files under `lib/`** on tree/branch commit `3a37a8f69b177f7bf2af2a6a20f512e7206e9d92`. All 19 files were fetched at the same branch ref and their import/export/part declarations were checked for references to the inventoried Persistence files, the document model, and related storage packages.

This is a static source-reference inventory only. It does not trace calls, read method bodies for behavioral conclusions, or establish runtime ownership.

#### A. Additional production files referencing Persistence-adjacent sources

| File | Blob SHA | Static reference observed | G0 classification |
|---|---|---|---|
| `lib/features/exams/exam_home_page.dart` | `e175fc5f509b62f0be48d6c944d03f4b05e84544` | Imports `exam_database.dart`, `legacy_import_service.dart`, and `exam_document.dart` | Additional Persistence-adjacent caller/entry candidate |
| `lib/features/settings/settings_page.dart` | `e7b9c8ad07aca7045b009dd5b84506fa5c0da209` | Imports `backup_service.dart` | Backup-related caller candidate |
| `lib/features/editor/exam_management_pages.dart` | `095fdc0d866dede7a8504f99395851847ead6b85` | Imports `exam_document.dart` | Document-model consumer candidate |
| `lib/widgets/exam_paper_template.dart` | `bc7d4881af24563652dd44f3a6b6574e0b6ace84` | Imports `exam_document.dart` | Document-model consumer candidate |
| `lib/app/app_locale.dart` | `f2b059614708b52cf50fcf48a8f5677333b8bf68` | Imports `shared_preferences` | Local app-preference storage candidate; not presumed to store exam documents |
| `lib/app/app_theme.dart` | `cec19345213ff42148d4dedaee0baf657a37e263` | Imports `shared_preferences` | Local app-preference storage candidate; not presumed to store exam documents |

Previously recorded files `exam_database.dart`, `backup_service.dart`, `legacy_import_service.dart`, `exam_document.dart`, `exam_pdf_export_service.dart`, `exam_editor_page.dart`, and `exam_editor_app.dart` remain in §§13.2, 13.8 and 13.9; their import declarations were rechecked in this pass.

#### B. Negative result within the bounded production scan

No additional `lib/` Dart file outside the already inventoried data/model/editor/app candidates imported any of these exact Persistence source paths or package names in its import declarations:

- `exam_database.dart`
- `backup_service.dart`
- `legacy_import_service.dart`
- `sqflite`
- `path_provider`
- `file_picker`
- `exam_document.dart`
- `exam_pdf_export_service.dart`

The two `shared_preferences` references above are recorded separately and are not silently classified as exam-document persistence.

#### C. Scope limitation

The scan covers Dart import/export/part declarations under `lib/` only. It does not prove absence of dynamic loading, indirect dependencies, platform-native storage paths, generated code, configuration-driven references, or non-Dart consumers. Those limitations remain explicit; no claim of complete runtime route coverage is made.

**Status when this subsection was recorded:** G0 remained IN PROGRESS. The later reconciliation and closure decision are recorded in §13.14.


### 13.11 Import-reference inventory across all test Dart files

The current branch tree contains **20 Dart test files**. All 20 were fetched and their import/export/part declarations were checked. No test was executed.

#### A. Tests with direct Persistence/document-model/PDF source references

| Test file | Blob SHA | Static import references |
|---|---|---|
| `test/exam_database_test.dart` | `ba6d2cb891d960a97018935f355ebd8c39875ae8` | `sqflite_common_ffi`, `data/exam_database.dart`, `models/exam_document.dart` |
| `test/exam_document_test.dart` | `6f87656449f154dee4cc7c12bb12fcad7d62a3fb` | `models/exam_document.dart`, Syncfusion PDF library |
| `test/models/exam_document_test.dart` | `21f4de3a05789a43b02aee0a233905d7a97c42fe` | `models/exam_document.dart` |
| `test/legacy_document_fixtures_test.dart` | `ebf8ab54522722b6b79cd331cf7d875cf7c18234` | `models/exam_document.dart`, PDF libraries |
| `test/exam_pdf_export_integration_test.dart` | `38739caf29deb4c6f44d1307b5ca15478440be9f` | `data/exam_pdf_export_service.dart`, `models/exam_document.dart`, PDF/image libraries |

#### B. Other test files in the bounded scan

The remaining 15 test files were also fetched and their import declarations inspected. They cover the Assets/Canvas/Geometry/Math/Text/Question PoCs and editor/widget tests. Their imports did not directly reference `exam_database.dart`, `backup_service.dart`, `legacy_import_service.dart`, `sqflite`, `path_provider`, or `file_picker`.

One editor widget test, `test/widget_test.dart` (blob `f05f4889ed93616e78e6cf58ad611518b1d9a6e1`), imports `exam_editor_page.dart`, `exam_document.dart`, and `exam_paper_template.dart`; it is therefore an indirect editor/model test candidate, not a direct database test by import evidence alone.

#### C. Test inventory disposition

- Direct database test candidate identified: `test/exam_database_test.dart`.
- Direct document-model and legacy fixture test candidates identified: the three model/fixture tests above.
- PDF export integration candidate identified separately; PDF/Print remains an adjacent system boundary, not silently assigned to Persistence.
- No test execution, assertion inspection, pass/fail claim, or behavioral inference was performed in this G0 pass.

**Status when this subsection was recorded:** G0 remained IN PROGRESS. The bounded import inventory covers all 19 production Dart files and all 20 Dart test files present in the scanned branch tree. The later full G0 reconciliation, including non-Dart/configuration and explicit unknowns, is recorded in §13.14.


### 13.12 Non-Dart/configuration and legacy-recovery cross-reference

The repository-wide path scan (tree not truncated) found one additional Persistence-relevant documentation source outside the previously inventoried active Dart and test files:

| File | Blob SHA | G0 classification |
|---|---|---|
| `docs/legacy-app-recovery/README.md` | `4b2ebff68c8448b6a36815aa740543fb9c099255` | Historical reverse-engineering/recovery notes; documents legacy SQLite and SharedPreferences data patterns and warns against reusing destructive legacy upgrade behavior. Not current production implementation evidence. |

The README identifies the recovered legacy APK as a reverse-engineered reference and states that legacy question lists used SharedPreferences while exam metadata used SQLite. This is recorded strictly as historical migration context. It does not establish that the current Flutter application uses the same persistence representation.

The active dependency manifest was re-read:

| File | Blob SHA | G0 classification |
|---|---|---|
| `pubspec.yaml` | `90cd5149b94b31d270a7475d94f574b289de20b6` | Active dependency declaration; includes `sqflite`, `path_provider`, `shared_preferences`, `file_picker`, `sqflite_common_ffi` (development dependency), and related packages. Declaration alone does not prove runtime use or ownership. |

The repository-wide filename scan also found no additional active files named for database/SQLite/schema migrations/storage/backup/restore beyond the inventoried data sources, tests, fixtures, architecture records and the legacy-recovery README. The scan is name/pattern based and is not a semantic proof that no other persistence-related file exists.

**Platform-source limitation:** Android/iOS native persistence sources were not established as part of this pass. A requested optional iOS manifest path was absent (404); that is recorded as a missing path, not interpreted as an empty platform source tree. Native platform source inventory remains unverified unless a later bounded tree inspection establishes its exact contents.

**Status when this subsection was recorded:** G0 remained IN PROGRESS. This section records dependency declarations and historical reference evidence only. No migration, schema, serialization, backup, restore, or runtime behavior was analyzed. The subsequent G0 closure assessment is in §13.14.


### 13.13 Native platform directory check — bounded negative result

A recursive repository tree check was performed at branch commit `084f243c4e16584290e06bc380cfe350ce86a9f5`. The response was not truncated. No tracked blob paths were present under any of these platform roots:

- `android/`
- `ios/`
- `linux/`
- `macos/`
- `windows/`
- `web/`

This resolves the earlier uncertainty about whether the current branch contains tracked native platform source files in those conventional roots: none were present in the inspected tree. It does not establish that no platform-generated or externally configured persistence exists outside the repository, nor does it authorize environment/runtime inspection.

The previous §13.12 note about the absent iOS manifest is superseded by this broader bounded tree result: the iOS root itself has no tracked blob paths in this branch tree.

**Status when this subsection was recorded:** G0 remained IN PROGRESS. Platform-root absence is recorded as a verified repository-tree fact, not as an assumption. The subsequent G0 closure assessment is in §13.14.


### 13.14 G0 required-output reconciliation, contract inventory, evidence ledger, and unknowns

This section reconciles the G0 required outputs in §5 against the repository evidence collected in §§13.1–13.13. It remains a source-inventory and provenance record; no Persistence runtime behavior or design was assessed.

#### A. Baseline Record — reconciled

- Fixed code baseline: commit `26c8d605cc15e6157d83a03accb048e71d78f4b5`.
- Current documentation branch HEAD at this reconciliation: `a1b0909edf3d958739bcfbb7461092f0412eaf88`.
- GitHub compare between the fixed code baseline and the current HEAD reports seven commits ahead, zero behind, and exactly one changed path: `docs/architecture/PHASE-2_PERSISTENCE_AUDIT_EXECUTION_PLAN.md`.
- The compare reports the baseline as the merge base. No `lib/`, `test/`, `pubspec.yaml`, workflow, fixture, or other application-source path changed after the fixed code baseline in those seven documentation commits.
- Current recursive tree: 114 tracked blobs, response not truncated. This count includes all tracked file types; it is not the earlier 142 tree-entry count.
- Current code baseline and documentation HEAD are therefore deliberately distinct: source evidence remains tied to the unchanged code baseline; this audit plan itself advances with documentation-only commits.

#### B. Contract Inventory — existing records only

The following records are inventoried because they may contain existing decisions, proposals, or planning material relevant to Persistence boundaries. Their presence does not make them approved Persistence implementation contracts. The inventory records document identity and classification only; it does not adopt, extend, or construct a contract.

| Existing record | Blob SHA | Inventory classification |
|---|---|---|
| `DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md` | `8962271faa5eb7332de4594c0f71b22a98dba146` | Document admission proposal; existing proposal, not newly approved by this audit |
| `DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md` | `127d3b605d0faeb9d73c650189ca73eb98a75fef` | Identity/relationship proposal; existing proposal |
| `DOCUMENT_CORE_IMPLEMENTATION_PRECEDENCE_DECISION.md` | `e7ace803971a5e8c309592e691dd0ca148f95a09` | Existing Core precedence decision |
| `PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md` | `dc241c7732998dca1f04369a2f167cb8726c7e01` | Existing Core admission-authority decision |
| `PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` | `f0e5b129fb36b86831089dc04b04559da2219208` | Existing Core definition/planning matrix |
| `PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md` | `e309ba8ee047ae024a860b8091a7f246cd6f21b0` | Core working audit; contains source-authority history and decisions |
| `PHASE-2_DOCUMENT_CORE_EVIDENCE_TRACEABILITY_REGISTER.md` | `bbca414120ef2619f4761ce73971e8df58bd231f` | Core evidence register |
| `PHASE-2_FOUR_SHARED_SYSTEMS_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` | `8a07cae281b5f74b1951717bd7ba3d11400a37e0` | Existing shared-system definition matrix |
| `PHASE-2_REMAINING_FOUR_SYSTEMS_INDEPENDENT_COMPREHENSIVE_DEFINITION.md` | `84c01c8bce60d3f2b6f398129f1c51488f6bd5cc` | Existing shared-system planning/definition record |
| `PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md` | `3bd1ce13efe80a7c1e213cfd00fb07a0255d8c3e` | Existing cross-system integration edge ledger |
| `PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md` | `561d3886b851bf27df75300a8cf23fc81b6f763a` | Existing schedule/gate record; not execution authorization |
| `PHASE-2_PDF_IMPORT_AND_PRINT_BOUNDARIES_RESEARCH.md` | `6b7a175acd5eb19a9d5059320db1cf4717a50f18` | Adjacent PDF/Print research; Draft status retained |
| `PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md` | `55976af98e50a6d728505749c6402eda588c6053` | Adjacent Command & History audit record; not reopened |
| `PHASE-2_COMMAND_HISTORY_G4_MUTATION_COVERAGE_MATRIX.md` | `9c3f1f7e7dc033f1f053250bb6b9e2abe21782d7` | Adjacent Command & History evidence matrix |
| `PHASE-2_DOCUMENT_CORE_FUNCTIONAL_AUDIT.md` | `0ae753ef5200c5c6f0109f670cfb3daaa37114e3` | Core functional audit reference |
| `PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` | `45b64474571e4f175ac0dc679a496dac7656312a` | Shared-system requirement/dependency register |
| `UPDATED_PHASE_2_ENGINE_MAP_RESEARCH.md` | `3ef5f08b08daba553895f27c36a8a0a2c2318fa0` | Engine-map reference for Persistence/engine boundaries |

**Requirement-source inventory:** the controlling approved requirements pointer is the immutable historical v1.2 source pinned in §13.8. The active-repository v1.1 copy is retained as an earlier snapshot only. The shared-system register records CS02-L1-001…005, CS02-L2-001…005, and CS02-L3-001…002 as `Unverified` in the inspected revision. This audit does not convert their wording into newly approved contracts.

#### C. Evidence Ledger — G0 source/provenance entries

| Evidence ID | Evidence item | Exact source/baseline | G0 result |
|---|---|---|---|
| P-G0-E01 | Repository and code baseline | §13.1; commit `26c8d605cc15e6157d83a03accb048e71d78f4b5` | Fixed |
| P-G0-E02 | Code-vs-documentation drift check | GitHub compare `26c8d605...` → `a1b0909e...` | Only the audit-plan document changed |
| P-G0-E03 | Core Persistence source set | §13.2; five revision-bound sources | Inventoried |
| P-G0-E04 | Direct and adjacent tests/fixtures | §§13.3, 13.11; 20 Dart tests and listed fixtures | Inventoried; not executed |
| P-G0-E05 | Production import-reference scan | §13.10; all 19 `lib/` Dart files | Bounded scan completed |
| P-G0-E06 | Test import-reference scan | §13.11; all 20 `test/` Dart files | Bounded scan completed |
| P-G0-E07 | Dependencies and workflows | §§13.4, 13.12; `pubspec.yaml` and workflow files | Revision-bound |
| P-G0-E08 | Requirements authority | §13.8; v1.2 pinned historical source and active v1.1 copy | Source identity verified; authority distinction recorded |
| P-G0-E09 | Existing architecture/contract records | §§13.5, 13.8, 13.14-B | Candidate records revision-bound; no new contract created |
| P-G0-E10 | Legacy recovery reference | §13.12; legacy recovery README | Historical source identified; not current implementation evidence |
| P-G0-E11 | Platform roots | §13.13; complete non-truncated recursive tree | No tracked blobs under six conventional platform roots |
| P-G0-E12 | APK upload control and CI history | §§13.4, 13.6; workflow SHA and historical run IDs | Upload action absent; no new CI initiated |

#### D. Unknowns Register — explicit bounded limitations

| Unknown ID | Unverified item | Search boundary / evidence limitation | Disposition |
|---|---|---|---|
| P-G0-U01 | Dynamic/reflection-based or indirect runtime references to Persistence | G0 inspected static Dart import/export/part declarations only; runtime call tracing is G1 | Explicitly Unverified; defer to G1 |
| P-G0-U02 | Generated or build-produced source not tracked in the current repository tree | Complete tracked tree contained no `.g.dart` or `.freezed.dart` files; generated-at-build/runtime output was not produced or inspected | Explicitly Unverified outside tracked baseline |
| P-G0-U03 | Persistence state or configuration external to the repository | No device, emulator, database, filesystem, or external environment inspection was authorized | Explicitly Unverified; no device/database operations |
| P-G0-U04 | Semantic role of `shared_preferences` outside the two identified app-preference imports | G0 recorded manifest and direct import locations only; did not inspect runtime behavior | Explicitly Unverified; do not classify as document persistence |
| P-G0-U05 | Whether every adjacent architecture proposal contains a currently binding Persistence obligation | Contract inventory is revision/title/classification based; detailed obligation adjudication belongs to later authorized audit gates | Explicitly Unverified; no proposal promoted to contract |
| P-G0-U06 | Whether there are non-static or external consumers of the Persistence sources | Search covered the complete tracked tree and static Dart imports in `lib/` and `test/`; external consumers are outside repository evidence | Explicitly Unverified; boundary recorded |

#### E. G0 required-output reconciliation

| Required G0 output | Evidence location | Status |
|---|---|---|
| Baseline Record | §§13.1 and 13.14-A | Complete; code baseline separated from documentation HEAD |
| Source Inventory | §§13.2, 13.9, 13.10, 13.12, 13.13 | Complete for tracked repository sources within the recorded search boundaries |
| Test Inventory | §§13.3 and 13.11 | Complete for tracked Dart tests; not executed |
| Contract Inventory | §13.14-B | Existing records identified and revision-bound; proposals/decisions kept distinct |
| Evidence Ledger | §13.14-C | Recorded |
| Unknowns Register | §13.14-D | Recorded with explicit search boundaries |

#### F. G0 exit assessment

The G0 exit criterion in §5 is source identification and baseline binding, or explicit `Unverified` classification with the search boundary recorded. The inventory and limitations are now reconciled against every required G0 output.

**G0 exit assessment: PASS — inventory gate only.** This closes the baseline/source-inventory gate; it does not assert that Persistence behavior is correct, complete, compliant, or architecturally sound.

**G0 closure does not start G1 automatically.** G1 Storage Route Discovery is the next separate gate and requires an explicit continuation decision. No route tracing, behavior analysis, tests, builds, CI, database operations, device tests, API/schema design, contract construction, implementation, or migration work is authorized by this G0 closure.


## 14. G1 execution record — Round 1: primary document and import/export routes

**Gate:** G1 — IN PROGRESS.  
**Code baseline:** `26c8d605cc15e6157d83a03accb048e71d78f4b5` (unchanged from G0).  
**Method:** static source and call-chain inspection only. No tests, builds, CI, database operations, or device activity were performed.  
**Boundary:** this round records the routes visible in the named baseline sources. It does not judge atomicity, recovery correctness, integrity, or compliance; those belong to later gates. No API, schema, contract, or target behavior is proposed.

### 14.1 Revision-bound sources inspected in this round

| Source | Blob SHA | Role in observed route |
|---|---|---|
| `lib/data/exam_database.dart` | `5f30513263c4ba2f590436e06f084b65e43f0e5c` | SQLite access: open, save, list, delete |
| `lib/models/exam_document.dart` | `3c66573780d71ad7ac8b9b61fceddb81a7534cd1` | Document map/JSON serialization and reconstruction |
| `lib/features/exams/exam_home_page.dart` | `e175fc5f509b62f0be48d6c944d03f4b05e84544` | Create, list/reload, open, legacy-import entry |
| `lib/features/editor/exam_editor_page.dart` | `fa121a1df84291e5c92ce5b176aa2c25bf3540f5` | In-memory editing, save, page operations, PDF import |
| `lib/data/backup_service.dart` | `304d595c89871e8f42ba301863e8a103be9b3a55` | Backup export/import |
| `lib/features/settings/settings_page.dart` | `e7b9c8ad07aca7045b009dd5b84506fa5c0da209` | Backup UI entry points and user-facing outcomes |
| `lib/data/legacy_import_service.dart` | `aff4d54e89d826a980d6fb562aacc8a5ca6cdde9` | Legacy database/preferences import |
| `lib/data/exam_pdf_export_service.dart` | `2070f34d6647238741094df9eb55190e0f90d0bc` | Portable PDF project payload and embedded asset reads |
| `lib/features/editor/exam_management_pages.dart` | `095fdc0d866dede7a8504f99395851847ead6b85` | Question management callbacks and page-settings UI |

### 14.2 Route traces

#### R-01 — Create a new exam

- **Entry:** `ExamHomePage._create()`.
- **Candidate construction:** creates an `ExamDocument` with a new UUID, default title/subject, and current timestamp.
- **Write path:** awaits `ExamDatabase.instance.save(doc)` before opening `ExamEditorPage(document: doc)`.
- **Durable write point:** `ExamDatabase.save()` obtains the SQLite database and calls `db.insert('exams', document.toMap(), conflictAlgorithm: ConflictAlgorithm.replace)`.
- **Reconstruction:** `ExamDocument.toMap()` stores metadata columns and JSON containing pages and sheet settings.
- **Core / Command & History:** neither is called in this observed path.
- **Observed limitation:** the initial record is written before the editor route opens; the create handler has no local catch around that initial save.

#### R-02 — List and open an existing exam

- **Entry:** `ExamHomePage.initState()` → `_reload()`.
- **Read path:** `ExamDatabase.all()` queries all rows ordered by `created_at DESC`, then maps each row through `ExamDocument.fromMap`.
- **Open path:** `_open(doc)` passes the already-loaded object to `ExamEditorPage(document: doc)`; the editor initializes its controllers, pages, and sheet settings from that object.
- **Refresh:** after the editor route returns, the home page calls `_reload()` again.
- **Core / Command & History:** no call is visible in this route.
- **Not established in this round:** concurrent external modification handling or stale-object reconciliation.

#### R-03 — Edit and save an exam

- **Candidate construction:** `ExamEditorPage._document()` constructs a fresh `ExamDocument` using the original widget document's ID, creation timestamp, and schema version, together with the current title, subject, pages, and sheet settings held by the editor.
- **Entry points:** explicit Save button, metadata focus loss, and multiple editing operations call `_save()`; page/question edits also trigger quiet saves.
- **Write path:** `_save()` awaits `ExamDatabase.instance.save(_document())`.
- **Write semantics visible at the database boundary:** SQLite insert with `ConflictAlgorithm.replace`; the same ID replaces the existing row.
- **Save coordination visible in the editor:** if a save is already in progress, `_saveQueued` is set; after the active save finishes, a queued save is attempted again.
- **Success/failure surface:** non-quiet successful saves display a confirmation; caught save errors clear the saving flag and display an error message.
- **Core / Command & History:** no admission or command-history call is visible in the inspected editor route.

#### R-04 — Delete an exam

- **Data-layer operation:** `ExamDatabase.delete(String id)` issues `db.delete('exams', where: 'id = ?', whereArgs: [id])`.
- **Caller status:** the inspected home/editor/settings and management sources expose no call to this method. The home list UI shown in the baseline opens an exam; it does not expose an exam-delete action.
- **G1 disposition:** the database deletion primitive is present, but an application-level delete route, its confirmation/entry point, and related asset cleanup are **not established** by the inspected call chain. Keep this as an explicit route gap; do not infer that deletion is implemented end-to-end.

#### R-05 — Duplicate / copy an exam

- No duplicate/copy entry point or call chain was identified in the inspected home, editor, management, database, or model sources.
- **G1 disposition:** no material duplicate route established yet. Broader repository-wide call-site confirmation remains part of G1.

#### R-06 — Page operations

- **Add page:** `ExamEditorPage._addPage()` appends an empty `ExamPage` (maximum three pages), marks the editor dirty, and calls `_save(quiet: true)`.
- **Delete page:** `_deleteCurrentPage()` prevents deleting the final remaining page, removes the selected page, adjusts the selected index, then awaits a quiet save.
- **Question deletion:** the management page invokes the editor callback; the editor removes all segments matching the logical question group and triggers a save.
- **Question edit/reflow:** `_edit()` rebuilds logical question groups and page element lists, then awaits a quiet save.
- **Page reorder:** no page-reorder action was identified in the inspected editor UI or callbacks.
- **Durable write point:** all these editor operations converge on R-03's `_save()` → `ExamDatabase.save()` path.
- **Core / Command & History:** no such calls are visible in these paths.

#### R-07 — Legacy import

- **Entry:** `ExamHomePage._importLegacy()` → `LegacyImportService.pickAndImport()`.
- **Inputs:** selected legacy `.db` and XML preferences files; the service requires a database and `saveX.xml`, with `save.xml` optional.
- **Temporary source:** selected database bytes are written to a temporary file, opened read-only, and queried for the legacy `Tuall` table and rows.
- **Candidate construction:** legacy rows and preference keys are converted into current `ExamDocument` / `ExamPage` / `ExamElement` objects. Imported document IDs use `legacy-<legacyId>`.
- **Write path:** each converted document is passed to `ExamDatabase.instance.save(document)` within the row loop.
- **Cleanup visible:** the legacy database is closed and the temporary database file is deleted in `finally`.
- **Result:** imported document/question/skipped-document counts are returned to the home page.
- **Core / Command & History:** no call is visible in the importer.
- **Not established:** preservation or import of legacy external image/font/logo assets; the inspected conversion builds question elements from text and side labels.

#### R-08 — Backup export

- **Entry:** Settings UI `_export()` → `BackupService.exportBackup()`.
- **Source read:** `ExamDatabase.instance.all()` loads all current documents.
- **Portable payload:** each document's `toMap()` is copied; image and PDF-background element paths are read from the filesystem and replaced in the backup JSON with base64 markers. A present logo file is similarly embedded.
- **Output:** a version-1 JSON payload is written under the app documents directory at `ProfessionalExamEditor/Backups`, then shared through `Share.shareXFiles`.
- **Visible failure behavior:** missing image/PDF-background assets cause a `FileSystemException`; Settings catches and displays the error. A missing logo file does not take the same explicit throw path in the inspected code.
- **Persistence boundary:** backup export reads document rows and referenced asset files; it does not write document rows.

#### R-09 — Backup import / restore

- **Entry:** Settings UI asks for confirmation, then calls `BackupService.importBackup()`.
- **Input validation visible:** selected JSON is decoded and checked for the expected format marker, version 1, and a documents list.
- **Asset restoration:** directories for general images, imported-PDF page images, and branding are created. Encoded asset markers are decoded and written to those directories; document paths are rewritten to the restored file paths.
- **Document write:** each restored map is reconstructed with `ExamDocument.fromMap` and saved through `ExamDatabase.instance.save()`; same-ID rows are replaced by the database conflict mode.
- **Result:** the service returns the number of imported documents; cancellation returns null.
- **Observed route shape:** asset writes occur before the corresponding document save, and documents are processed sequentially. This records ordering only; failure atomicity and partial-restore consequences are deferred to G3.
- **Core / Command & History:** no call is visible in the inspected restore path.

#### R-10 — Asset paths and file ownership

- **Custom logo:** editor copies the selected image into `ProfessionalExamEditor/Branding`; its path is stored in `ExamSheetSettings.logoPath`, then the containing document is saved through R-03.
- **PDF import assets:** original PDF is copied into `ProfessionalExamEditor/ImportedPdf/Originals`; rendered/masked page images are written under `ImportedPdf/PageImages`; page elements store those image paths.
- **Embedded PDF project restore:** embedded image/PDF-background assets are written under `ProfessionalExamEditor/RestoredAssets/<uuid>`; restored logo is also written there, and paths are substituted into the reconstructed document before the editor saves it.
- **Backup:** asset bytes are embedded into backup JSON and restored into the separate Images, ImportedPdf/PageImages, and Branding folders.
- **Observed limitation:** the document model stores file paths for these assets, while the database row stores the document map/JSON; the inspected routes do not show a central asset registry or a document-delete cleanup caller.
- **Not established:** all possible image insertion paths and all non-editor consumers of these asset directories.

#### R-11 — PDF project import/export

- **Export:** `ExamEditorPage._exportPdf()` captures page images, then calls `ExamPdfExportService.export(document: _document(), pageImages: ..., outputDirectory: ...)`.
- **Project payload:** export service serializes the editor document map and embeds an `exam_editor_project.json` attachment with a map of referenced asset paths to base64 bytes when those files exist.
- **Output:** generated PDF is written under the editor's Exports directory. The export service does not write the PDF artifact or export metadata into `ExamDatabase`.
- **Import:** `_importPdf()` copies the chosen original PDF into the app-owned Originals directory. If the PDF contains the editor project attachment, it reconstructs the document and assets; otherwise it extracts text and stores rendered page backgrounds as image files.
- **Persistence:** after updating the editor's in-memory pages/title/subject/settings, the route calls `_save(quiet: true)`, which saves the current editor document ID. The embedded source document ID is not adopted by `_document()`, which uses `widget.document.id`.
- **G1 boundary:** PDF import/export is an adjacent file/project route feeding or reading the document persistence path; the PDF file itself is not shown as a row in the exams table.

#### R-12 — Recovery after interruption or failure

- The inspected sources show error reporting and limited temporary-file cleanup in the legacy importer, but no distinct startup recovery/reconciliation route, pending-write journal, or document/asset recovery entry point was identified in this round.
- **G1 disposition:** recovery route remains **Unverified / not located within the inspected sources**. Do not infer that no recovery behavior exists elsewhere until the remaining repository call-site and platform/configuration search is completed.

### 14.3 Existing test evidence linked to the routes — not executed

| Test source | Blob SHA | Route coverage visible from source |
|---|---|---|
| `test/exam_database_test.dart` | `ba6d2cb891d960a97018935f355ebd8c39875ae8` | SQLite create/save/list/reopen/update/delete sequence |
| `test/exam_document_test.dart` | `6f87656449f154dee4cc7c12bb12fcad7d62a3fb` | Document map round-trip, multi-page/PDF-related model data, embedded project attachment behavior, side fields |
| `test/models/exam_document_test.dart` | `21f4de3a05789a43b02aee0a233905d7a97c42fe` | Document model serialization cases |
| `test/legacy_document_fixtures_test.dart` | `ebf8ab54522722b6b79cd331cf7d875cf7c18234` | Legacy document fixtures and PDF page-size fixtures; not the `LegacyImportService` route |
| `test/widget_test.dart` | `f05f4889ed93616e78e6cf58ad611518b1d9a6e1` | Editor/widget-level candidate; route coverage requires assertion inspection |

No backup-service integration test or direct legacy-import-service integration test was identified in the G0 test inventory. No test was executed in this round; the table describes source-level coverage candidates only.

### 14.4 G1 findings and open trace gaps

| Finding ID | Observed fact / gap | Status |
|---|---|---|
| P-G1-R01 | New exam is inserted before the editor opens | Traced |
| P-G1-R02 | Open/list uses full-table query and reconstructs model from row JSON | Traced |
| P-G1-R03 | Editor saves a newly constructed document using the original document ID | Traced |
| P-G1-R04 | Database delete primitive exists, but application-level caller was not found in inspected entry/editor paths | Partial / caller search remains |
| P-G1-R05 | Duplicate/copy route not found in inspected sources | Unverified |
| P-G1-R06 | Page add/delete and question mutation converge on editor save; page reorder not found | Partial |
| P-G1-R07 | Legacy importer converts external DB/XML data and saves documents individually | Traced |
| P-G1-R08 | Backup export reads all rows and embeds referenced asset bytes in JSON | Traced |
| P-G1-R09 | Backup restore writes assets, then saves documents one at a time | Traced; failure semantics deferred |
| P-G1-R10 | Asset files are stored by path in document data and written to several app directories | Partial; full asset route inventory remains |
| P-G1-R11 | PDF project payload is embedded in exported PDF; import restores/extracts into document state and saves current editor ID | Traced |
| P-G1-R12 | No explicit recovery route located in inspected sources | Unverified |

**Cross-system observation:** the inspected Persistence/editor route does not visibly call Document Core or Command & History. This is a bounded source observation, not a new ownership decision and not a claim that their architecture records are invalid.

**G1 status: IN PROGRESS.** The primary create/open/edit/page/import/backup/PDF paths have an initial source trace. The gate exit criterion is not yet met: duplicate/delete call-site coverage, full asset entry points, recovery search boundaries, and any remaining non-Dart or indirect route candidates still require reconciliation. G2 and later gates remain unauthorized.


## 15. G1 execution record — Round 2: repository-wide call-site and asset lifecycle reconciliation

**Gate:** G1 — IN PROGRESS.  
**Code baseline:** `26c8d605cc15e6157d83a03accb048e71d78f4b5`.  
**Documentation head before this record:** `b062ceede8a34053dd61a2df3e8b34e39e42c1f7`.  
**Method:** read-only Git tree enumeration and source inspection at the fixed code baseline. All tracked application Dart sources were enumerated; no test, build, CI, database, filesystem-on-device, or device operation was performed.

### 15.1 Search boundary and source inventory reconciliation

The recursive Git tree for the code baseline was read with `truncated=false`. It contains 18 tracked application Dart source files under `lib/`. Every one of those 18 files was inspected for persistence services, file/directory operations, asset selection, deletion, copy/duplicate, and recovery-related entry points.

The tracked tree contains no `android/`, `ios/`, `web/`, `macos/`, `windows/`, or `linux/` source subtree at this baseline. This is a repository-tree observation only; it does not establish behavior of platform code supplied externally by dependencies or generated at build time.

Relevant source hashes reconfirmed:

| Source | Blob SHA | Round 2 inspection |
|---|---|---|
| `lib/features/editor/exam_editor_page.dart` | `fa121a1df84291e5c92ce5b176aa2c25bf3540f5` | Full persistence/asset route call-site scan; focused ranges inspected |
| `lib/features/exams/exam_home_page.dart` | `e175fc5f509b62f0be48d6c944d03f4b05e84544` | All home-page entry points inspected |
| `lib/features/settings/settings_page.dart` | `e7b9c8ad07aca7045b009dd5b84506fa5c0da209` | Backup UI entry points inspected |
| `lib/data/backup_service.dart` | `304d595c89871e8f42ba301863e8a103be9b3a55` | Full file inspected |
| `lib/data/legacy_import_service.dart` | `aff4d54e89d826a980d6fb562aacc8a5ca6cdde9` | Full file inspected |
| `lib/data/exam_database.dart` | `5f30513263c4ba2f590436e06f084b65e43f0e5c` | Full file inspected |
| `lib/data/exam_pdf_export_service.dart` | `2070f34d6647238741094df9eb55190e0f90d0bc` | File and file-output call sites inspected |
| `lib/features/editor/exam_management_pages.dart` | `095fdc0d866dede7a8504f99395851847ead6b85` | Question-management deletion callback inspected |
| `lib/widgets/exam_paper_template.dart` | `bc7d4881af24563652dd44f3a6b6574e0b6ace84` | Asset path consumption inspected |

### 15.2 Delete and duplicate/copy call-site reconciliation

- The only document-row deletion primitive found in the complete tracked application Dart source set is `ExamDatabase.delete(String id)`, which issues a SQLite row delete.
- No application caller of `ExamDatabase.delete` was found in the enumerated 18 Dart files. The home page exposes open/create/import routes, not a document-delete action.
- The delete control in `exam_management_pages.dart` deletes a logical question through the editor callback. It is not a document deletion route and does not invoke the database delete primitive.
- No document duplicate/copy entry point or call chain was found in the complete tracked application Dart source set. File copies used for logo/PDF import are asset/file operations, not document duplication.
- No page reorder action was found in the inspected page-management/editor route. Existing page add/delete behavior remains as recorded in Round 1.

**Disposition:** P-G1-R04 is upgraded from partial to **no application-level document-delete caller found within the complete tracked application Dart source boundary**. The database primitive remains present. P-G1-R05 is upgraded to **no document duplicate/copy route found within that same boundary**. These are bounded negative findings, not claims about external consumers.

### 15.3 Asset creation, copy, restore, and cleanup routes

| Asset route | Observed source behavior | Lifecycle evidence / gap |
|---|---|---|
| Custom logo selection | `_pickExamLogo()` uses `ImagePicker`, copies the selected file to `ProfessionalExamEditor/Branding/school_logo.<ext>`, stores the path in sheet settings, then saves the document | Replacing a logo targets the same destination filename; no prior-file deletion is visible |
| Restore default logo | Clears `logoPath` in document settings and saves | No deletion of the former custom-logo file is visible |
| Generic PDF import | Copies the selected original PDF to `ImportedPdf/Originals/<uuid>.pdf` | No later cleanup/deletion route found |
| Imported PDF page backgrounds | Writes rendered PNGs to `ImportedPdf/PageImages/<uuid>.png`, then stores paths in page elements | No cleanup route found when pages/documents are replaced or removed |
| Embedded editor-project import from PDF | Creates a unique `RestoredAssets/<uuid>/` directory; writes embedded image/PDF-background bytes and logo bytes; rewrites document paths; then adopts imported document content and saves the current editor document | Asset writes precede the document save; no compensating cleanup path for failed/abandoned imports is visible |
| Backup export | Reads image, PDF-background, and logo files and embeds their bytes in JSON | Missing referenced image/background throws; missing logo is not handled by the same explicit failure branch |
| Backup restore | Creates Images, ImportedPdf/PageImages, and Branding directories; writes each decoded asset to a new restored filename; rewrites paths; then saves each document sequentially | No rollback or cleanup of already-written assets is visible if a later asset/document fails |
| PDF export | Writes the generated PDF into the app's Exports directory | No export-file retention or cleanup route found |

The application source set shows path-based asset references inside document data. No central asset registry, reference-counting service, or document-to-asset cleanup caller was found in the tracked application Dart files. This remains an ownership/lifecycle observation for later gates; Round 2 does not assign a new policy or prescribe cleanup behavior.

### 15.4 Import, temporary-file, and recovery reconciliation

- Legacy import writes the selected database bytes to a uniquely named temporary database file, opens it read-only, and deletes that temporary file in a `finally` block after closing the old database. This is a concrete temporary-input cleanup route.
- Legacy import saves converted documents individually. The inspected path does not import legacy external image/font/logo assets.
- Backup restore writes assets before saving each reconstructed document and processes documents sequentially. Round 2 records the ordering and visible absence of a compensating cleanup path only; atomicity and failure consequences remain deferred to G3.
- PDF import copies the original PDF before attempting embedded-project reconstruction or generic page extraction. The inspected catch/reporting path does not show deletion of that copied PDF or already-written assets after a later failure.
- No dedicated startup recovery, pending-operation journal, reconciliation, or document/asset recovery entry point was found across the complete tracked application Dart source set.
- No platform source subtree exists in the fixed repository tree, so platform-specific recovery hooks cannot be assessed from this repository baseline.

**Disposition:** P-G1-R10 is upgraded to **asset creation/write paths enumerated for tracked application Dart sources; cleanup/ownership remains absent or unverified as described above**. P-G1-R12 is upgraded to **no explicit recovery entry point found within the complete tracked application Dart source boundary**. This does not prove that the operating system, SQLite, or external packages provide no lower-level recovery behavior.

### 15.5 G1 route register after Round 2

| Finding ID | Updated status |
|---|---|
| P-G1-R01 Create | Traced in Round 1 |
| P-G1-R02 Open / list | Traced in Round 1 |
| P-G1-R03 Edit / save | Traced in Round 1 |
| P-G1-R04 Document delete | Primitive exists; no app-level caller found across all 18 tracked application Dart files |
| P-G1-R05 Duplicate / copy | No document duplicate/copy route found across all 18 tracked application Dart files |
| P-G1-R06 Page operations | Add/delete traced; reorder action not found |
| P-G1-R07 Legacy import | Traced; temporary database cleanup in `finally` confirmed |
| P-G1-R08 Backup export | Traced; asset-read behavior inspected |
| P-G1-R09 Backup restore | Traced; asset writes precede sequential document saves; no compensating cleanup visible |
| P-G1-R10 Asset lifecycle | Creation/copy/write/read paths enumerated; central registry and cleanup route not found |
| P-G1-R11 PDF project import/export | Traced; original PDF and imported asset write order inspected |
| P-G1-R12 Recovery | No explicit recovery entry point found within tracked application Dart source boundary |

### 15.6 Round 2 limits and G1 status

The negative findings are bounded to the complete tracked application Dart source set and the repository tree at the fixed baseline. Dynamic behavior inside dependencies, generated code, external/platform code, and device filesystem state was not inspected. No test was run to infer runtime behavior.

**G1 remains IN PROGRESS.** Round 2 substantially closes the static Dart call-site and asset-route search boundary, but the gate is not closed: remaining indirect/external route candidates and the evidence reconciliation against all relevant source/architecture records must be completed before the G1 exit criterion is assessed. G2 remains unauthorized.


## 16. G1 execution record — Round 3: Persistence ↔ E6 ↔ Document Core route reconciliation

**Gate:** G1 — IN PROGRESS.  
**Production code baseline:** `26c8d605cc15e6157d83a03accb048e71d78f4b5`.  
**Documentation branch inspected:** `phase-2-engine-map`, before this update.  
**Method:** read-only comparison of the fixed production source baseline against the existing E6 research, Document Core functional audit, and shared-system integration edge ledger. No production code or tests were changed or executed.

### 16.1 Controlling architectural evidence distinguished from implementation evidence

The existing E6 research records an owner-approved lifecycle decision dated 2026-11-19. It is not a new decision in this Persistence audit and is not reopened here. Its established target responsibilities include stable AssetId independent of filename/path, managed app-private bytes, metadata/integrity, explicit resolution states, interrupted-picker recovery, portability, reference-aware deletion, and failure-safe restore.

The Document Core functional audit independently assigns:
- Core: canonical document state, stable document/element identity, document graph/reference validation, and final acceptance/rejection.
- E6: asset identity, physical storage, resolution, metadata, lifecycle, and garbage collection.
- Persistence: durable storage/retrieval and persistence recovery mechanics.

The same Core audit records its L1 authority as **NOT MET** and the overall Core audit as **OPEN**: no Core-owned invariant validator or sole production acceptance/rejection boundary is evidenced in the inspected current implementation. The intended authority chain is explicitly described as an architectural boundary, not a claim that the production call graph already follows it.

The shared-system integration edge ledger identifies `SYS-CORE-PERS` as a critical intended edge (admitted candidate/receipt and expected base revision to Persistence; durable revision/commit outcome back), and `SYS-PERS-E6` as the intended cross-store edge (document metadata/references versus managed bytes/catalog, staging/promotion/compensation and manifest/restore). Both remain short of implementation proof; cross-store atomicity/recovery is explicitly unresolved.

**Evidence classification:** the E6 lifecycle decision is an approved target specification; the Core/edge records describe authority and intended integration boundaries; the code findings below describe the actual fixed production baseline. None of these architectural records is treated as proof that the production implementation has adopted the target.

### 16.2 Direct-write path versus the Core acceptance boundary

At the fixed code baseline:
- `ExamEditorPage._save()` constructs an `ExamDocument` from editor-local state and calls `ExamDatabase.instance.save(_document())` directly.
- `ExamDatabase.save()` calls SQLite `insert` with `ConflictAlgorithm.replace`.
- The home-page create route calls `ExamDatabase.save(doc)` before opening the editor.
- Backup restore and legacy import also call `ExamDatabase.save(...)` directly.
- The fixed `lib/` source inventory contains no production Document Core module or Core admission/receipt call in these routes.

**G1 finding:** the inspected production persistence entry points do not demonstrate the intended Core-accepted-candidate hand-off. This is a source-level mismatch between the current call graph and the existing authority boundary, not a proposal to design that hand-off in this audit. Its obligation and failure implications are reserved for G2/G3; G1 records the route and owner boundary only.

### 16.3 E6 asset ownership versus current Persistence representation

The source and model establish:
- `ExamElement.content` stores image and PDF-background absolute file paths as strings.
- `ExamSheetSettings.logoPath` stores the custom-logo absolute path.
- `ExamDocument.toMap()` serializes these values inside `document_json`.
- SQLite stores document rows and JSON; no asset catalog/table or stable AssetId field is present in the inspected production model/database source.
- `ExamDatabase.save()` replaces the document row and has no asset registry transaction or asset-reference coordination.
- The E6 research states there is no production stable AssetId, asset catalog, or centralized resolver.

**G1 finding:** Persistence currently serializes path references supplied by the document model; it does not own or coordinate a durable asset identity/catalog lifecycle. The physical files and their lifecycle remain E6-owned under the approved architecture. Storing the paths in SQLite does not transfer that ownership to Persistence.

### 16.4 Route-by-route cross-system reconciliation

| Route | Current production route evidence | Existing E6/Core boundary comparison | G1 disposition |
|---|---|---|---|
| Custom logo import | Gallery-only picker; copies to fixed app-wide `Branding/school_logo.<ext>`; stores absolute path; saves document | E6 target requires validated managed asset with stable ID and metadata; Core stores reference, not mutable path as sole identity | Current route is path-based and does not evidence target lifecycle |
| Interrupted picker recovery | No `retrieveLostData()` call found in tracked application Dart sources | Explicitly required by the approved E6 lifecycle decision | Target obligation not evidenced in current source |
| General page-image import | Image rendering branch exists; no connected production image picker-to-page-element creation route was established | E6 owns acquisition/storage; E1 owns placement/rendering; Core validates reference closure | Rendering support must not be mistaken for a production import route |
| PDF page backgrounds | PDF importer writes PNG files to app-private PageImages and stores absolute paths in generic element content | E6 owns generated asset lifecycle; PDF & Print owns PDF extraction/rasterization; Core owns accepted document references | Distributed PDF/E6/Persistence route; no stable asset identity or coordinated commit evidenced |
| Backup export | Backup service reads path-based assets and embeds bytes; missing page image/background causes an explicit error; missing logo is not handled by the same explicit failure branch | E6 supplies referenced asset manifest/bytes; backup is shared orchestration; Core references must remain valid | Partial portability behavior; manifest/identity-based E6 route absent |
| Backup restore | Writes decoded assets to disk, rewrites paths, then saves each document sequentially | Existing edge ledger says restore must validate/stage assets before reference commit; unified cross-store compensation remains unproven | Write-before-document-save route confirmed; no unified asset/document commit or compensation evidenced |
| Embedded-project PDF restore | Writes restored assets into a unique directory, rewrites paths, returns document, then editor adopts and saves it | Same E6/Core separation applies; Persistence must store Core-accepted state | Asset staging precedes direct editor save; no Core admission or compensating cleanup evidenced |
| Logo replacement/reset | Reuses fixed destination for same extension; reset only clears stored path and saves | E6 requires reference-aware lifecycle and cleanup; a reference in another document must be considered | Cross-document alias/overwrite risk and unreferenced-file retention are supported by source |

### 16.5 Specific cross-system findings

**F-G1-16-A — Shared logo path aliasing.** The custom logo destination is app-wide and uses a fixed basename per extension. Separate document records can therefore hold the same physical path. Replacing that file through one document can change the bytes observed by another document that references the same path. This is a source-level aliasing risk already identified in E6 research; it is not a runtime reproduction.

**F-G1-16-B — No demonstrated interrupted-picker recovery.** The approved E6 decision requires startup `retrieveLostData()` recovery through the normal validation/import route. No such call was found in the complete tracked application Dart source set at the fixed baseline. Platform/plugin behavior outside tracked app source was not inspected.

**F-G1-16-C — Asset bytes and document references are committed separately.** Current import/restore paths write files and then call the document save path. The current database layer has no visible coordination with a stable asset catalog or a cross-store transaction. This confirms the route boundary; whether any individual interruption leaves a broken reference or orphan is a G3 failure-semantics question.

**F-G1-16-D — Document Core acceptance is bypassed in observed production routes.** Editor, create, legacy-import, and backup-restore paths call the database directly. No production Core acceptance/receipt is present in the inspected call paths. The intended Core authority remains the approved architectural boundary; implementation absence is recorded without redefining that authority.

**F-G1-16-E — Asset rendering is not equivalent to asset lifecycle coverage.** The generic image rendering branch does not establish a connected production image acquisition/insertion route, stable identity, reference tracking, or deletion lifecycle.

### 16.6 G1 route and boundary register after Round 3

| Finding ID | Reconciled result |
|---|---|
| P-G1-R01 Create | Direct create/save route traced; Core acceptance not present in the inspected production call path |
| P-G1-R02 Open / list | SQLite row read and model reconstruction traced; path-based asset resolution occurs through consumers |
| P-G1-R03 Edit / save | Editor-local model is serialized and directly upserted; Core admission/receipt not evidenced |
| P-G1-R04 Document delete | Database primitive exists; no app-level caller found in the complete tracked Dart source set |
| P-G1-R05 Duplicate / copy | No document duplicate/copy route found in the complete tracked Dart source set |
| P-G1-R06 Page operations | Page add/delete and editor save traced; reorder route not found |
| P-G1-R07 Legacy import | Direct document save after conversion; temporary legacy DB cleanup is present |
| P-G1-R08 Backup export | Shared service embeds path-referenced asset bytes; no stable-ID manifest/catalog evidenced |
| P-G1-R09 Backup restore | Asset writes precede sequential direct document saves; no Core admission or unified cross-store compensation evidenced |
| P-G1-R10 Asset lifecycle | E6 owns lifecycle by approved decision; current source remains distributed/path-based |
| P-G1-R11 PDF project import/export | Embedded assets restored to path-based files, then document saved through editor; no Core hand-off evidenced |
| P-G1-R12 Recovery | No explicit app-level recovery route found; E6 interrupted-picker recovery requirement also not evidenced |

### 16.7 Round 3 limits and next discovery boundary

This round reconciles existing architecture records with production source routes. It does not re-audit E6 or Document Core, does not promote proposed Core requirements to approved requirements, and does not decide implementation order. No APIs, schemas, contracts, transaction protocols, or repair plans are created.

The remaining G1 work is to reconcile all external and indirect persistence entry points that can affect this application baseline: plugin/platform lifecycle hooks, generated or dependency-owned behavior where it can be evidenced from repository manifests/source references, and all repository-level scripts/configuration that may create, replace, migrate, restore, or delete persistent state. The absence of platform source directories in the fixed tree remains a limitation and must be stated rather than guessed around.

**G1 remains IN PROGRESS.** The application Dart routes and their E6/Core ownership boundaries are now substantially reconciled, but the remaining external/indirect route boundary and G1 evidence ledger must be completed before the gate exit criterion can be assessed. G2 remains unauthorized.


## 17. G1 execution record — Round 4: Repository configuration, startup, dependency, and indirect route boundary

**Gate:** G1 — IN PROGRESS.  
**Production code baseline:** `26c8d605cc15e6157d83a03accb048e71d78f4b5`.  
**Documentation branch head before this update:** `221c2ef6bcfd64b92dccfc3dd53162da879aaaa2`.  
**Method:** read-only enumeration of the complete recursive repository tree at the fixed code baseline, followed by inspection of the application manifest, startup and home-page entry points, persistence-related services, both tracked GitHub Actions workflows, the isolated E5 PoC manifest, and repository ignore/configuration files. No workflow, script, test, build, dependency resolution, or application code was executed.

### 17.1 Repository-wide inventory and platform boundary

The recursive Git tree contains 142 entries and is not truncated. It includes the application source, assets, documentation, tests, an isolated E5 renderer PoC, and two GitHub Actions workflow files. No tracked `android/`, `ios/`, `web/`, `macos/`, `windows/`, or `linux/` platform source directory is present at this baseline. No tracked `pubspec.lock` is present. No separate root-level shell, PowerShell, Gradle, migration, database-maintenance, or asset-cleanup script was found in the enumerated tree.

**Boundary:** this establishes the tracked repository contents at the fixed commit only. It does not establish what may exist in a developer's untracked working directory, generated build output, dependency cache, or a device filesystem.

### 17.2 Startup and application re-entry

The tracked startup chain is:

1. `lib/main.dart` calls `WidgetsFlutterBinding.ensureInitialized()`.
2. It awaits `AppLocale.load()` and `AppTheme.load()`.
3. It calls `runApp(const ExamEditorApp())`.
4. `ExamEditorApp` selects `ExamHomePage` as the home route.
5. `ExamHomePage.initState()` calls `_reload()`, which reads all document rows through `ExamDatabase.instance.all()`.

The startup path therefore restores two UI preferences (language and theme) and loads the document list from SQLite. It does not show a startup scan of asset directories, interrupted-picker recovery, database integrity/reconciliation pass, pending-operation journal replay, orphan cleanup, document/asset consistency repair, or other Persistence recovery entry point.

The preference stores are limited in the inspected source to:
- `app_language` — read/write through `SharedPreferences`.
- `theme_mode` — read/write through `SharedPreferences`.

These are UI preferences, not canonical exam-document storage. The source does not evidence that SharedPreferences participates in document save transactions.

### 17.3 Dependency declarations and what they do not prove

The root `pubspec.yaml` declares the following storage/file-related dependencies and constraints:

| Dependency | Declared constraint | Source-level relevance |
|---|---|---|
| `sqflite` | `^2.4.2` | SQLite database access used by `ExamDatabase` |
| `path` | `^1.9.1` | Path construction |
| `path_provider` | `^2.1.5` | Application documents and temporary directories |
| `shared_preferences` | `^2.3.5` | Language/theme preferences |
| `image_picker` | `^1.1.2` | Image selection route identified in earlier rounds |
| `file_picker` | `^10.3.10` | Backup and legacy-file selection |
| `share_plus` | `^10.1.4` | Backup-file sharing |
| `cross_file` | `^0.3.4+2` | File abstraction used by sharing |
| `pdfx` | `^2.9.2` | PDF-related package dependency |
| `syncfusion_flutter_pdf` | `^35.1.46` | PDF processing dependency |
| `pdf` | `^3.11.3` | PDF generation dependency |
| `printing` | `^5.14.2` | PDF printing/sharing integration |
| `image` | `^4.5.4` | Image processing dependency |

The separate `poc/e5_renderer/pubspec.yaml` declares Flutter, `flutter_math_fork`, and `val_latex_flutter`; it does not declare a separate database or file-persistence subsystem.

No lockfile exists in the tracked baseline, so exact resolved package versions and transitive dependency versions cannot be established from this repository snapshot. Version constraints alone do not prove which package implementation was resolved in a prior build or what behavior occurred on a device.

The application source uses `FilePicker` with `withData: true` in backup and legacy import, and `path_provider` for app documents and temporary storage. The source-level absence of `ImagePicker.retrieveLostData()` was already established in Round 3. This round does not infer plugin-internal behavior from package declarations and does not claim that a dependency cannot perform internal cleanup or recovery.

### 17.4 Workflow and generated-platform boundary

The tracked `.github/workflows/flutter-ci.yml` is configured for:
- Pushes to `main` and `phase-2-engine-map`.
- Pull requests targeting `main`.
- Manual `workflow_dispatch`.

Its job checks out the repository, installs Flutter stable, runs `flutter create --platforms=android .` to generate an Android scaffold, edits the generated Android compile SDK and app label, resolves dependencies, runs analysis and tests, and builds a release APK. The workflow contains an explicit comment that APK artifact upload is disabled by standing project rule; no artifact-upload step is present in the inspected workflow.

The separate `.github/workflows/e5-renderer-poc.yml` is scoped to E5 PoC paths on `phase-2-engine-map` plus manual dispatch. It resolves the isolated PoC dependencies, runs its renderer tests, generates an Android scaffold inside the PoC directory, and builds a release APK. It also contains no artifact-upload step.

**Persistence disposition:** neither workflow is an application runtime persistence route. However, the main workflow can generate an Android platform scaffold during CI even though platform directories are absent from the committed source tree. This generated CI workspace is not evidence of tracked Android manifest declarations, runtime permissions, provider configuration, or a production startup recovery hook. The workflows were inspected as text only; neither was triggered or run in this audit. No APK was built or uploaded.

### 17.5 Repository-level mutation and maintenance surface

Within the complete tracked tree, the only discovered automation scripts are inline shell/Python steps inside the two workflow YAML files. Their observed operations are Flutter project scaffolding, generated Gradle/manifest text edits, dependency resolution, analysis, tests, and APK builds. No script was found that directly opens the production SQLite database, migrates document rows, rewrites asset paths, deletes stored assets, restores backup contents, or performs application-data cleanup.

The app-level data mutations remain the Dart routes already enumerated in Rounds 1–3: database create/update/delete primitives, editor saves, backup restore, legacy import, PDF import/restore, and asset file writes. Round 4 found no additional repository automation route that mutates production document or asset data.

### 17.6 Round 4 findings

**F-G1-17-A — No committed platform source/configuration.** The fixed repository tree has no platform directories. Android manifest permissions, content-provider declarations, native lifecycle hooks, and platform-specific database configuration cannot be verified from this baseline.

**F-G1-17-B — Startup is preference-load plus database-list-load, not recovery.** The inspected startup chain loads locale/theme preferences and then the SQLite document list. No explicit Persistence/E6 recovery or reconciliation route is present in tracked app source.

**F-G1-17-C — Dependency declarations do not close plugin behavior.** The required packages are declared, but no lockfile fixes their resolved versions in this baseline. Package-internal recovery, cache, permission, and native behavior remain outside the evidence established by the app manifest and Dart call sites.

**F-G1-17-D — CI generates Android scaffolding dynamically.** The main workflow generates an Android project during CI, modifies generated configuration, then analyzes/tests/builds. This does not make generated platform files part of the production source baseline. The workflow has no APK artifact upload step and was not executed.

**F-G1-17-E — No additional tracked maintenance script found.** Repository-wide enumeration found no separate migration, database editing, asset deletion, or restore script beyond the already traced application routes and workflow commands.

### 17.7 G1 route register after Round 4

| Finding ID | Round 4 disposition |
|---|---|
| P-G1-R01 Create | No new repository-level create route; existing app create path remains as traced |
| P-G1-R02 Open / list | Startup list-load path confirmed; no recovery preflight before it |
| P-G1-R03 Edit / save | No new external write route found |
| P-G1-R04 Document delete | No script/automation caller found; app-level result from Round 2 unchanged |
| P-G1-R05 Duplicate / copy | No script/automation copy route found; app-level result from Round 2 unchanged |
| P-G1-R06 Page operations | No repository script or workflow mutates page data |
| P-G1-R07 Legacy import | Existing app route remains the only discovered legacy import route |
| P-G1-R08 Backup export | Existing app route remains the only discovered backup export route |
| P-G1-R09 Backup restore | Existing app route remains the only discovered backup restore route |
| P-G1-R10 Asset lifecycle | No additional asset maintenance/cleanup script found |
| P-G1-R11 PDF project import/export | No additional repository automation route found |
| P-G1-R12 Recovery | Startup inspected; no app-level recovery/reconciliation route found; platform/plugin internals remain outside evidence |

### 17.8 Round 4 limitations and G1 status

Round 4 inspected the complete tracked tree at the fixed baseline, root and PoC manifests, application startup/home route, locale/theme preference persistence, both workflow definitions, and the repository ignore/configuration file. It did not resolve dependencies, inspect package caches or downloaded plugin source, generate platform files, inspect a device, inspect untracked local files, run workflows, or execute tests/builds.

The repository-level and tracked application-source discovery boundary is now substantially covered. The remaining uncertainty is not evidence of an additional route; it is the explicit limit of what can be established without platform sources, a dependency lockfile/package source, or authorized operational inspection. The final G1 closure pass must consolidate the four rounds, check every route family against the gate exit criterion, and list these limits without treating them as verified behavior.

**G1 remains IN PROGRESS pending a formal route-coverage reconciliation. G2 has not started and remains unauthorized.** No application code, test, build, CI run, API, schema, contract, or implementation plan was created or executed in this round.


## 18. G1 execution record — Round 5: Final route-coverage reconciliation and gate exit assessment

**Gate:** G1 — formal exit assessment.  
**Production code baseline:** `26c8d605cc15e6157d83a03accb048e71d78f4b5`.  
**Documentation HEAD before this update:** `3bcb38576d6ce4bdf014b50796dffc37f0f876d9`.  
**Method:** reconcile the twelve route families in §5 against Rounds 1–4, re-enumerate the complete tracked production Dart source set at the fixed baseline, scan all production Dart files for persistence/file-operation call sites, and recheck the code-vs-documentation compare boundary. Read-only inspection only; no application code, database, asset, test, build, CI, or device operation was executed.

### 18.1 Search-boundary count correction

The Round 2 record in §15.1 stated that the tracked application source set contained 18 Dart files under `lib/`. A fresh recursive-tree enumeration at the fixed baseline returns **19** tracked `.dart` files under `lib/` and 20 tracked Dart test files under `test/`. The 18-file count in §15.1 was therefore an inventory-count error and is corrected by this reconciliation.

All 19 production Dart files were fetched at the fixed code baseline and scanned for database access, save/delete calls, file/directory creation and mutation, picker/recovery calls, preferences, and persistence service references. The additional source inventory did not reveal a new document persistence, import, restore, deletion, duplicate, or asset-write route beyond those already traced. The application-level route conclusions below are therefore based on the corrected 19-file boundary, not the earlier count of 18.

The complete tracked tree remains non-truncated. The 20 test Dart files were inventoried at G0; tests remain unexecuted. The absence of platform source directories, the absent root lockfile, and the limits around dependency-owned/native behavior remain as stated in §17.

### 18.2 Final route-family coverage matrix

| # | Route family | Final evidence-based disposition | Coverage |
|---|---|---|---|
| 1 | Create | `ExamHomePage._create()` creates a document and saves it through `ExamDatabase.save()` before opening the editor; direct database write, no Core/Command & History call evidenced | Traced |
| 2 | Open / Load | Startup/home reload reads rows through `ExamDatabase.all()`, reconstructs `ExamDocument`, and passes the loaded object to the editor; no recovery preflight evidenced | Traced |
| 3 | Edit / Save | Editor constructs a document from local editor state and directly calls `ExamDatabase.save()`; save queue behavior is visible in the editor; Core admission is not evidenced | Traced |
| 4 | Delete | SQLite document-delete primitive exists; no application-level caller found in the corrected 19-file production Dart scan; question deletion is a different operation | Primitive only; end-to-end route not found and bounded |
| 5 | Duplicate / Copy | No document duplicate/copy entry point or call chain found in the corrected production source boundary; file copies for assets are not document duplication | Route not found and bounded |
| 6 | Page Operations | Page add/delete and question mutation/reflow lead to editor save; page reorder route not found in inspected UI/callbacks | Add/delete traced; reorder not found and bounded |
| 7 | Import | Legacy DB/XML import and PDF import (including embedded editor-project restoration and generic PDF page extraction) are traced; no additional production import route surfaced in the corrected source scan | Traced within tracked app source |
| 8 | Backup / Restore | Backup export reads document rows and referenced assets into JSON; restore writes assets then saves reconstructed documents sequentially; no Core admission or unified cross-store commit evidenced | Traced |
| 9 | Legacy Migration | Legacy database is copied to a temporary file, opened read-only, converted rows are saved individually, and temporary DB cleanup occurs in `finally`; legacy external assets are not shown as imported | Traced |
| 10 | Assets | Logo, PDF originals, rendered page backgrounds, embedded-project assets, and backup assets have their write/read paths enumerated; document references remain absolute paths; no stable AssetId/catalog/central cleanup route evidenced | Traced for observed routes; lifecycle gaps recorded |
| 11 | PDF Project | PDF export writes a PDF file and embeds editor-project JSON/assets; import either restores that payload or extracts page backgrounds, then saves the current editor document | Traced |
| 12 | Recovery | No explicit app-level startup recovery, interrupted-picker recovery, pending-operation journal, asset/document reconciliation, or orphan cleanup route found in tracked app source; platform/plugin internals remain outside evidence | No route found within stated boundary; external behavior unverified |

### 18.3 Cross-cutting route observations retained for later gates

The route inventory establishes the following current-state facts without attempting to resolve their design or failure semantics:

- Editor/create/import/restore paths write document rows directly through the database layer; a Core-accepted candidate/receipt is not evidenced in these production call paths.
- The database row contains serialized document data with absolute asset paths; the inspected production model/database source does not show a stable asset identity or asset catalog.
- Asset file writes and document-row writes occur as separate operations in the observed import/restore paths. Their interruption consequences, atomicity, idempotency, and recovery obligations remain for G3/G4/G5 as appropriate.
- Document deletion has a data-layer primitive but no discovered app-level caller; duplicate/copy and page reorder routes were not found.
- Startup loads preferences and the SQLite document list but does not show an explicit recovery/reconciliation phase.
- Existing tests are evidence candidates only. Their presence does not prove route behavior, and none was executed.

These are route and evidence findings. They do not create new requirements, assign new ownership, define failure policy, or prescribe an implementation.

### 18.4 Search limitations and explicit unknowns

The following boundaries remain unverified and are carried forward rather than treated as discovered application routes:

1. **Platform/native source:** no tracked platform directories exist at the fixed baseline. Native manifests, provider declarations, lifecycle callbacks, and platform-specific database behavior cannot be inspected here.
2. **Dependency internals:** the root `pubspec.lock` is absent. Exact resolved dependency versions and package-internal behavior (including temporary picker cache handling and native recovery) are not established by the manifest.
3. **Generated build output:** CI can generate an Android scaffold, but generated files were not produced or inspected; the workflow was not run.
4. **External runtime state:** no device filesystem, installed application data, SQLite database, operating-system cache, or untracked working-tree state was inspected.
5. **Dynamic/external consumers:** the search establishes the tracked repository call-site boundary, not hypothetical external consumers or runtime behavior not represented in tracked source.
6. **Operational outcomes:** no failure injection, concurrency exercise, crash/restart test, restore test, or runtime verification was performed. These are not G1 route-discovery prerequisites and remain outside the current authorization.

### 18.5 G1 exit-criterion assessment

The G1 exit criterion in §5 requires that all material route families be documented, or that undiscovered routes be explicitly identified with their search limits and evidence gaps recorded.

Assessment against that criterion:

| Exit check | Result |
|---|---|
| All twelve defined route families accounted for | PASS — each is traced or explicitly bounded as not found |
| Create/open/edit durable read/write paths identified | PASS |
| Delete and duplicate/copy gaps bounded against the corrected full production Dart tree | PASS |
| Page add/delete/reorder status distinguished | PASS |
| Import, backup, restore, legacy, PDF, and asset file routes reconciled | PASS |
| Recovery search boundary and missing route recorded | PASS |
| Repository workflows/configuration and startup path included | PASS |
| Platform, dependency, generated-output, and external-runtime limits explicit | PASS |
| Evidence tied to fixed code baseline; no runtime behavior inferred from tests or dependency declarations | PASS |

**G1 EXIT ASSESSMENT: PASS — STORAGE ROUTE DISCOVERY CLOSED.**

This is a route-discovery closure only. It means the material routes in the defined scope have been traced, or their absence and search boundaries have been recorded. It does **not** mean that the routes are correct, safe, atomic, complete, recoverable, compliant with existing architecture decisions, or ready for implementation. The direct-write/Core gap, asset lifecycle gaps, delete/duplicate gaps, recovery absence, and cross-store uncertainty remain open findings for their relevant later audit gates.

**G0: CLOSED. G1: CLOSED. G2: NOT STARTED.** No G2 ownership adjudication, G3 failure-semantics assessment, G4 schema/lifecycle assessment, G5 integration assessment, or G6 overall Persistence audit closure is performed by this record. No design, API, schema, contract, implementation plan, code change, test, build, CI run, or device operation is authorized by closing G1. Any next gate requires a separate explicit continuation decision under the project audit controls.


## 19. G2 execution record — Ownership & Architecture

**Gate:** G2 — Ownership & Architecture.  
**Assessment status:** **ASSESSMENT COMPLETE / EXIT CRITERION NOT MET.**  
**Production code baseline:** `26c8d605cc15e6157d83a03accb048e71d78f4b5`.  
**Documentation reference HEAD before this record:** `960c638d5f63718aa061ee069b159e415092afe3`.  
**Plan blob immediately before this update:** `2a78501b5ea3f796a061202e989bbcbe94dff9d9`.  
**Method:** five read-only assessment rounds, followed by a cross-round consistency review against the approved architecture decisions, the shared-system edge ledger, the Document Core evidence register, the engine map, and the Persistence/Command & History audit records. No application code, database, asset, test, build, CI workflow, or device operation was executed.

### 19.1 G2 mandate and assessment boundary

G2 was conducted to identify existing ownership, authority boundaries, and material ownership contradictions. It was an audit, not a design exercise. The five rounds did not create or approve APIs, schemas, interfaces, technical contracts, transaction protocols, recovery mechanisms, or implementation plans. Findings below describe the evidence and current gaps; they must not be interpreted as newly approved engineering requirements.

The code baseline was fixed at `26c8d605cc15e6157d83a03accb048e71d78f4b5`. The documentation-only update at `960c638d5f63718aa061ee069b159e415092afe3` did not change application code. A comparison of the five principal production files against the fixed code baseline confirmed matching blob identities at the reference HEAD:

| Production file | Blob SHA at code baseline and reference HEAD |
|---|---|
| `lib/models/exam_document.dart` | `3c66573780d71ad7ac8b9b61fceddb81a7534cd1` |
| `lib/data/exam_database.dart` | `5f30513263c4ba2f590436e06f084b65e43f0e5c` |
| `lib/data/backup_service.dart` | `304d595c89871e8f42ba301863e8a103be9b3a55` |
| `lib/features/exams/exam_home_page.dart` | `e175fc5f509b62f0be48d6c944d03f4b05e84544` |
| `lib/features/editor/exam_editor_page.dart` | `fa121a1df84291e5c92ce5b176aa2c25bf3540f5` |

This establishes that the G2 findings refer to the same inspected production-code snapshot as G0/G1; it does not establish runtime behavior.

### 19.2 Round 1 — Ownership inventory and approved-decision comparison

The round compared the observed model and persistence paths with the existing records, including `PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md` (DC-ADM-001), `DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md` (DIR-DC-001), the Document Core precedence decision record, `PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md`, and `PHASE-2_DOCUMENT_CORE_EVIDENCE_TRACEABILITY_REGISTER.md`.

| Identity/version concern | Architectural ownership recorded by the audit | Evidence-based production observation |
|---|---|---|
| Document ID | Document Core | UUID v4 creation is present; independent application-level uniqueness enforcement was not evidenced in the inspected routes |
| Page ID | Document Core | `ExamPage` has no independent Page ID |
| Page order | Document Core | Order is derived from list position; no independent order identity/field was evidenced |
| Question/part identity | E7 | `questionGroupId` and visual split metadata exist, but do not establish a complete logical identity model |
| Asset identity | E6 | No stable independent Asset ID was evidenced; paths and logo-related settings are used |
| Document Revision | Persistence | No Revision field was evidenced in `ExamDocument` or the `exams` table |
| Document Schema Version | Document Core | `schemaVersion` defaults to 1 |
| Database Schema Version | Persistence | SQLite database version is 2, with an observed v1→v2 upgrade |
| Engine payload version | Respective engine / shared versioning boundary | No explicit engine-payload version was evidenced in `ExamElement` |

The inspected create/save routes do not show a Document Core admission gate. The precedence document is a proposal/sequence awaiting project-owner approval and was not treated as an approved implementation order. DC-ADM-001 and DIR-DC-001 were treated as approved architectural decisions for comparison, not as permission to implement.

### 19.3 Round 2 — Core, Persistence, E6, and save-authority boundaries

The round distinguished semantic acceptance, durable storage, and asset lifecycle responsibilities.

**Ownership boundary established from the existing architecture records:**

- **Document Core:** coordinates validation and owns the final candidate acceptance/rejection decision.
- **E1–E7:** own semantic validation within their respective domains.
- **Persistence:** owns durable transactions, storage integrity, persistence-level concurrency, and recovery/indeterminate storage outcomes. It must not independently declare document semantics valid.
- **E6:** owns asset identity, binary content, metadata, references, and asset lifecycle.
- **Command & History:** coordinates operation lifecycle and history publication; it is not the durable storage authority.

**Observed production paths and gaps:**

- `exam_editor_page.dart` constructs a document from local editor state and calls `ExamDatabase.save()` directly; no Core admission receipt/gate was evidenced in that path.
- `backup_service.dart` reconstructs document data and writes asset files before invoking document persistence.
- PDF import copies/creates files and page images before the complete document save is established.
- The inspected paths do not prove that the exact candidate stored is the same candidate accepted by Core.
- Image/background files are external to SQLite while their paths are serialized in document JSON. No stable AssetId/catalog or unified asset-state model (available/missing/corrupt) was evidenced.
- No complete coordination evidence was found for staging-to-final asset promotion, compensation after a file write succeeds but document save fails, interrupted restore recovery, or safe deletion based on references across documents/history.

Additional observed risk points include shared fixed-name logo files, PDF project restoration creating a new file per asset reference without demonstrated preservation of shared-asset identity, missing comprehensive compensation on PDF import failure, restore writing assets before the document, and database-row deletion without demonstrated asset-reference analysis. These are static source observations, not claims that a failure was reproduced on a device.

### 19.4 Round 3 — Version domains and data lifecycle

The audit kept the following concepts separate because they serve different ownership and lifecycle purposes:

- Document Schema Version.
- SQLite Database Schema Version.
- Document Revision.
- Candidate Identity.
- Content Fingerprint.
- Operation ID.
- Engine Payload Version.

Observed evidence:

- `ExamDocument.schemaVersion` defaults to 1 and is stored in the database `schema_version` column; it was not evidenced inside `document_json`.
- `fromMap()` does not show version-directed document transformation.
- SQLite uses database version 2 and includes an observed v1→v2 migration adding the `grade` column.
- No complete, evidenced document-schema migration chain was found.
- Document Revision is absent from the inspected production model/table.
- Candidate Identity, Content Fingerprint, and Operation ID were not evidenced as independent production fields/records in the inspected paths.
- Explicit Engine Payload Version was not evidenced in `ExamElement`; the observed representation uses `type`, `content`, and general properties.
- The Document Core evidence register classifies the schema-evolution criterion C-L2-C as PARTIAL / NOT MET.

The round therefore records distinct version/identity gaps. It does not prescribe a versioning design or assert that unapproved technical details are already binding contracts.

### 19.5 Round 4 — Ownership consistency across document lifecycle routes

The round checked ownership and authority against create, edit, page, question, delete, restore, embedded PDF project, and legacy-import paths.

| Lifecycle route | Observed behavior and ownership gap |
|---|---|
| Create | `ExamHomePage._create()` creates a UUID and saves directly to SQLite without an evidenced Core gate |
| Edit | Editor builds `ExamDocument` from local state and saves directly; no accepted-candidate binding was evidenced |
| Add page | Adds an `ExamPage` and saves; no independent Page ID was evidenced |
| Delete page | Removes the page and its contents then saves; fate of logical questions spanning/associated with the page is not fully evidenced |
| Delete question | Removes question-group elements then saves; no integrated History/Undo route was evidenced in the inspected path |
| Delete document | A SQLite primitive exists, but no application-level caller was found in the inspected files; end-to-end deletion lifecycle remains unestablished |
| Backup restore | `ConflictAlgorithm.replace` can replace a record with the same identity; no explicit conflict decision was evidenced, creating tension with DIR-DC-001's prohibition on silent identity replacement |
| Embedded PDF project restore | Destination document identity is retained while pages/elements are taken from the source; a complete remapping of question/element identities and references was not evidenced |
| Embedded project assets | A new file is created per asset reference; preservation of shared asset identity across multiple references was not evidenced |
| Legacy import | A derived identifier is used and an existing row may be replaced on re-import; no Operation ID/source-operation history and compatibility-version record was evidenced |
| Delete and asset cleanup | No complete reference-aware asset cleanup or protection against deleting an asset still used by another document was evidenced |
| Cross-store writes | No unified coordination/compensation was evidenced for successful file write followed by failed document persistence |
| Command & History integration | No complete production integration was evidenced for the inspected edit/delete lifecycle paths |

These are evidence-bounded observations. They do not establish that every possible caller or runtime side effect was exhaustively exercised.

### 19.6 Round 5 — Cross-round evidence reconciliation and ownership findings

The final round reconciled the five G2 rounds against the following authoritative project records:

- `PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md`
- `DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md`
- `PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md`
- `PHASE-2_DOCUMENT_CORE_EVIDENCE_TRACEABILITY_REGISTER.md`
- `PHASE-2_PERSISTENCE_AUDIT_EXECUTION_PLAN.md`
- `PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md`
- `UPDATED_PHASE_2_ENGINE_MAP_RESEARCH.md`

The ownership picture supported by the reviewed records is:

| Concern | Responsible system/engine |
|---|---|
| Document identity, page identity, page order, final admission decision | Document Core |
| Domain-specific semantic validation | E1–E7 within their respective scopes |
| Question/part identity, semantic ordering, grades | E7 |
| Asset identity, metadata, bytes, references, lifecycle | E6 |
| Durable Revision, concurrency, transactions, persistence recovery | Persistence |
| Operation coordination, Undo/Redo history | Command & History |
| Visible page numbering, page flow, layout fragmentation | Page Flow |
| Shared output generation | PDF & Print |

The audit identified the following material gaps and contradictions:

1. No unified Core admission gate is evidenced in the inspected production write paths.
2. Independent Page ID is absent from the observed page model.
3. Document Revision and compare-and-swap (CAS) behavior are not evidenced in the production model/storage path.
4. Stable AssetId and a central asset registry/lifecycle are not evidenced.
5. Coordination of asset writes with document references, including failure compensation/recovery, is not established.
6. Document schema evolution and rejection/handling of unsupported versions are not fully evidenced.
7. Restore identity conflict behavior via `ConflictAlgorithm.replace` is in tension with the approved no-silent-replacement decision in DIR-DC-001.
8. Restore/import identity remapping and preservation of shared asset references are not fully evidenced.
9. Unified integration of persisted edits/deletes with Command & History is not established in the inspected paths.
10. Several lifecycle questions remain open, including missing/corrupt asset handling, page-identity migration, and historical compatibility.

### 19.7 G2 exit-criterion assessment

The G2 exit criterion in §5 requires that no essential responsibility be ownerless, no authority be ambiguously shared, and no material ownership contradiction remain unresolved.

| Exit check | Assessment |
|---|---|
| Major ownership domains can be assigned from existing architecture records | PASS — Core, E1–E7, E6, Persistence, Command & History, Page Flow, and PDF & Print boundaries are identifiable |
| Observed production paths conform to the recorded authority boundaries | NOT MET — direct persistence writes without evidenced Core admission remain |
| Identity/version ownership is fully represented in production evidence | NOT MET — Page ID, Revision, stable AssetId, and explicit payload-version evidence are absent |
| Cross-store asset/document lifecycle responsibility is unambiguous and operationally evidenced | NOT MET — coordination, compensation, reference-safe deletion, and recovery remain unresolved |
| Restore and replacement behavior is consistent with approved identity decisions | NOT MET — silent replacement risk remains in tension with DIR-DC-001 |
| Cross-system operation/history boundaries are fully evidenced | NOT MET — end-to-end Command & History integration is not established |
| No material ownership contradiction remains unresolved | NOT MET — the contradictions and gaps above remain open |

**G2 ASSESSMENT: COMPLETE. G2 EXIT CRITERION: NOT MET. G2 IS NOT CLOSED.**

This status means the five assessment rounds and cross-round reconciliation are complete, but the gate's formal exit condition has not been satisfied. The findings must remain visible and be carried forward to the relevant later audit gates or explicit owner decisions. Completion of the assessment is not equivalent to resolving the findings, approving a design, or authorizing implementation.

### 19.8 Carry-forward register — unresolved matters

| Finding | Carry-forward subject | Audit disposition |
|---|---|---|
| G2-O01 | Bind Core admission to the exact persisted candidate | Open; assess existing obligations/failure semantics in G3 |
| G2-O02 | Page ID and migration of existing page identity | Open; retain for relevant Core/schema/lifecycle review |
| G2-O03 | Document Revision and stale/concurrent save behavior | Open; assess existing obligations in G3 |
| G2-O04 | Asset identity/catalog and asset/document coordination | Open; carry to G3/G4/G5 as applicable |
| G2-O05 | Missing/corrupt asset state and reference-safe deletion | Open; carry to lifecycle/integration assessment |
| G2-O06 | Document schema compatibility and unsupported-version handling | Open; carry to G4 |
| G2-O07 | Restore identity collision and silent replacement tension with DIR-DC-001 | Open; carry to G3/G4 |
| G2-O08 | Identity remapping and shared-asset preservation on embedded restore | Open; carry to G4/G5 |
| G2-O09 | Durable outcome boundary with Command & History | Open; carry to G3/G5 |
| G2-O10 | Historical compatibility and operation provenance for legacy re-import | Open; carry to G4 |

This register is a tracking summary of audit findings, not a new contract, implementation backlog, or approved solution.

### 19.9 G2 evidence and limitations

The code observations are tied to production baseline `26c8d605cc15e6157d83a03accb048e71d78f4b5`. The five production file blob SHAs are recorded in §19.1. The cross-document comparison used the project records listed in §19.6. No line-number citations are asserted here; the record identifies the exact source paths and baseline rather than inventing line ranges.

The assessment was static and read-only. It did not execute tests, builds, CI, APK workflows, device operations, failure injection, concurrency tests, restore tests, or runtime verification. The findings describe what was and was not evidenced in the inspected repository snapshot; absence of source evidence is not represented as proof of a reproduced runtime failure.

### 19.10 Gate state and authorization boundary

- G0: CLOSED.
- G1: CLOSED.
- G2: **ASSESSMENT COMPLETE / EXIT CRITERION NOT MET / NOT CLOSED.**
- G3: NOT STARTED.

G3 is not started by this record. Any continuation requires a separate explicit decision under the audit controls. The work remains audit-only: no API, schema, contract, transaction protocol, recovery design, implementation plan, code change, test, build, CI run, APK artifact upload, or device operation is authorized by this G2 record. Design, contract definition, construction, and implementation remain deferred until audits of all five shared systems are complete and the project owner separately authorizes that next activity.

### 19.11 G2-C1 Exit Reconciliation — Round 1: Core admission and Persistence save authority

**Scope:** Reconcile G2-O01 only: whether the absence of a unified Core admission gate in the inspected production write paths represents an unresolved ownership contradiction or an implementation-conformance gap.

**Authoritative evidence reviewed:**
- `PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md` (DC-ADM-001): Document Core is the sole final accept/reject authority; Persistence may store an accepted document only when the exact candidate is bound to a valid Core admission decision. Core admission is distinct from database commit.
- `PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md` §§3.1, 3.3 and 4: Core owns admission; Persistence owns durable revision/commit/recovery; engines do not write directly to the database.
- G2 source assessment in §§19.3–19.6: inspected editor and restore paths call Persistence without evidenced Core admission gating.

**Ownership reconciliation:**
- Document Core owns the final semantic/document-wide admission decision.
- E1–E7 retain domain validation within their respective ownership boundaries.
- Persistence owns durable storage, transaction integrity, persistence-level concurrency and recovery.
- These are distinct responsibilities; the approved records do not assign the same final authority to both systems.

**Finding:** The direct-save paths are a production conformance/evidence gap against the approved admission boundary. They do not, by themselves, establish that ownership of admission or durable storage is undefined or conflicting.

**G2-C1 disposition for G2-O01:** `NOT A G2 OWNERSHIP-CLOSURE BLOCKER`; classify as `IMPLEMENTATION / OBLIGATION EVIDENCE GAP — CARRY TO G3`. G3 must assess the existing accepted-candidate and exact-candidate persistence obligations against the implementation. No repair, API, contract, protocol or implementation design is authorized in this round.

**G2-C1 cumulative status:** 1 of 10 findings reconciled. No G2 closure decision is made by this individual round. G2 remains `ASSESSMENT COMPLETE / EXIT CRITERION NOT MET / NOT CLOSED` pending the remaining reconciliations and final exit check.

**Change boundary:** Documentation-only audit record. No application code, database, schema, assets, tests, CI, builds, APK workflows or device operations were changed or executed.

### 19.12 G2-C1 Exit Reconciliation — Round 2: Page identity ownership (G2-O02)

**Scope:** Reconcile G2-O02 only: whether the absence of a stable Page ID in the inspected production model leaves page-identity ownership unresolved, or is an implementation/identity-migration evidence gap under an already-defined owner boundary.

**Authoritative evidence reviewed:**
- `DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md` §1: the normalized ownership map assigns Document/Page identity and Page order to Document Core; E1 owns page-space/placement/interaction; Page Flow owns pagination/reflow and page-bound fragments.
- The same document §3: Page identity is independent of page order and survives reorder/reflow unless the Page itself is deleted/recreated.
- The same document §4: Core owns Page stable identity, membership, uniqueness and explicit order; E1 owns geometry; Page Flow owns pagination.
- The same document §14.1: project-owner approval explicitly assigns Page IDs to Core, unique within the owning Document, opaque and issued by their owning authority.
- `PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md` §2: Page Flow coordinates pagination/fragmentation and does not mint replacement semantic identities.
- Production baseline `26c8d605cc15e6157d83a03accb048e71d78f4b5`, file `lib/models/exam_document.dart` (blob `3c66573780d71ad7ac8b9b61fceddb81a7534cd1`): `ExamPage` contains width, height, imported-PDF state and elements, but no independent Page ID; `ExamDocument.pages` is an ordered list.

**Ownership reconciliation:**
- Document Core owns Page identity, membership, uniqueness and canonical Page order.
- E1 owns page-space geometry and visual interaction, not Page identity.
- Page Flow owns pagination, reflow and page-bound fragments; it does not replace canonical Page identity with fragment identity.
- Persistence stores/retrieves the accepted document representation; its storage of page data does not transfer Page identity ownership to Persistence.

**Finding:** The approved ownership boundary is explicit and the project owner approved the Page ID issuer/scope. The absence of Page ID in the production `ExamPage` model and reliance on list position are implementation gaps. Migration of existing page identity and proof across reorder/reflow/save/restore remain evidence obligations; no migration algorithm or physical schema is approved by this round.

**G2-C1 disposition for G2-O02:** `NOT A G2 OWNERSHIP-CLOSURE BLOCKER`; classify as `IMPLEMENTATION / IDENTITY-MIGRATION EVIDENCE GAP — CARRY FORWARD` to the relevant Document Core/schema/lifecycle audit. Do not create Page IDs, design a migration, or define APIs/contracts in this audit.

**G2-C1 cumulative status:** 2 of 10 findings reconciled. G2 remains `ASSESSMENT COMPLETE / EXIT CRITERION NOT MET / NOT CLOSED`; no gate closure decision is made by this individual round.

**Change boundary:** Documentation-only audit record. No application code, database, schema, assets, tests, CI, builds, APK workflows or device operations were changed or executed.

### 19.13 G2-C1 Exit Reconciliation — Round 3: Document Revision and CAS (G2-O03)

**Scope:** Reconcile G2-O03 only: establish the approved owner of Document Revision and compare the existing production model/storage behavior with the already-recorded revision, concurrency, and stale-write obligations. This is an evidence assessment only; it does not define a Revision algorithm, CAS API, transaction protocol, schema, or implementation design.

**Reference baseline:** production code baseline `26c8d605cc15e6157d83a03accb048e71d78f4b5`; branch `phase-2-engine-map`.

**Authoritative architecture evidence reviewed:**
- `DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md` §4 assigns **Revision** to Persistence and states that Core binds the expected revision to admission while Persistence owns generation/sequence and durable concurrency. The document is a project-owner-approved design baseline, not implementation evidence or authorization to implement.
- `PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md` (DC-ADM-001) §§1–3 assigns Persistence storage integrity, durable transactions, concurrency control and technical consistency. It requires candidate revision/version binding and commit-time concurrency/transaction semantics that prevent a check-then-write race (TOCTOU). It explicitly leaves the exact revision model and transaction/API mechanism unresolved.
- `PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md` §2 assigns Persistence exact admitted-candidate storage and durable revision/commit/recovery; Core admission and durable commit remain separate authorities.

**Production source evidence reviewed:**
- `lib/models/exam_document.dart`, blob `3c66573780d71ad7ac8b9b61fceddb81a7534cd1`: `ExamDocument` contains `schemaVersion` (default 1), but no Document Revision field. `schema_version` is serialized as document schema metadata; it is not evidence of a mutable document Revision or concurrency token.
- `lib/data/exam_database.dart`, blob `5f30513263c4ba2f590436e06f084b65e43f0e5c`: the `exams` table has no Revision column. `save(ExamDocument)` calls `db.insert('exams', document.toMap(), conflictAlgorithm: ConflictAlgorithm.replace)`. The inspected method has no expected-Revision argument, stale-version predicate, compare-and-swap condition, or read/compare/write guard.
- `test/exam_database_test.dart`, blob `ba6d2cb891d960a97018935f355ebd8c39875ae8`: the existing SQLite integration test explicitly expects a second save with the same document ID to replace the row. It covers create/save/reopen/update/delete, but contains no stale-write rejection, expected-Revision mismatch, CAS, or concurrent-save assertion. The test source was inspected only; it was not executed.
- The previously traced editor, backup-restore and legacy-import routes converge on `ExamDatabase.save()`; the existing route record describes backup restore as replacing same-ID rows. No alternate Revision-aware production write path was evidenced in the inspected route set.

**Ownership reconciliation:**
- Document Core owns candidate admission and binds the accepted candidate to its expected revision/version; this does not make Core the durable Revision generator or storage concurrency owner.
- Persistence owns durable Revision generation/sequence and the storage-level concurrency decision. It must preserve the distinction between an accepted candidate and a durably committed candidate.
- Command & History coordinates operation lifecycle and history publication; it does not own durable Revision or replace Persistence's commit decision.
- Therefore, the owner boundary is explicit in the approved architecture records. The absence of Revision/CAS in the inspected production path is an implementation/conformance and evidence gap, not an ownerless-responsibility finding.

**Finding — G2-O03:**
1. **Ownership clarity:** PASS. Revision generation/sequence and durable concurrency are assigned to Persistence; Core's role is expected-revision/candidate binding.
2. **Production Revision representation:** NOT EVIDENCED. No Document Revision field or database Revision column appears in the inspected model/table.
3. **Stale-write prevention / CAS:** NOT EVIDENCED. The inspected save path performs unconditional same-ID replacement without an expected-version comparison.
4. **Concurrent-save safety / TOCTOU prevention:** NOT EVIDENCED in the inspected production path. No source evidence demonstrates an atomic conditional write or equivalent guard.
5. **Test evidence:** INSUFFICIENT. Existing test source verifies replacement semantics, not stale-write rejection or concurrent conflict behavior. No tests were run.
6. **Scope limitation:** This is a static, baseline-bound source assessment. It does not claim that a race or data-loss incident was reproduced at runtime, nor does it prove the behavior of uninspected external/platform components.

**G2-C1 disposition for G2-O03:** `NOT A G2 OWNERSHIP-CLARITY BLOCKER`; classify as `PRODUCTION IMPLEMENTATION / CONCURRENCY-EVIDENCE GAP — CARRY TO G3`. G3 must assess the already-existing stale-save, Revision/CAS and TOCTOU obligations against production behavior and available evidence. No new protocol, API, schema, algorithm, test, or implementation plan is created by this round.

**G2-C1 cumulative status:** 3 of 10 findings reconciled (G2-O01, G2-O02, G2-O03). This individual round does not close G2 or satisfy its exit criterion. Remaining findings and the formal gate assessment remain open.

**Change boundary:** Documentation-only audit record. No application code, database, schema, assets, tests, CI, builds, APK workflows or device operations were changed or executed.

## 19.14 G2 closure reconciliation — authoritative addendum (2026-12-02)

**Purpose:** Synchronize this Persistence audit record with the subsequently completed, user-approved G2 — Ownership & Architecture closure. This addendum is documentation reconciliation only. It does not alter the historical evidence or claim that implementation gaps have been repaired.

**Authority and precedence:** The canonical gate-level disposition is recorded in [PHASE-2_OWNERSHIP_AND_ARCHITECTURE_AUDIT_CLOSURE_RECORD.md](PHASE-2_OWNERSHIP_AND_ARCHITECTURE_AUDIT_CLOSURE_RECORD.md), approved on 2026-12-02. Where the earlier assessment in §§19.7–19.10, or the cumulative status text in individual §§19.11–19.13, says that G2 is not closed or that its exit criterion is not met, that wording is a historical snapshot and is superseded by this addendum and the canonical closure record. The source observations in those earlier sections remain historical evidence; they are not erased or reclassified as repaired.

### 19.14.1 Final G2 gate status

| Gate | Final result | Meaning |
|---|---|---|
| G2-C1 — Exit Reconciliation | COMPLETE — 10/10 | O01–O10 reconciled; implementation gaps remain assigned to later gates |
| G2-C2 — Critical Boundary Reconciliation | CLEAR — 3/3 | Core↔Persistence, Persistence↔E6, and Persistence↔Command & History have distinct owners |
| G2-C3 — Ownership Completeness | PASS | Seven engines, five shared systems, and cross-cutting responsibilities reviewed |
| G2-C4 — Exit Criteria Verification | PASS | O05 and O08 resolved at architecture/ownership level; implementation proof deferred |
| G2-C5 — Closure Record | APPROVED | User-approved closure record exists in the repository |

**Final disposition: G2 — OWNERSHIP & ARCHITECTURE AUDIT: CLOSED.** Closure is limited to ownership, authority boundaries, and architecture. It does not establish production conformance, implementation completeness, operational safety, or implementation order.

### 19.14.2 O05 — Asset/document consistency

**Architecture/ownership disposition:** `RESOLVED AT ARCHITECTURE LEVEL — IMPLEMENTATION DEFERRED`.

- E6 owns AssetId, asset metadata, managed bytes/variants, asset references, integrity domain, and asset lifecycle.
- Document Core owns document-graph/reference validation and final candidate acceptance.
- Persistence owns durable document/database storage, storage transactions, and persistence recovery.
- Command & History coordinates a compound operation where its operation lifecycle requires it; this does not transfer asset or storage ownership.

**Remaining implementation evidence — not an unresolved ownership decision:**
- Consistency across asset staging/finalization, Core acceptance, and durable document commit.
- Missing/corrupt asset handling and detection of dangling or invalid references.
- Reference-safe deletion and protection against deleting an asset while live or unresolved references remain.
- Failure compensation and recovery when asset writes succeed but document persistence fails, or when restore is interrupted.

**Owners and later gates:** E6 owns asset lifecycle and asset-state evidence; Persistence owns durable transaction/recovery evidence; Document Core owns admission and document-reference integrity evidence. Assess the relevant failure/atomicity obligations in Persistence G3, asset serialization/restore/lifecycle coverage in G4, and cross-system coordination in G5, together with the corresponding E6 and Document Core audit gates. No single system may be assumed to guarantee cross-store atomicity by itself.

### 19.14.3 O08 — Identity remapping during restore/import/copy

**Architecture/ownership disposition:** `RESOLVED AT ARCHITECTURE LEVEL — IMPLEMENTATION DEFERRED`.

- Restoring the same document preserves its identities.
- A same-ID conflict requires an explicit replace-existing or recover-as-independent-copy outcome; silent merge or replacement is not permitted.
- Replacing destination content preserves the destination Document ID and assigns new identities to transferred document-owned content.
- Copy/import constructs a complete old-to-new identity map before persistence and re-links dependent relationships.
- Each domain owner issues identities for its own entities; E6 alone decides whether assets are shared under existing AssetIds or copied under new AssetIds.
- Persistence stores the resulting accepted state; storage responsibility does not make it the issuer or semantic owner of those identities.

**Remaining implementation evidence — not an unresolved ownership decision:**
- Complete remapping across all owned entities and dependent/cross-owner references on every applicable restore/import/copy route.
- No stale source IDs, unintended aliases, duplicate IDs, or dangling relationships after transfer.
- Correct E6 share-versus-copy behavior and preservation of asset relationships.
- Safe failure and retry behavior without partial remaps, duplicate effects, or silent replacement.

**Owners and later gates:** Document Core owns Document identity and document-graph acceptance; each engine owns identities in its semantic domain; E6 owns AssetId and asset share/copy decisions; Persistence owns durable storage and recovery. Assess serialization, compatibility, and restore/import coverage in G4 and cross-system behavior in G5, alongside the relevant Core, E6, and engine audits. Do not infer an implementation algorithm, ID encoding, or automatic asset-copy policy from the architectural decision alone.

### 19.14.4 Critical boundary results relevant to Persistence

G2-C2 found the following boundaries CLEAR:

1. **Document Core ↔ Persistence:** Core owns semantic validation and final candidate acceptance; Persistence owns durable storage, durable Revision/CAS, migrations, and persistence recovery. The absence of an enforced Core admission gate in inspected production paths remains an implementation/conformance gap.
2. **Persistence ↔ E6 Assets:** E6 owns asset identity, metadata, bytes, variants, references, integrity, and lifecycle; Persistence owns database transactions and durable Revision. Cross-store finalization, compensation, and recovery remain implementation work.
3. **Persistence ↔ Command & History:** Persistence owns durable commit, Revision/CAS, storage, and persistence recovery; Command & History owns operation lifecycle, reversible commands, Undo/Redo, history publication, and cursor. Delivery/acknowledgement/reconciliation implementation evidence remains open.

These findings establish separated ownership. They do not certify that the current production paths implement the required coordination.

### 19.14.5 Carry-forward and audit boundary

The earlier G2 findings remain visible as implementation/evidence work, not open ownership blockers. In particular, O05 and O08 must remain tracked with the owners and later gates stated above; they must not be marked functionally implemented or operationally verified.

This addendum does not:
- start Persistence G3 or any other gate;
- authorize APIs, schemas, contracts, transaction/recovery designs, code changes, migrations, tests, builds, CI, APK workflows, or device operations;
- decide the implementation order of the engines or shared systems;
- close the deferred grade-grid issues.

Any next gate or design/implementation activity requires its own explicit project-owner authorization under the existing audit controls.

**Change boundary:** Documentation-only synchronization of the Persistence audit record with the approved G2 closure. No application source, database, schema, assets, tests, CI, builds, APK workflows, or device operations were changed or executed.

### Round-1 verified source inventory — continuation (2026-12-02)

This continuation records the source-authority checks completed in this pass. It is a source-register update only; it does not assess implementation conformance or close Round 1.

| Source | Verified status and exact relevant scope | G3 use / limitation |
|---|---|---|
| `docs/architecture/PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md` (DC-ADM-001), §§1–7 | Owner-approved architectural principle. §1 separates Core admission from Persistence durable commit; §§2–4 define exact-candidate binding and producer-path coverage; §6 states required proof; §7 limits approval. | Authority for P-01 and related P-02/P-03 boundaries. Does not select concrete receipt/API, fingerprint, revision schema, transaction mechanism, or authorize implementation. |
| `docs/architecture/DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md` (DAC-DC-001), §§1–4, 9.1–9.3, 12, 14, and “Owner-approved design decisions” / Round 1 approval | Owner-approved engineering design baseline, design only. §§14 and approval record settle OPEN-DAC-03…07 policy direction; OPEN-DAC-01/02 are resolved at design level. | Authority for design-level exact candidate, revision/CAS, commit outcomes, retry reconciliation, serialization fingerprint, E6 staging/compensation and batch policy. Implementation, owner-specific validator contracts, and evidence remain outstanding. |
| `docs/architecture/DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md` (DIR-DC-001), §§1–4, 8–11 | Project-owner-approved design baseline, implementation not authorized. §§3, 8 and 10–11 cover identity invariants, restore/copy/import/delete and retry-safe identity remapping; §§9–10 retain lifecycle/retention and compatibility open items. | Authority only for the explicitly approved identity/lifecycle design boundaries in P-05/P-06/P-09. Recommendations and open questions in the proposal are not approved requirements. |
| `docs/architecture/PHASE-2_OWNERSHIP_AND_ARCHITECTURE_AUDIT_CLOSURE_RECORD.md`, §§2–3 | User-approved G2 closure, ownership/architecture only. §§3.2–3.4 establish Core↔Persistence, Persistence↔E6 and Persistence↔Command & History boundaries and carry implementation evidence forward. | Authority for owner assignment and carry-forward classification; not proof of conformance, runtime delivery, or cross-store atomicity. |
| `docs/architecture/PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md`, §§1–2, 3.2, 3.6–3.7 | Integration map / partial consolidated pass. Its status vocabulary distinguishes approved principle/specification from unverified implementation; §2 sets the Core, Command & History, Persistence, E6 and output boundaries. | Cross-system context for P-04/P-08. A ledger row or required acceptance evidence is not proof that the path exists or passed. |
| This Persistence plan, §§2, 5 (G3), 6, 19.14 and current G3 draft | Governing audit scope and recorded carry-forwards; G2 closure supersedes historical G2-not-closed wording as stated in §19.14. | Defines audit questions/scenarios and boundaries, not a new Persistence implementation contract. |

**Source-discovery boundary:** This pass verified the named authority records and their status, and reconciled their exact section scopes with P-01–P-09. It did not establish that the repository contains no other approved decision or requirement. Remaining Round-1 work is to finish the bounded authority inventory against the applicable approved records and record any additional source or explicit “none found within inspected scope” result. Do not infer requirements from unapproved proposals, source code, tests, or audit questions.

**Round-1 disposition remains:** SOURCE REGISTER IN PROGRESS — NOT COMPLETE. No P-01–P-09 conformance conclusion is made. Implementation evidence remains deferred to the subsequent P-specific rounds.

**Change boundary:** Documentation-only source-register continuation. No application code, database, schema, assets, tests, CI, builds, APK workflows, or device operations were changed or executed.

### Round-1 authority inventory — bounded cross-record check (2026-12-02)

This pass checked the remaining directly relevant architecture/audit records and the repository's top-level documentation directories for additional approved Persistence authority. The check is bounded to the current `phase-2-engine-map` records identified below; it is not a claim that every historical conversation or every repository file has been exhaustively reviewed.

| Record | What it establishes for G3 | Authority classification |
|---|---|---|
| `DOCUMENT_CORE_IMPLEMENTATION_PRECEDENCE_DECISION.md`, §§3.5, 4–5, 7, 11–12 | Persistence stores accepted state; it does not independently validate or accept mutations. The Core-admission principle is reiterated, while migration/recovery and document/asset consistency remain future definition/evidence work. | Historical sequencing/precedence record plus explicitly approved DC-ADM-001 reference. Use the current DC-ADM-001 and DAC-DC-001 for controlling admission details; do not treat the earlier research findings as new Persistence requirements. |
| `PHASE-2_FOUR_SHARED_SYSTEMS_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md`, §§2.1–2.2 and 4 (PERS-PLAN-01 onward) | Consolidates Persistence ownership and implementation-definition obligations: accepted-state commit, revision/concurrency, serialization, recovery, migration, backup/restore, and cross-system boundaries. | Audit/implementation-definition matrix, not an independent owner-approved technical contract. Its requirements trace to REQ-DATA-005 and approved Core/ownership decisions; open decisions remain open. |
| `PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md`, §§3, 4, 6.2, 7–8 | Defines CS-02 audit scope, evidence discipline, requirement IDs, cross-system questions, and required acceptance evidence. It labels the relevant requirements/dependencies unverified. | Governing shared-system audit register for scope and traceability; not proof of behavior or authority to invent a transaction/recovery policy. |
| `PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md`, §§2, 5, 7–8 and G0/G1 discovery record | Establishes the Command & History boundary with Persistence and records unresolved save/reopen, history-lifetime, stale-state and cross-system questions. | Adjacent-system audit plan. Its unresolved questions are not approved Persistence decisions; use only to identify cross-system obligations and owners. |
| `docs/requirements/REQUIREMENTS_SPEC.md` and `docs/requirements/EXAM_TEMPLATE_LAYOUT_REQUIREMENTS.md` | The inspected requirement files do not establish additional Persistence commit, revision/CAS, serialization, recovery, asset-consistency or retention policy beyond the architecture/audit records already listed. | User/product requirements context only; no additional G3 authority found in these two files. |

**Bounded inventory result:** No additional approved Persistence-specific decision was identified in the directly relevant architecture records and the two requirement files inspected in this pass. The sources that do govern G3 are now cross-referenced above and in the P-01–P-09 map. This is a bounded result, not an assertion that no other decision exists anywhere in repository history or uninspected material.

**Remaining Round-1 boundary:** The authority inventory is sufficiently mapped to proceed to source/evidence mapping, but Round 1 is not declared complete here: the register still needs the final source-to-observable-evidence references and an explicit completeness review against the full P-01–P-09 obligation list. No implementation conformance assessment is made in this pass.

**Change boundary:** Documentation-only authority inventory. No application code, database, schema, assets, tests, CI, builds, APK workflows, or device operations were changed or executed.



### Round-1 source-to-observable-evidence map — continuation (2026-12-02)

**Purpose:** Map each P-01–P-09 obligation to the implementation artifacts and observable evidence to inspect in its later assessment round. This is a navigation/evidence plan, not a finding about conformity. A target listed here is not yet evidence that the behavior exists. Exact call-chain locations must be recorded from the pinned code baseline when each P-specific round begins.

| Obligation | Implementation source locations to inspect | Observable evidence sought later | Round-1 status / boundary |
|---|---|---|---|
| P-01 Accepted Candidate | Candidate creation/edit/import/restore entry points; Core admission boundary; all Persistence write entry points. Previously recorded starting points: `lib/data/exam_database.dart` and `lib/models/exam_document.dart`; complete producer/write call chains remain to be traced. | Evidence that the persisted payload is the same candidate Core accepted, including identity/version binding and all applicable producer routes; test-source assertions may show intended coverage only. | Entry-point starting files known; full call-chain map deferred to P-01. |
| P-02 Revision & CAS | Document model and serialization; database schema/DAO; every write/update path; any Revision generator or expected-version comparison. Recorded starting points: `lib/models/exam_document.dart`, `lib/data/exam_database.dart`. | Durable Revision representation and generation; conditional stale-write rejection; concurrent-write guard; source-level and existing test assertions. | Prior G2 inspection recorded no Revision field/column or CAS in the inspected save path. This is carry-forward evidence, not a fresh P-02 assessment. |
| P-03 Atomic Commit | Persistence transaction boundaries and all writes participating in save; database helper/DAO; any document/asset staging or compensation code. | Exact transaction scope; which mutations commit or roll back together; observed failure-path evidence available in source/tests/records. | Exact write/asset call chains and atomicity claims remain to be traced; do not infer cross-store atomicity. |
| P-04 Commit Outcome | Persistence save return/result/error paths; callers in Command & History; acknowledgement/publication/reconciliation paths. | Distinguishable durable success, definite failure, and indeterminate outcome handling; evidence for lost acknowledgement and caller reconciliation. | Caller and outcome path locations not yet enumerated; locate during P-04, without defining a new result contract. |
| P-05 Idempotency | Operation entry points and retry paths for save, restore, import, copy, and replacement; identity assignment/remapping; duplicate/conflict handling. | Evidence of retry behavior and duplicate-effect prevention where approved; identity preservation/remapping and explicit conflict outcomes. | Exact operation-key/deduplication mechanisms are not presumed; route/source locations to be discovered. |
| P-06 Serialization Integrity | `ExamDocument` model and `toMap/fromMap` or equivalent serialization; nested page/element/engine payload serializers; schema/version conversion paths. | Field and relationship preservation; admitted-versus-serialized payload comparison; round-trip assertions and handling of unsupported/missing data. | Model starting point known; complete serializer inventory and any fingerprint/canonicalization implementation remain to be mapped. |
| P-07 Recovery | Database initialization/open and error handling; save/restore/import recovery paths; backup/restore services; migration/recovery code and recovery-related tests. | State after interrupted/failed operations; recovery decisions and evidence; distinction between source assertions and runtime proof. | Concrete recovery source locations and available evidence not yet inventoried. |
| P-08 Asset Consistency | E6 asset store/service; asset staging/finalization/deletion; document asset-reference serialization; Persistence save/restore paths and cross-store compensation. | Asset bytes/metadata/reference consistency; missing/corrupt/dangling reference handling; partial failure and recovery evidence. | Ownership is established, but source paths and cross-store sequence remain to be traced; no atomicity assumption. |
| P-09 Delete & Lifecycle | Document delete, duplicate/copy, restore/import/replace routes; asset-reference cleanup; retention/purge implementation and policy records. | Identity and reference outcomes; delete side effects; restore/copy conflict handling; retention behavior only where an approved policy exists. | Exact lifecycle source paths remain to be inventoried; unresolved retention policy must remain an owner question, not an inferred requirement. |

**Evidence discipline for the next rounds:** For each row, record the baseline commit and exact file/function or call-chain location before drawing a conclusion. Separate (1) approved authority, (2) static implementation evidence, (3) existing test/CI source or records, and (4) runtime evidence. Under current authorization, only source/record inspection is permitted; no tests, CI, builds, APKs, or device operations are to be run. If an expected artifact cannot be located, record the search boundary and mark it `Not found / Unverified`; do not fill the gap by inference.

**Round-1 completeness check:** The authority side is mapped for all nine obligation IDs. The evidence-source side now has an explicit inspection target for all nine IDs, with exact call-chain locations intentionally left open where not yet verified. Round 1 is **not complete**: before closure, perform a final completeness review against the full P-01–P-09 list and ensure every remaining source-location unknown is explicitly recorded. P-specific conformity assessment may begin only after that review closes Round 1.

**Change boundary:** Documentation-only evidence-navigation map. No application code, database, schema, assets, tests, CI, builds, APK workflows, or device operations were changed or executed.


### Round-1 completeness review — obligation and failure-scenario coverage (2026-12-02)

**Review question:** Does the Round-1 register account for every P-01–P-09 obligation and every failure scenario explicitly listed under G3, without converting an audit question into a new requirement?

#### A. Obligation coverage

| ID | Authority source mapped | Later evidence target mapped | Unresolved items explicitly retained | Completeness result |
|---|---|---|---|---|
| P-01 | DC-ADM-001; DAC-DC-001 | Core admission, producer routes, Persistence write paths | Concrete production receipt/binding and full call chains | Covered as a Round-1 category |
| P-02 | DAC-DC-001 OPEN-DAC-02; DC-ADM-001; G2 ownership closure | Model, schema/DAO, write paths, revision/CAS evidence | Baseline-specific implementation locations and assertions | Covered as a Round-1 category |
| P-03 | DC-ADM-001; DAC-DC-001 §§9.1–9.3 and DAC-05 | Transaction/write boundaries, asset staging and compensation | Exact transaction and cross-store behavior | Covered as a Round-1 category |
| P-04 | DAC-DC-001 §§9.3, 12; integration edge ledger | Persistence result paths and Command & History acknowledgement/publication | Actual runtime reconciliation and caller chain | Covered as a Round-1 category |
| P-05 | DIR-DC-001 approved identity decisions; DAC-DC-001 DAC-04 | Retry, restore/import/copy, identity and conflict paths | General retry behavior and any operation-key mechanism not approved | Covered as a Round-1 category |
| P-06 | DC-ADM-001; DAC-DC-001 OPEN-DAC-01 | Serializers, canonicalization/fingerprint, round-trip and snapshot evidence | Exact serializer inventory and implementation proof | Covered as a Round-1 category |
| P-07 | DAC-DC-001 DAC-05; G2 closure record | Database open/error, recovery, restore and migration paths | Runtime crash/restart proof and unlocated recovery paths | Covered as a Round-1 category |
| P-08 | G2 closure §§3.2–3.4; DAC-DC-001 DAC-05 | E6 asset paths, document references, staging/finalization/compensation | Cross-store consistency and failure recovery | Covered as a Round-1 category |
| P-09 | DIR-DC-001 §§3, 8, 10–11; G2 closure §19.14.2 | Delete/copy/restore/import/replace and asset cleanup paths | Retention/purge authority and exact implementation paths | Covered as a Round-1 category |

#### B. Required failure-scenario coverage

| G3 scenario | Obligation(s) primarily implicated | Evidence target already mapped? |
|---|---|---|
| Failure before a transaction begins | P-03, P-04, P-07 | Yes — transaction entry, error/outcome path, recovery path |
| Failure during a write | P-03, P-04, P-07 | Yes — write/transaction boundary and failure handling |
| Successful write with lost success acknowledgement | P-04, P-05 | Yes — commit result, caller acknowledgement and retry reconciliation |
| Re-submission of an operation already applied | P-05, P-04 | Yes — retry routes, identity/conflict handling and result reconciliation |
| Attempt to save an old Revision | P-02, P-03 | Yes — expected-revision comparison and conditional write path |
| Two concurrent save attempts | P-02, P-03 | Yes — concurrency guard and transaction boundary |
| Interruption while saving a document with assets | P-03, P-07, P-08 | Yes — document/asset sequence, compensation and recovery |
| Asset write succeeds but document write fails | P-03, P-07, P-08 | Yes — E6 staging/finalization and Persistence failure path |
| Document write succeeds but acknowledgement to coordinator fails | P-04, P-05 | Yes — durable outcome, acknowledgement and reconciliation path |
| Backup restoration fails after partial restore | P-03, P-05, P-07, P-08, P-09 | Yes — restore route, partial state, retry, asset and identity handling |

#### C. Completeness determination and remaining blockers

The obligation inventory covers all nine named G3 families, and the evidence-navigation map provides an inspection target for each. The ten G3 failure scenarios are also mapped to the relevant obligations and later evidence targets. No additional P-family or failure scenario is missing from the plan's explicit G3 lists.

This is **category-level completeness only**. It does not mean that exact production symbols, call chains, test assertions, or runtime evidence have been located. Those belong to the P-specific inspection rounds and must be recorded against a pinned code baseline.

Two Round-1 prerequisites remain open:

1. **Baseline linkage:** The plan requires a separate code-baseline commit SHA and documentation-baseline SHA (G0 and evidence rules). The current Round-1 additions identify the branch and documentation revision, but do not yet record a verified code-baseline SHA for all later implementation evidence. This must be supplied from the approved G0 baseline record or explicitly marked unverified with its search boundary.
2. **Exact evidence-source references:** The map names source families and known starting files, but complete repository paths/symbols/call chains for P-01–P-09 are not yet verified. These unknowns are now explicitly deferred to their respective P-specific rounds; they must not be represented as already located.

**Round-1 disposition:** OBLIGATION AND SCENARIO COVERAGE REVIEW — PASS; ROUND 1 — STILL OPEN. The register is complete at the level of obligation categories and scenario coverage, but Round 1 cannot be closed until the code-baseline linkage is resolved/recorded and the remaining source-location unknowns are explicitly reconciled under the G0 evidence rules. No P-01–P-09 conformity assessment has begun.

**Next permitted step:** Resolve the G0 baseline reference and record the evidence boundary. After that, perform the final Round-1 exit check. Do not begin P-01 assessment before Round 1 is formally complete.

**Change boundary:** Documentation-only completeness review. No application code, database, schema, assets, tests, CI, builds, APK workflows, or device operations were changed or executed.


---

## G3 Round 1 — Baseline and initial implementation-location reconciliation (2026-12-02)

**Status:** WORKING DRAFT — ROUND 1 REMAINS OPEN. This addendum resolves the baseline-SHA item and records precise, baseline-bound candidate locations for the initial P-01–P-09 evidence map. It does not assess conformance, establish runtime behavior, or close any P-family.

### A. Code baseline confirmed

The fixed production code baseline is the G0 baseline recorded in §§13.1 and 13.14-A:

`26c8d605cc15e6157d83a03accb048e71d78f4b5`

The current branch `phase-2-engine-map` was compared against that commit. GitHub compare reports 29 commits ahead, zero behind, and only two changed paths:
- `docs/architecture/PHASE-2_OWNERSHIP_AND_ARCHITECTURE_AUDIT_CLOSURE_RECORD.md` (added)
- `docs/architecture/PHASE-2_PERSISTENCE_AUDIT_EXECUTION_PLAN.md` (modified)

No production source, test, dependency manifest, workflow, or fixture path differs from the fixed code baseline in this comparison. The code baseline therefore remains valid for source inspection; the current branch HEAD is a documentation revision, not a replacement code baseline.

**Evidence:** G0 §§13.1, 13.14-A; current compare `26c8d605cc15e6157d83a03accb048e71d78f4b5...phase-2-engine-map`.

### B. Exact baseline-bound candidate source locations

The following locations were fetched at the fixed code baseline. Line numbers refer to that commit, not to the moving documentation HEAD.

| P-family / route | Exact baseline source location | What the location identifies | Evidence limit |
|---|---|---|---|
| P-01 Accepted Candidate | `lib/data/exam_database.dart` L47–51; callers include `lib/data/backup_service.dart` L107 and `lib/data/legacy_import_service.dart` L189 | The current save entry point and two identified import/restore callers | Does not show Core admission, receipt binding, or exact accepted-candidate enforcement |
| P-02 Revision & CAS | `lib/data/exam_database.dart` L47–51; database initialization L10–38 | Current persistence write and database setup are identified for targeted review | No Revision/CAS behavior is established by this location inventory; absence requires bounded route/source analysis, not inference from this method alone |
| P-03 Atomic Commit | `lib/data/exam_database.dart` L47–51; schema/open/upgrade setup L10–38 | Current document write call and database initialization/migration entry points | Does not establish transaction scope, atomicity across assets, or failure behavior |
| P-04 Commit Outcome | `lib/data/exam_database.dart` L47–51; import callers in backup L107 and legacy import L189 | Current save API returns `Future<void>`; identified caller boundaries | Signature alone does not establish durable acknowledgement, definitive failure, or indeterminate-outcome handling |
| P-05 Idempotency | `lib/data/exam_database.dart` L47–51; backup import loop/call L58–109; legacy import/save L31–202 | Current replacement write and identified repeated import paths | Does not establish operation identity, deduplication, or retry reconciliation |
| P-06 Serialization Integrity | `lib/models/exam_document.dart` L26–57; `lib/data/exam_database.dart` L47–51 | Document map/JSON serialization and reconstruction, plus the storage write | Does not establish canonicalization, fingerprint verification, or round-trip integrity |
| P-07 Recovery | `lib/data/backup_service.dart` L58–110; `lib/data/legacy_import_service.dart` L31–202; `lib/data/exam_database.dart` L10–38 | Existing backup import, legacy import, and DB open/upgrade entry points | Does not establish crash recovery, interruption recovery, or restoration to a verified last-known-good state |
| P-08 Asset Consistency | `lib/data/backup_service.dart` L15–55 and L58–105; `lib/models/exam_document.dart` L26–57 | Backup asset extraction/reconstruction and document serialization paths | Does not establish cross-store atomicity, asset ownership, integrity verification, or compensation |
| P-09 Delete & Lifecycle | `lib/data/exam_database.dart` L59–62; backup import L58–110; legacy import L31–202 | Current document delete method and import/replacement paths | Does not establish lifecycle policy, retention, purge, copy semantics, or all callers |

**Revision-bound source identities (from G0 §13.2):**

| Source | Baseline blob SHA |
|---|---|
| `lib/data/exam_database.dart` | `5f30513263c4ba2f590436e06f084b65e43f0e5c` |
| `lib/data/backup_service.dart` | `304d595c89871e8f42ba301863e8a103be9b3a55` |
| `lib/data/legacy_import_service.dart` | `aff4d54e89d826a980d6fb562aacc8a5ca6cdde9` |
| `lib/models/exam_document.dart` | `3c66573780d71ad7ac8b9b61fceddb81a7534cd1` |
| `lib/data/exam_pdf_export_service.dart` | `2070f34d6647238741094df9eb55190e0f90d0bc` (adjacent output source; ownership is not presumed) |

### C. Round-1 reconciliation

- **Baseline SHA:** RESOLVED — fixed code baseline confirmed from G0.
- **Code/documentation separation:** RECONFIRMED — current branch changes after the baseline are limited to two architecture documents.
- **Initial implementation locations:** IDENTIFIED — baseline-bound candidate files and line ranges are now recorded for P-01–P-09.
- **Conformance findings:** NOT MADE — these references identify where subsequent targeted inspection should begin; they are not proof that any obligation is met or violated.
- **Remaining source-map work:** verify any additional direct/indirect callers and cross-system source references needed to make the obligation-to-evidence map complete. Keep route tracing within the later authorized route-discovery scope; do not turn this round into P-01 behavior assessment.
- **Tests:** inventory only; none executed.
- **Change boundary:** documentation-only. No application code, database, schema, tests, CI, builds, APKs, or device operations were changed or run.

**Round-1 disposition:** BASELINE ITEM RESOLVED; INITIAL CODE LOCATIONS RECORDED; SOURCE-TO-OBLIGATION MAP STILL REQUIRES FINAL COMPLETENESS REVIEW. ROUND 1 NOT CLOSED. No P-01–P-09 conformance review is authorized by this addendum.


---

## G3 Round 1 — Final source-map reconciliation and exit decision (2026-12-02)

**Decision: ROUND 1 CLOSED — OBLIGATION / AUTHORITY / EVIDENCE-SOURCE REGISTER ONLY.**  
**G3 remains IN PROGRESS. P-01–P-09 conformance assessment has not started.**  
This dated reconciliation supersedes the earlier open prerequisites in the Round-1 completeness review above. Historical entries are retained as the sequence of work, not silently rewritten.

### 1. Two distinct baselines recorded

| Baseline | Immutable reference | Purpose |
|---|---|---|
| Production code baseline | Commit `26c8d605cc15e6157d83a03accb048e71d78f4b5`; tree SHA `26c8d605cc15e6157d83a03accb048e71d78f4b5` | All implementation line references below are pinned to this code revision |
| Documentation snapshot used for this exit review | Persistence-plan commit `0c5d6445a2e40a9d165eee8526f278fc67509678`; document blob SHA `0cb3d197e129b0ccffc39400bb0e1bb2e8361dd3` | Identifies the exact plan revision reviewed before this exit-decision update |

The code baseline and documentation snapshot are intentionally separate. The current branch HEAD must not be substituted for the fixed code baseline. G0 §13.14-A remains the authority for the production baseline.

### 2. Bounded production-source scan and exact known call sites

The complete repository tree at the fixed code baseline was fetched: 114 tracked entries, `truncated=false`. All 19 production Dart files under `lib/` were fetched and scanned for Persistence service references, document serialization, database writes/deletes, backup/restore, legacy import, and PDF export. The following are the verified call sites and source symbols relevant to G3:

| P-family | Exact source locations at code baseline | What is established for the source register | Still unverified / deferred |
|---|---|---|---|
| P-01 | `lib/data/exam_database.dart` `ExamDatabase.save` L47–51; callers: `lib/features/exams/exam_home_page.dart` `_create` L34–45, `lib/features/editor/exam_editor_page.dart` `_save` L91–110, `lib/data/backup_service.dart` `importBackup` L58–109 (save at L107), `lib/data/legacy_import_service.dart` `pickAndImport` L31–202 (save at L189) | Four producer/write routes are located in the scanned production Dart tree | No production Core admission/receipt binding was located in the 19-file `lib/` inventory. Exact accepted-candidate enforcement remains unverified; assess in P-01 |
| P-02 | `lib/models/exam_document.dart` `ExamDocument` fields and `toMap/fromMap` L4–57; `lib/data/exam_database.dart` schema/open/upgrade L10–38 and `save` L47–51 | Model, schema, and write entry point are located | The approved Revision/CAS design must be compared with actual source in P-02; no conformance finding is made here |
| P-03 | `lib/data/exam_database.dart` `save` L47–51; backup asset writes and subsequent document save in `lib/data/backup_service.dart` `importBackup` L58–109 | Database write and one multi-step asset/document restore route are located | Exact transaction boundary, rollback, staging, and cross-store compensation remain unverified; assess in P-03 |
| P-04 | `lib/data/exam_database.dart` `save` L47–51; UI caller `lib/features/editor/exam_editor_page.dart` `_save` L91–123; backup and legacy caller locations above | Current save signature and identified caller error/success handling are located | Durable outcome reconciliation and Command & History acknowledgement/publication paths were not located in the production Dart inventory; record as unverified for P-04 |
| P-05 | Backup retry/conflict path: `lib/data/backup_service.dart` `importBackup` L58–109; legacy identity assignment and save: `lib/data/legacy_import_service.dart` L31–202; replacement write: database L47–51 | Import/restore and replacement paths are located | General retry identity, operation-key/deduplication, and exactly-once effect evidence remain unverified; assess in P-05 |
| P-06 | `lib/models/exam_document.dart` `ExamDocument.toMap/fromMap` L26–57; nested `ExamPage` and `ExamElement` serializers L170–240 | Primary document and nested model serialization locations are identified | Full payload/engine serializer inventory and approved canonicalization/fingerprint comparison remain for P-06 |
| P-07 | `lib/data/exam_database.dart` database open/create/upgrade L10–38; `lib/data/backup_service.dart` `importBackup` L58–110; `lib/data/legacy_import_service.dart` `pickAndImport` L31–202 | Database initialization, backup restore, and legacy import/recovery-adjacent routes are located | Crash/restart recovery, partial-restore recovery, and last-known-good proof remain unverified; assess in P-07 |
| P-08 | `lib/data/backup_service.dart` `exportBackup` L15–55 and `importBackup` L58–105; `lib/data/exam_pdf_export_service.dart` `export` and `_buildEmbeddedProjectPayload` L18–102; document asset references in `lib/models/exam_document.dart` L26–57 | Backup and PDF asset serialization/embedding routes are located | E6-owned asset-store entry points, reference lifecycle, cross-store consistency and compensation are not established by these Persistence-adjacent files; assess with E6 evidence in P-08 |
| P-09 | Database deletion primitive `lib/data/exam_database.dart` `delete` L59–62; no caller of `ExamDatabase.delete` was found in the 19 production Dart files scanned; restore/replacement routes are listed under P-05 | Delete primitive and import/replace candidates are located; direct production delete-call absence is bounded to scanned `lib/` Dart files | Copy/duplicate, retention/purge, asset cleanup, and any non-Dart/platform or indirect delete routes remain unverified; assess in P-09 |

**Additional producer/adjacent routes:** PDF import reconstruction in `lib/features/editor/exam_editor_page.dart` includes `ExamDocument.fromMap` at L274; PDF export is initiated at L315 and delegated to `ExamPdfExportService.export`. This is an adjacent document import/export path, not evidence that PDF export commits the document to Persistence.

### 3. Existing test-source evidence map — source inspection only

The fixed repository tree contains 20 Dart test files. The following five persistence/serialization/import-export test sources were fetched and their relevant assertions located. None was executed.

| Test source | Exact relevant locations | Evidence category / limit |
|---|---|---|
| `test/exam_database_test.dart` | L30; save/reopen/update/delete assertions L53–80 | SQLite CRUD and reopen assertions; not executed and not proof of runtime behavior in this audit |
| `test/exam_document_test.dart` | Round-trip L8–79; question identity L82–108; PDF attachment L123–147; side fields L149–171 | Model and embedded-PDF serialization assertions; not database transaction or crash-recovery proof |
| `test/models/exam_document_test.dart` | Serialization L7–41; editable imported content L45–76; legacy defaults L78–101 | Model serialization/compatibility assertions; not executed |
| `test/legacy_document_fixtures_test.dart` | Legacy round-trips L19–104; PDF page-size assertions L107–145 | Fixture compatibility and PDF serialization assertions; not backup-import service or recovery proof |
| `test/exam_pdf_export_integration_test.dart` | Export and payload assertions L12–90 | PDF export and embedded asset-payload assertions; not cross-store commit atomicity |

The other 15 test files in the complete tree are named under `test/engine_poc/`, `test/math_symbol_picker_test.dart`, `test/question_layout_test.dart`, `test/question_template_picker_test.dart`, and `test/widget_test.dart`. Their existence is inventoried, but they were not classified as Persistence evidence in this pass. Any relevant indirect assertion discovered later must be added to the P-specific evidence ledger. G0 §13.3 remains the complete test-file inventory and SHA record.

### 4. Explicitly bounded unknowns and carry-forward owners

| Unknown / not located in this source pass | Search boundary and evidence status | Carry-forward |
|---|---|---|
| Core admission receipt / accepted-candidate binding in production | Not located in the complete 19-file production Dart inventory; no claim is made about uninspected external/native/indirect integrations | P-01; Core owns admission authority, Persistence owns durable enforcement evidence |
| Revision/CAS implementation and transaction enforcement | Model/schema/save locations identified; design authority exists, implementation conformance not assessed | P-02 / P-03; Persistence |
| Command & History acknowledgement and indeterminate-outcome reconciliation | No corresponding production module/call path located in the scanned `lib/` tree | P-04; Persistence and Command & History boundary |
| General retry/deduplication mechanism | Import/restore paths identified; no universal mechanism inferred | P-05; Persistence, with Core identity/receipt boundary |
| Full canonical serializer/fingerprint coverage | Primary document/page/element serializers identified; other engine payload serializers not fully inventoried | P-06; Core/Persistence boundary |
| Crash/restart recovery and platform-specific persistence behavior | Dart database open and import routes identified; native/platform source behavior not established by this G3 pass | P-07; Persistence |
| E6 asset store and cross-store compensation | Persistence-adjacent backup/PDF paths identified; E6-owned lifecycle and failure recovery not established here | P-08; E6/Core/Persistence shared boundary |
| Copy/duplicate, retention/purge and all delete routes | Database delete primitive found; no direct caller in scanned production Dart files; non-Dart and indirect routes remain outside this scan | P-09; lifecycle owners under approved ownership register |

These are deliberately recorded as evidence gaps or bounded non-discoveries, not as new requirements and not as findings that the implementation is defective. The P-specific rounds must resolve what can be established and retain any remaining unknown with its owner.

### 5. Round-1 exit criteria review

| Exit item | Result | Basis |
|---|---|---|
| All nine obligations P-01–P-09 identified | PASS | Existing authority map and source-to-evidence table |
| Authoritative sources mapped, or missing authority explicitly retained | PASS | Source verification addenda and explicit authority boundaries |
| Production evidence locations identified at the fixed code baseline | PASS WITH BOUNDED UNKNOWNs | Full 19-file `lib/` Dart scan, exact symbols/call sites above, and unknown register |
| Existing relevant test sources identified and their limits stated | PASS WITH BOUNDED UNKNOWNs | Complete 20-file test inventory; five relevant test sources inspected; remaining 15 explicitly classified by inventory location, not treated as proof |
| Ten listed G3 failure scenarios mapped to P-family evidence targets | PASS | Earlier Round-1 scenario coverage table; no scenario added or removed |
| Unresolved decisions, source gaps, ownership and later assessment route recorded | PASS | §4 above and approved ownership/architecture records |
| Separate code and documentation baselines recorded | PASS | §1 above |
| No P-specific conformance finding or new contract created | PASS | Scope boundary maintained throughout |

**Round-1 exit decision:** All Round-1 deliverables are present. Remaining exact implementation behavior, indirect/platform routes, and runtime proof are explicitly bounded and assigned to the relevant P-specific assessment or dependency owner. These are not blockers to closing the *source-register round*; they remain blockers to any claim of P-family conformance and must be addressed in the later rounds.

**ROUND 1: CLOSED — SOURCE REGISTER ONLY.**  
**G3: IN PROGRESS / NOT CLOSED.**  
**P-01–P-09: NOT YET ASSESSED.**

### 6. Change boundary

Documentation-only update. No application source, database, schema, assets, tests, CI, builds, APKs, or device operations were changed or executed. Test files were read only; no tests were run.


---

## G3 Round 2 — P-01 to P-04 initial source assessment (2026-12-02)

**Status:** WORK IN PROGRESS — NOT CLOSED.  
**Scope:** Accepted-candidate admission, Revision/CAS, atomic commit, and commit outcome.  
**Evidence baseline:** Production code commit `26c8d605cc15e6157d83a03accb048e71d78f4b5` (G0 fixed baseline).  
**Authority baseline:** DC-ADM-001 and owner-approved design baseline DAC-DC-001, as identified in Round 1.  
**Boundary:** Static source and existing test-source inspection only. No tests, CI, build, APK, device operation, or code change.

### 1. P-01 — Accepted Candidate

**Approved obligation**
- DC-ADM-001 §§1–4: Core alone issues the final admission decision; producers cannot self-certify; Persistence must commit only the exact candidate bound to valid Core admission.
- DAC-DC-001 §§2, 5–7, 9–10: the accepted snapshot/receipt must be bound to the exact candidate, and all four producer families (create, editor mutation, Legacy Import, Backup Restore) must pass through Core.
- The approved design does not require a particular Dart API or receipt representation to be inferred from the existing source.

**Observed production source**
- `lib/data/exam_database.dart`, `ExamDatabase.save`, L47–51: accepts a raw `ExamDocument` and passes `document.toMap()` directly to SQLite. There is no receipt/admitted-candidate parameter in this method.
- `lib/features/exams/exam_home_page.dart`, `_create`, L34–45: constructs a new `ExamDocument` and calls `ExamDatabase.instance.save(doc)` directly.
- `lib/features/editor/exam_editor_page.dart`, `_save`, L91–110: constructs the current document snapshot and calls the same raw save method directly.
- `lib/data/legacy_import_service.dart`, `pickAndImport`, L31–202 (document save at L189): converts a legacy record into an `ExamDocument` and saves it directly.
- `lib/data/backup_service.dart`, `importBackup`, L58–109 (document save at L107): reconstructs a document from backup data and saves it directly after asset extraction.
- The fixed-baseline scan fetched all 19 production Dart files under `lib/`; no production Document Core admission coordinator or admission-receipt hand-off was located in that scanned production tree. This is a bounded source discovery result, not a claim about uninspected external/platform code.

**Assessment**
- **NOT DEMONSTRATED / MATERIAL GAP AGAINST APPROVED DESIGN.** The four named producer families are visibly connected to a raw-document Persistence write, and the Persistence API itself does not express an admission capability.
- This is stronger than a mere missing test: the inspected public save signature and its direct callers show no receipt-gated boundary on these paths.
- The source does not establish that the exact candidate accepted by Core is the one committed; in the inspected production tree, no Core admission step is evidenced at all.
- This assessment does not prescribe an implementation solution or declare the final project architecture closed.

**Existing test-source evidence**
- `test/exam_database_test.dart` L30–80 exercises raw save, read-back, close/reopen, same-ID replacement and delete. It contains no admission receipt, Core acceptance, or bypass assertion.
- `test/exam_document_test.dart` L8–79 exercises model serialization round-trip; it is not admission evidence.
- These are authored test sources only; neither was executed in this audit.

**Carry-forward:** Confirm the complete write-call graph and record this finding in the P-01 evidence ledger. The 19-file production Dart scan is the stated boundary; no assumption is made about non-Dart/native integrations.

### 2. P-02 — Revision & Compare-and-Swap

**Approved obligation**
- DAC-DC-001 owner-approved OPEN-DAC-02 / “Persisted revision and compare-and-swap” and §9.2 establish the design baseline: Persistence-owned `DocumentRevision = (generationId, sequence)`, expected-base-revision comparison, and conflict rather than silent stale overwrite.
- DC-ADM-001 §3 requires concurrency/transaction semantics preventing a check-then-write race. The concrete database mechanism remains a design choice, not a pre-existing implementation fact.

**Observed production source**
- `lib/models/exam_document.dart` L4–57: `ExamDocument` carries `id`, metadata, `schemaVersion`, pages and sheet settings; no persisted `DocumentRevision`, generation ID, sequence, expected base revision, or admission receipt field is present in this model.
- `lib/data/exam_database.dart` L10–38: the `exams` table stores `id`, title, subject, grade, created_at, schema_version and document_json; no Revision/generation/sequence column is defined in the inspected schema or upgrade path.
- `ExamDatabase.save` L47–51 uses `ConflictAlgorithm.replace` on the document ID. The inspected method has no expected-revision argument, conditional update predicate, or compare-and-swap check.
- The baseline source inventory found no other production Dart write method that adds a Revision/CAS check to this save path.

**Assessment**
- **NOT DEMONSTRATED / MATERIAL GAP AGAINST APPROVED DESIGN.** The approved Revision/CAS design is not represented in the inspected model, schema, or save signature. The current same-ID write is replacement-based and does not show stale-write rejection.
- A same-ID replacement test is not a CAS test. It proves the intended replacement behavior of the current API, not protection from an older writer overwriting a newer revision.
- No claim is made about SQLite's internal statement atomicity; the finding concerns the absence of the approved application-level expected-revision comparison and concurrency guard in the inspected path.

**Existing test-source evidence**
- `test/exam_database_test.dart` L53–80 proves save/read-back/reopen and same-ID replacement assertions at source level. No concurrent writers, stale base revision, or conflict preservation scenario appears in that test.
- Test source was read only; no execution result is claimed.

**Carry-forward:** Record schema/model/write-path inventory and verify whether any indirect writer or migration path exists beyond the fixed 19-file `lib/` scan. No Revision/CAS mechanism is inferred from the row ID or SQLite replace mode.

### 3. P-03 — Atomic Commit

**Approved obligation**
- DC-ADM-001 §§1, 3 and 6–7 assign durable transaction/storage integrity to Persistence and require race-safe commit verification.
- DAC-DC-001 §§9.1–9.3 and DAC-05 establish commit-bound receipt/revision verification and recovery/asset coordination as approved design direction. They do not claim that SQLite and filesystem writes share one atomic transaction.

**Observed production source**
- `lib/data/exam_database.dart` L47–51: the document save consists of obtaining the database and issuing one `insert` with `ConflictAlgorithm.replace`. No explicit multi-step transaction, receipt/revision check, or cross-store participant is visible in this method.
- `lib/data/backup_service.dart` `importBackup`, L58–109: creates asset directories; iterates backup documents; writes image/PDF/logo files to the filesystem; rewrites document asset paths; then calls `ExamDatabase.instance.save(...)`. The function processes documents sequentially.
- In the inspected backup import function, the filesystem writes precede the corresponding document row save. No compensating deletion/rollback for already-written assets is visible in the fetched function when a later parse/write/database step fails.
- The document DB schema and save method do not show a transaction that includes those filesystem operations.

**Assessment**
- **PARTIAL / NOT DEMONSTRATED FOR THE FULL SAVE OPERATION.** A single SQLite insert is present, but the source does not demonstrate the approved end-to-end atomicity boundary across candidate verification, document commit, and asset staging/finalization.
- Backup restore is a concrete multi-step route in which asset files may be written before the document row is committed. The inspected path does not evidence compensation for a later failure. This is a static failure-path gap, not proof that a specific failure occurred at runtime.
- Do not describe the individual SQLite statement as non-atomic; the unresolved issue is the larger logical operation and its cross-store side effects.

**Existing test-source evidence**
- `test/exam_database_test.dart` covers normal CRUD/reopen only.
- `test/exam_pdf_export_integration_test.dart` L12–90 covers PDF output and embedded asset payload assertions, not backup-restore rollback or document/asset transaction atomicity.
- No fault-injection or partial-restore recovery assertion was identified in the five Persistence-relevant test sources inspected during Round 1. This is a bounded test-source observation, not a claim about uninspected tests or executed results.

**Carry-forward:** Trace all side effects and failure boundaries for the P-03 save/restore paths, including E6 ownership and recovery coordination. Keep database transaction scope distinct from filesystem compensation.

### 4. P-04 — Commit Outcome

**Approved obligation**
- DAC-DC-001 §§9.3 and 12 distinguish `COMMITTED`, definitive non-commit outcomes, revision conflict, storage failure, and `COMMIT_INDETERMINATE`.
- The shared-system integration edge ledger §§4 and 7 identifies the Persistence/Core commit outcome and Command & History publication/reconciliation boundary as critical. A successful admission is not a successful durable commit; a durable commit is not automatically proof that History publication completed.

**Observed production source**
- `ExamDatabase.save` L47–51 returns `Future<void>`. The method does not return a typed durable outcome, committed Revision, conflict result, or indeterminate status. Database exceptions can propagate from the awaited insert, but a thrown exception is not itself a complete durable-outcome classification.
- `ExamEditorPage._save` L91–123 catches an error and displays a generic “Could not save” message; on normal completion it displays “Exam saved on this device.” The caller does not receive a committed revision or a structured result for reconciliation.
- `ExamHomePage._create` L34–45 awaits raw save before navigating; the inspected method has no local catch or explicit indeterminate-outcome reconciliation.
- `BackupService.importBackup` L58–110 returns an integer count after the loop; a thrown error interrupts the method. The count does not distinguish admitted, committed, conflicted, failed, or indeterminate records.
- `LegacyImportService.pickAndImport` returns aggregate imported/skipped counts after direct saves. Its result does not expose a separate durable commit outcome per candidate.
- The complete fixed-baseline production Dart inventory contains no located Command & History production module/call path providing a post-commit acknowledgement/publication reconciliation for these save calls. This remains a bounded discovery result.

**Assessment**
- **NOT DEMONSTRATED / MATERIAL GAP AGAINST APPROVED DESIGN.** The current Persistence API and identified callers do not represent the approved commit outcome distinctions. Normal completion is treated as success; exceptions are surfaced or propagated, but no explicit indeterminate state or reconciliation path is evidenced.
- The editor's success snackbar is evidence of the caller's interpretation of a normally completed Future, not independent proof of the exact committed revision or successful History publication.
- No claim is made that every thrown SQLite error is indeterminate; the issue is that the current API does not distinguish the categories required by the approved design.

**Existing test-source evidence**
- `test/exam_database_test.dart` verifies normal completion and read-back. It does not inject a lost acknowledgement, simulate a commit-indeterminate outcome, or verify caller reconciliation.
- No source-level assertion for durable-commit/Command & History publication recovery was identified in the inspected Persistence-relevant test sources.

**Carry-forward:** Verify all callers' success/error handling and any indirect coordinator path. Reconcile the Persistence outcome with the Command & History integration boundary without creating a new result contract in this audit.

### 5. Round-2 interim summary — P-01 to P-04

| ID | Interim static-source disposition | Main observed gap |
|---|---|---|
| P-01 | NOT DEMONSTRATED | Raw `ExamDocument` save is directly called by create, editor, legacy import and backup restore; no Core admission/receipt enforcement located in the fixed production Dart tree |
| P-02 | NOT DEMONSTRATED | No persisted Revision field/column, expected-base-revision argument, or CAS predicate in inspected model/schema/write path |
| P-03 | PARTIAL / NOT DEMONSTRATED END-TO-END | Single SQLite insert exists; no evidence of full candidate/asset transaction or compensation for backup asset writes before document save |
| P-04 | NOT DEMONSTRATED | `Future<void>` save and aggregate import counts do not represent typed durable outcomes or indeterminate-commit reconciliation |

**Evidence classification and caution**
- These are static-source assessments at the fixed code baseline. They are not runtime findings, executed-test results, or a claim that the entire application has been exercised.
- Existing test source is authored evidence only. No tests or CI were run.
- Approved architecture/design remains the authority for expected behavior; the observed implementation is compared with it, not used to invent new obligations.
- P-01 to P-04 interim dispositions do not close Round 2. Complete caller/call-chain reconciliation, inspect any remaining relevant source/test records, and review the evidence limits before the Round-2 exit decision.
- P-05 to P-09 remain untouched by this round and are not being assessed here.

**Next permitted step:** Complete the P-01–P-04 call-chain and evidence-gap reconciliation, then decide whether Round 2 is assessment-complete and whether its exit criterion is met. Do not advance to the P-05–P-07 round until the formal Round-2 disposition is recorded.

**Change boundary:** Documentation-only audit update. No application source, database, schema, assets, tests, CI, builds, APKs, or device operations were changed or executed.


---

## G3 Round 2 — P-01 to P-04 call-chain reconciliation and disposition (2026-12-02)

**Status:** ASSESSMENT COMPLETE — CLOSURE CRITERIA NOT MET.  
**Code baseline:** `26c8d605cc15e6157d83a03accb048e71d78f4b5`.  
**Documentation branch:** `phase-2-engine-map`.  
**Method:** Static inspection of the complete baseline `lib/` Dart inventory, relevant call chains and selected existing test sources; no execution.

### 1. Complete production write-path reconciliation

The baseline Git tree was fetched recursively with `truncated=false`: 142 entries, including all 19 production Dart files under `lib/` and all 20 Dart test files under `test/`.

A source scan across all 19 production Dart files for database write primitives and document-save call sites located:

| Write / route | Observed location | Reconciliation |
|---|---|---|
| SQLite document insert | `lib/data/exam_database.dart` `ExamDatabase.save` L47–51 | The only production document-row insert located; raw `ExamDocument` input, replace semantics |
| SQLite document delete | `lib/data/exam_database.dart` L59–62 | Delete primitive exists; no direct caller found in the 19-file production Dart inventory |
| New document | `lib/features/exams/exam_home_page.dart` `_create` L34–45 | Direct call to raw `ExamDatabase.save` |
| Editor save and editor-originated mutations | `lib/features/editor/exam_editor_page.dart` `_save` L97–123 and its callers | One central raw-save call; covers ordinary edits and editor-originated import/reconstruction flows |
| Legacy Import | `lib/data/legacy_import_service.dart` L31–202, document save L189 | Direct raw-save call for each converted document |
| Backup Restore | `lib/data/backup_service.dart` L58–110, document save L107 | Direct raw-save call after extracting/repointing assets |
| PDF / portable-project import | `lib/features/editor/exam_editor_page.dart` `_importPdf` L378–595; embedded project path L220–276 | Not a fifth direct database API: it is an additional producer route through editor state and `_save`; it was missing from the earlier route-level description and is added below |

No other production Dart document-row insert/update/delete primitive or direct `ExamDatabase.save` caller was located in this bounded complete `lib/` scan. This is not a claim about uninspected native/platform code or behavior outside the repository baseline.

### 2. Additional P-01 and P-03 route evidence — PDF import

The editor's PDF import path creates persistent filesystem side effects before its document save:

- `_importPdf` creates app-owned `ImportedPdf/Originals` and `ImportedPdf/PageImages` directories, copies the selected original PDF into `Originals`, and writes rendered page-background PNG files (L378–595).
- When a PDF contains an embedded editable project, `_restoreEmbeddedProject` writes extracted image/PDF-background assets and an optional logo under an app-owned `RestoredAssets` directory (L220–276). The reconstructed document is then assigned to editor state and passed to `_save`.
- The generic PDF extraction path similarly writes page images before updating editor state and calling `_save`.
- The inspected `_importPdf` catch path reports an import error but does not show cleanup of the copied original PDF or page/embedded assets already written before the failure. An early return after unmount also has no visible compensation in the inspected route.

**P-01 impact:** These PDF-derived document candidates are another producer route and must be included in the approved Core admission coverage when this path is assessed against DC-ADM-001. The route currently reaches the same raw editor save path; no Core admission/receipt hand-off was found in the production Dart inventory.

**P-03 impact:** The earlier P-03 assessment was incomplete in describing the observed multi-step asset/document routes. In addition to Backup Restore, PDF import and embedded-project restoration write app-owned assets before the document row is saved. The inspected paths do not evidence a coordinated document/asset commit or compensation for those already-written files when later work or document saving fails. This is a static source observation, not proof that a particular failure occurred at runtime. It does not imply that the individual SQLite insert is non-atomic.

**Legacy Import boundary:** Legacy Import writes the selected legacy database bytes to a temporary file and deletes that temporary file in its `finally` block. It then saves converted documents sequentially. The source therefore evidences per-document direct saves and possible partial progress if a later row fails; the approved sources inspected here do not establish a batch-wide all-or-nothing requirement. Record this behavior without inventing one.

### 3. P-04 caller outcome reconciliation — additional finding

The editor's `_save` method catches save exceptions and does not rethrow them to its caller (L97–123). It displays a save-error snackbar, then returns normally.

Consequently, the two PDF import success paths can report success even when their document save failed:

- Embedded-project restore awaits `_save(quiet: true)` and then displays “تمت استعادة مشروع الامتحان وعناصره من ملف PDF.”
- Generic PDF import awaits `_save(quiet: true)` and then displays the “تم استيراد جميع الصفحات” success message.
- Since `_save` absorbs the database exception, these callers cannot distinguish a completed durable save from a failed save through the awaited return. The success message is therefore not reliable evidence of a committed document.
- When `_save` is already running, a subsequent call sets `_saveQueued` and returns before the queued save completes; the import caller can also proceed to its success message before that queued save has durably completed.

This strengthens P-04 beyond the previously recorded absence of a typed outcome: an observed caller path can publish a success indication without establishing that the corresponding document save completed. This is a source-level control-flow finding, not an assertion that a user necessarily encountered it.

The create route still awaits the raw save without a local catch/reconciliation path. Legacy Import and Backup Restore still return aggregate counts rather than per-document durable outcomes. No Command & History production reconciliation path was located in the complete 19-file production Dart inventory.

### 4. Relevant test-source reconciliation

The complete baseline contains 20 Dart test files. The Persistence-relevant sources inspected for this round include:

| Test source | What its authored assertions cover | What they do not establish |
|---|---|---|
| `test/exam_database_test.dart` L30–80 | SQLite save/read-back, close/reopen, same-ID replacement, delete | Core admission, receipt enforcement, CAS, concurrency, failure injection, indeterminate outcome |
| `test/exam_document_test.dart` L8–79, 82–120, 123–147, 149–171 | Model round-trip, logical-question identity fields, embedded PDF payload and side fields | Durable commit, exact admitted snapshot, transaction/recovery |
| `test/models/exam_document_test.dart` L7–99 | Model serialization, editable imported content and legacy defaults | Database admission or commit behavior |
| `test/legacy_document_fixtures_test.dart` L19–104 | Legacy fixture deserialization and repeated serialization round-trips | Legacy import service's multi-record failure behavior or durable commit |
| `test/exam_pdf_export_integration_test.dart` L12–90 | PDF export, embedded project payload and embedded asset bytes | PDF import cleanup, save failure propagation, cross-store rollback |
| `test/widget_test.dart` | Editor/template rendering and visible content | Durable save outcomes or persistence failure behavior |

The remaining test files are predominantly engine PoCs and editor/UI-specific sources; their complete names and inventory remain recorded in G0. No relevant source inspected here adds a receipt/CAS/concurrency/indeterminate-commit or asset-compensation proof. No test was executed.

### 5. Final Round-2 assessment

| ID | Final Round-2 source assessment | Evidence conclusion |
|---|---|---|
| P-01 | **NOT DEMONSTRATED — MATERIAL GAP** | Create, editor, Legacy Import, Backup Restore and PDF/embedded-project import routes reach raw Persistence save without evidenced Core admission/receipt enforcement |
| P-02 | **NOT DEMONSTRATED — MATERIAL GAP** | No approved DocumentRevision representation, expected-base-revision comparison or CAS guard appears in the inspected model/schema/write path |
| P-03 | **PARTIAL — END-TO-END COMMIT NOT DEMONSTRATED** | SQLite row insert exists; Backup Restore and PDF import create assets before document save without evidenced cross-store compensation/reconciliation; no inference that the SQLite statement itself is non-atomic |
| P-04 | **NOT DEMONSTRATED — MATERIAL GAP** | No typed durable result/revision or indeterminate reconciliation; editor import callers can display success after `_save` swallowed a save failure or returned while a save was queued |

**Approved design clarification:** The owner-approved DAC-DC-001 later resolves the design-level Revision model as Persistence-owned `DocumentRevision=(generationId, sequence)` with atomic expected-base-revision comparison (OPEN-DAC-02 disposition in the proposal). The earlier §9.2 text that described the mechanism as open must be read together with that later owner-approved resolution. Physical schema/API details remain implementation-design matters. This audit does not reopen or replace that decision.

**Round-2 exit review:**
- All P-01–P-04 producer and caller paths found in the complete production Dart inventory are now accounted for, including PDF/embedded-project import.
- The relevant existing test-source evidence and its limits are recorded; no tests were run.
- The approved obligations and design-level authority are distinguished from production evidence.
- Material gaps and their ownership are explicit: Core admission boundary (P-01); Persistence Revision/CAS (P-02); Persistence/E6 asset coordination and recovery (P-03); Persistence and Command & History outcome/reconciliation boundary (P-04).
- No implementation fix, new contract, API, schema, or test plan was authored.

**ROUND 2: ASSESSMENT COMPLETE — CLOSURE CRITERIA NOT MET.**  
**G3: IN PROGRESS / NOT CLOSED.**  
**P-01–P-04: ASSESSED; MATERIAL IMPLEMENTATION GAPS REMAIN.**  
**P-05–P-09: NOT ASSESSED IN THIS ROUND.**

**Next permitted round:** Proceed to P-05–P-07 only after recording this disposition; keep the same code baseline and evidence-only boundary.

**Change boundary:** Documentation-only update. No application source, database, schema, assets, tests, CI, builds, APKs, or device operations were changed or executed.


---

## G3 Round 3 — P-05 to P-07 source assessment (2026-12-02)

**Status:** ASSESSMENT COMPLETE — CLOSURE CRITERIA NOT MET.  
**Code baseline:** `26c8d605cc15e6157d83a03accb048e71d78f4b5`.  
**Documentation branch:** `phase-2-engine-map`.  
**Method:** Static inspection of the complete tracked production Dart inventory, relevant serializers, import/restore/startup call chains, approved design records, and Persistence-relevant authored test sources. No test, CI, build, APK, or runtime operation was executed.

### 1. P-05 — Idempotency and duplicate-effect prevention

**Assessment: NOT DEMONSTRATED — MATERIAL GAP.**

#### Production source evidence

- `lib/data/exam_database.dart` `save` L47–51 inserts the supplied row using `ConflictAlgorithm.replace`. It accepts no operation identity, retry token, source provenance, expected existing identity, or deduplication result. A repeated save with the same document ID replaces the row; the method does not distinguish a retry of the same operation from a distinct conflicting restore.
- `lib/data/backup_service.dart` `importBackup` L58–110 processes backup documents sequentially. For each asset, it creates a destination filename using the current microsecond timestamp and loop counter (L91); restored logos also receive a timestamp-based filename (L102). It then calls the raw database save (L107). Re-importing the same backup therefore has no visible stable operation key or asset deduplication: it writes new asset files and replaces same-ID document rows. The old restored files are not visibly reclaimed by this path.
- The backup restore route does not present an explicit same-ID conflict outcome before replacement. This is in tension with owner-approved DIR-DC-001 §8 / §14.5: same-ID restore must explicitly choose replace-existing or recover-as-independent-copy; silent overwrite, merge, or duplicate same-ID record is not allowed by the approved design.
- `lib/data/legacy_import_service.dart` assigns a deterministic document ID of `legacy-$legacyId` (L179) and deterministic question element IDs based on legacy ID and traversal index (L154). It then saves each document directly (L189). Repeating the same import can target and replace the same row, but there is no operation ID, receipt, deduplication ledger, or explicit conflict result. The newly assigned `createdAt: DateTime.now()` (L183) also means the repeated conversion is not an identical persisted snapshot even when the source rows are unchanged.
- Legacy import commits documents one by one. If a later record fails, earlier saves are not rolled back by the inspected service. The temporary source database file is deleted in `finally` (L198–200), but that cleanup does not undo already committed application records.
- `lib/features/editor/exam_editor_page.dart` embedded-project restore (L196–276) reads the source project's nested page/element IDs and returns the reconstructed content. The editor then saves that content under the active editor document identity. The inspected path does not show a complete old→new mapping for the imported Question/Part/Block/element relationships before adopting the source content. DIR-DC-001 §8 requires destination-owned IDs and full reference remapping for embedded-project replace-content; its approved identity rule is therefore not evidenced in this path.
- Generic PDF import creates fresh element IDs and writes files before saving; it has no operation identity or deduplication/reconciliation boundary. Repeating the import can create additional file side effects and another save of the current document.

#### Existing test-source evidence

- `test/exam_database_test.dart` L67–78 asserts that saving a document with the same ID leaves one row and replaces its title. This proves current replacement behavior, not retry identity, operation deduplication, explicit conflict handling, or prevention of duplicate external side effects.
- `test/exam_document_test.dart` and `test/legacy_document_fixtures_test.dart` exercise model/fixture round-trips, not repeated backup/legacy/PDF import operations.
- No authored test source among the inspected Persistence-relevant tests demonstrates replay of an already-applied operation, stable operation identity, restore conflict selection, asset deduplication, or safe retry after a lost acknowledgement. No tests were run.

#### Approved design boundary

- DIR-DC-001 §8 and §14.5: restore/import/copy identity behavior, full old→new mapping, explicit same-ID restore conflict, and retry idempotency.
- DIR-DC-001 §14.7: operation provenance includes source Document ID when present, operation ID, origin/source kind, timestamp, and mapping/compatibility version. This metadata is audit information, not proof of source authenticity.
- DAC-DC-001 DAC-04: receipt is single-use with same-operation reconciliation; a replay cannot be treated as a fresh unrelated commit.
- DAC-DC-001 DAC-07: multi-document import uses independent per-candidate admission/commit and explicit partial-success reporting; one-document restore is atomic. Batch-wide all-or-nothing behavior is not assumed.

**P-05 conclusion:** The current implementation has same-ID row replacement and some deterministic legacy IDs, but these do not establish operation-level idempotency. Backup restore has repeatable file side effects and silent same-ID replacement; legacy import can partially commit; embedded-project content adoption lacks evidenced destination identity remapping. These are material source-level gaps against the approved design. No exact-once runtime claim is made.

### 2. P-06 — Serialization integrity

**Assessment: PARTIAL — ROUND-TRIP COVERAGE EXISTS; CANONICAL ADMISSION INTEGRITY NOT DEMONSTRATED.**

#### Production source evidence

- `lib/models/exam_document.dart` L4–57 serializes document identity, title, subject, creation time, schemaVersion, grade, ordered pages and sheet settings into a nested JSON payload. `ExamDocument.fromMap` reconstructs those fields.
- `ExamPage.toMap/fromMap` L170–187 serializes page dimensions, imported-PDF flag, and ordered elements. The current page model has no stable Page ID; page identity/order is represented by its position in the list.
- `ExamElement.toMap/fromMap` L191–240 serializes visual element ID/type, geometry, content, style, side labels, optional questionGroupId and segment metadata. Question identity is partly represented by visual element IDs and optional questionGroupId; this source model does not establish the full Document Core / E7 semantic graph or first-class Part ownership.
- `ExamSheetSettings.toMap/fromMap` L59–169 explicitly maps known fields. Deserialization applies defaults for missing values and intentionally translates selected legacy placeholder values (including legacy header/time/semester defaults). This supports compatibility for the represented legacy cases, but it also means the current deserializer is not a byte-preserving or lossless preservation mechanism for arbitrary unknown/missing input fields.
- The serializer/deserializer pair explicitly enumerates known fields. No separate canonical admission serializer, canonicalization version, SHA-256 fingerprint computation, or admitted-snapshot-versus-committed-readback verification was located in the inspected production Dart source.
- The database stores document schemaVersion, but schemaVersion is a format-compatibility marker, not a canonicalization version or content fingerprint. The database upgrade callback only adds the `grade` column when upgrading from a version below 2; no document canonicalization/fingerprint migration is evidenced in this source.

#### Existing test-source evidence

- `test/exam_document_test.dart` L8–79 checks a document round-trip with imported pages, selected content and sheet settings; L82–120 checks question continuation group/segment identity; L149–169 checks side labels.
- `test/legacy_document_fixtures_test.dart` L19–104 checks legacy defaults, decimal geometry, imported-PDF pages and repeated serialization round-trips; L107–145 checks PDF page-size behavior.
- `test/models/exam_document_test.dart` L8–39 checks model round-trip, L43–76 checks editable OCR content, and L79–99 checks default settings for a legacy row.
- These assertions are useful evidence that selected represented fields survive the exercised model conversions. They do not prove exhaustive field coverage, preservation of unknown fields, canonical equivalence, fingerprint correctness, or equality between the Core-admitted snapshot and the durable database payload.
- No relevant authored test source demonstrates canonicalization-version handling, deterministic fingerprint vectors, unknown-field rejection/quarantine, or full accepted-snapshot read-back comparison. No tests were run.

#### Approved design boundary

- DAC-DC-001 OPEN-DAC-01 is resolved at design level: a dedicated versioned canonical representation (initially `exam-document-c14n-v1`) using RFC 8785 canonical JSON rules and SHA-256 over trusted canonical UTF-8 bytes; it must cover all persisted semantic fields and references, preserve list order, and remain distinct from document schemaVersion.
- DAC-DC-001 §9.1 requires the receipt fingerprint to match the exact candidate content at commit. The current storage `toMap()` / nested `jsonEncode()` representation is expressly not the canonical admission representation.
- DIR-DC-001 §§5, 7–8 and approved identity decisions require stable owner-scoped identities, explicit semantic order, and correct identity/reference mapping through restore/import/copy. Current model fields are not by themselves proof that the full approved graph is represented and preserved.

**P-06 conclusion:** Existing model serialization and selected round-trip tests provide partial compatibility evidence. They do not demonstrate the approved canonical serialization/fingerprint boundary, complete semantic graph preservation, or exact admitted-to-persisted snapshot integrity. This is not a finding that every current round-trip loses data; it is a bounded finding that the required completeness and canonical integrity are not established.

### 3. P-07 — Failure recovery and interrupted-operation recovery

**Assessment: NOT DEMONSTRATED — MATERIAL GAP.**

#### Production source evidence

- `lib/data/exam_database.dart` L10–38 opens the SQLite database, creates the table/index, and upgrades schema version 1 to version 2 by adding `grade`. No pending-operation journal, recovery marker, integrity/reconciliation pass, rollback coordinator, or last-known-good restoration mechanism is present in this database service.
- `lib/main.dart` L7–11 loads locale and theme preferences and starts the application. `lib/features/exams/exam_home_page.dart` L20–34 loads the document list through `ExamDatabase.all()`. The inspected startup chain does not perform a Persistence recovery preflight before displaying stored documents.
- Backup restore writes files and then commits documents sequentially (`lib/data/backup_service.dart` L58–110). No compensating cleanup or resume/reconcile mechanism is visible if an asset write or later document save fails.
- Legacy import saves converted documents sequentially and only guarantees temporary source-database cleanup in `finally` (`lib/data/legacy_import_service.dart` L198–200). The service has no visible batch checkpoint, rollback of earlier document saves, or recovery journal.
- PDF import and embedded-project restore write app-owned files before the document save (`lib/features/editor/exam_editor_page.dart` L196–276 and L378–595). The inspected failure paths do not show a durable operation marker or a startup mechanism to identify and reconcile incomplete imports/assets.
- The editor's `_save` catches persistence exceptions and reports an error, but no read-after-uncertain-outcome reconciliation is present in the inspected save path. This is relevant to recovery but does not establish that every caught exception is indeterminate.
- A normal database close/reopen test exists; it is not a crash, process-kill, power-loss, partial-restore, or commit-indeterminate recovery test.

#### Existing test-source evidence

- `test/exam_database_test.dart` L30–65 verifies a successful save, read-back, close, and reopen against the same on-disk SQLite database. This establishes ordinary persistence across connection reopen only.
- The model and legacy fixture tests exercise serialization/compatibility, not crash recovery.
- `test/exam_pdf_export_integration_test.dart` exercises PDF export and embedded payload behavior, not import interruption or cross-store rollback.
- No relevant authored test source inspected demonstrates failure injection at database/file stages, process restart after interruption, recovery of partial backup/legacy/PDF import, orphan cleanup, or reconciliation of an uncertain commit. No tests were run.

#### Approved design boundary

- DAC-DC-001 §§9.3, 10.4 and DAC-05 require explicit commit outcomes and reconciliation before retry when outcome is indeterminate; backup restore must stage/verify assets, coordinate Core admission and Persistence commit, and provide E6 reference-aware compensation/recovery.
- DAC-DC-001 DAC-07 requires one-document restore atomicity and explicit partial-success reporting for multi-document import.
- DIR-DC-001 §10 requires migration/recovery to preserve original data until verified transfer and rollback; repeated open/save/migration must be idempotent and retry-safe.
- Persistence remains the owner of database durability, revision, transaction and recovery mechanics; E6 owns asset lifecycle/bytes and must coordinate cross-store compensation. The audit does not transfer either ownership boundary.

**P-07 conclusion:** The current source has database initialization and ordinary document reload, plus limited cleanup of the temporary legacy input file. It does not demonstrate application-level recovery from interrupted document/asset operations, commit-indeterminate reconciliation, partial restore recovery, or last-known-good restoration. Platform/SQLite/dependency-internal recovery behavior is not inferred from the inspected Dart source.

### 4. Round-3 consolidated disposition

| ID | Final source assessment | Evidence conclusion |
|---|---|---|
| P-05 | **NOT DEMONSTRATED — MATERIAL GAP** | Same-ID replace is present; no operation-level idempotency or replay reconciliation. Backup restore recreates asset files and silently replaces same-ID rows; legacy import can partially commit; embedded restore has no evidenced destination-owned ID remapping |
| P-06 | **PARTIAL — CANONICAL INTEGRITY NOT DEMONSTRATED** | Selected model/fixture round-trips exist; no canonical admission serializer/fingerprint or exact admitted-to-persisted snapshot verification. Current model does not establish complete Core/E7 semantic identity graph |
| P-07 | **NOT DEMONSTRATED — MATERIAL GAP** | DB open/upgrade and normal reload exist; no app-level recovery journal/preflight/reconciliation or demonstrated interrupted-operation recovery |

### 5. Round-3 exit review

- P-05, P-06 and P-07 were assessed against the complete tracked production Dart boundary and the relevant authored test sources.
- Approved design decisions were used as comparison criteria, not treated as evidence that the implementation exists.
- No new idempotency mechanism, canonicalization/API, transaction protocol, recovery design, schema, or test plan was authored.
- Ownership remains distinct: Persistence owns durable commit/revision/recovery; Core owns admission; E6 owns asset lifecycle and bytes; DIR-DC-001 governs identity mapping and restore conflicts.
- Runtime crash/restart, fault-injection, and full restore acceptance remain unverified because no tests or runtime operations were authorized or performed.

**ROUND 3: ASSESSMENT COMPLETE — CLOSURE CRITERIA NOT MET.**  
**G3: IN PROGRESS / NOT CLOSED.**  
**P-05–P-07: ASSESSED; MATERIAL IMPLEMENTATION GAPS REMAIN.**  
**P-08–P-09: NOT ASSESSED IN THIS ROUND.**

**Next permitted round:** Proceed to P-08 (Asset Consistency) and P-09 (Delete & Lifecycle) as the next G3 audit scope. Keep the same fixed code baseline and evidence-only boundary.

**Change boundary:** Documentation-only update. No application source, database, schema, assets, tests, CI, builds, APKs, or device operations were changed or executed.


---

## G3 Round-status clarification — administrative closure vs conformance (2026-12-02)

**Purpose:** Normalize the status vocabulary used for the completed G3 rounds without changing their technical findings, evidence limits, or the overall G3 gate.

A round is an independently bounded audit work package. Its administrative closure records that the work and exit review for that scope are complete. It does **not** mean that the implementation conforms, that identified gaps have been repaired, or that G3 itself is closed.

The following status convention controls the interpretation of the round history:

| Round | Administrative disposition | Technical meaning |
|---|---|---|
| Round 1 — obligations and evidence-source register | **CLOSED — SCOPE COMPLETED** | The obligation/authority/source register is complete for its bounded purpose. It makes no P-01–P-09 conformance claim. |
| Round 2 — P-01 to P-04 | **CLOSED — ASSESSMENT COMPLETED; GAPS RECORDED** | The assessment and exit review are complete. Material implementation gaps remain in P-01–P-04. |
| Round 3 — P-05 to P-07 | **CLOSED — ASSESSMENT COMPLETED; GAPS RECORDED** | The assessment and exit review are complete. Material gaps remain in P-05 and P-07; P-06 remains partial. |

**Status correction:** Earlier entries that state “ASSESSMENT COMPLETE — CLOSURE CRITERIA NOT MET” are retained as historical wording. For round administration, they are superseded by the explicit dispositions above: the round work is closed, while its technical findings remain open.

**Overall gate status is unchanged:** G3: IN PROGRESS / NOT CLOSED. Round closure is not G3 closure. The material gaps, unresolved runtime evidence, and remaining cross-system assessment continue to block the formal G3 closure review.

This clarification changes status interpretation only. It does not change P-family assessments, approved ownership, technical decisions, or the fixed code baseline.

---

## G3 Round 4 — P-08 Asset Consistency and P-09 Delete & Lifecycle (2026-12-02)

**Administrative status:** ASSESSMENT COMPLETED; GAPS RECORDED.  
**Code baseline:** 26c8d605cc15e6157d83a03accb048e71d78f4b5.  
**Documentation branch:** phase-2-engine-map.  
**Method:** Static inspection of all 19 tracked production Dart files under lib/, the relevant asset/backup/PDF/editor/database call chains, the approved E6 and Core/Persistence ownership records, and relevant authored test sources. No tests, CI, builds, APKs, device operations, or runtime experiments were executed.

### 1. P-08 — Asset Consistency

**Assessment: NOT DEMONSTRATED — MATERIAL GAP.**

#### Production source evidence

- The production document model stores external asset locations as filesystem path strings: image and PDF-background paths are carried in ExamElement.content; the optional custom logo is carried in ExamSheetSettings.logoPath. ExamDocument.toMap/fromMap serializes these path values into the document JSON.
- ExamDatabase stores the document row and JSON payload. Its inspected schema contains no production asset catalog, stable AssetId, normalized asset-reference table, integrity metadata, or reference-accounting mechanism.
- The complete 19-file production Dart scan found asset operations distributed across the editor, backup service, PDF export service, model and renderer. No centralized production asset registry/resolver, reference-aware lifecycle coordinator, consistency scan, or orphan quarantine/reconciliation path was located.
- BackupService.exportBackup reads image and pdf_background files and throws when a non-empty referenced path does not exist (L24–34). The custom-logo branch behaves differently: if the logo path is non-empty but the file is missing, it silently leaves the local path in the exported document JSON rather than reporting the missing asset or embedding bytes (L37–45). This can produce a backup whose logo reference is not portable.
- BackupService.importBackup writes restored image/PDF-background and logo bytes directly into their final application folders, rewrites document path references, and only then saves the document row (L58–110). The inspected route has no staged asset manifest, byte hash/size verification, stable AssetId/reference registration, operation journal, or compensating cleanup if a later asset write or document save fails. Re-import also creates new timestamp-based files.
- The PDF embedded-project export path in ExamPdfExportService._buildEmbeddedProjectPayload includes an asset only when the referenced file exists (L72–101). Missing image/PDF-background/logo files are silently omitted from the embedded asset map while the serialized document can retain its original path. On import, _restoreEmbeddedProject rewrites a reference only when a matching encoded asset is present (L220–276); absent entries can therefore leave a path that belongs to the source device and does not resolve on the destination.
- Generic PDF import copies the original PDF and writes raster page images under app-owned directories before the document is saved (exam_editor_page.dart, _importPdf, L378–595). Embedded-project restoration likewise writes restored assets before the caller saves the reconstructed document. The inspected paths do not show compensating cleanup for files already written when import/save later fails or exits early.
- Custom logo selection copies the selected image to a shared fixed basename, Branding/school_logo.<extension> (exam_editor_page.dart, L130–160). Different documents can consequently retain the same path; replacing a logo with the same extension can overwrite bytes still referenced by another document. The “restore default logo” action clears the current document's logoPath and saves, but does not show reference-aware cleanup of the former file (L164–193).
- Rendering checks whether some paths exist and can show a broken-image placeholder or omit a missing logo. Those display fallbacks do not establish document/asset consistency or repair the stored reference.

#### Existing test-source evidence

- test/exam_pdf_export_integration_test.dart checks that a selected image's bytes are embedded in an exported PDF project payload. It does not establish stable AssetId/reference accounting, missing/corrupt asset rejection, restore finalization, rollback, or recovery after interruption.
- test/engine_poc/assets_registry_poc_test.dart is an in-memory research PoC. Its duplicate-ID, byte round-trip and missing-lookup assertions do not exercise production storage, filesystem staging, database references, or cross-store recovery.
- Model and legacy-fixture tests round-trip path strings, not the existence or integrity of the files they name.
- No inspected authored test demonstrates asset/document consistency under missing or corrupt files, partial restore, failed save, duplicate restore, logo aliasing, reference-safe deletion, or orphan cleanup. No tests were run.

#### Approved ownership and design boundary

- The G2 ownership closure record §§3.2–3.4 assigns AssetId, metadata, bytes, references, integrity and lifecycle to E6; document-side reference integrity/admission to Document Core; durable document storage and recovery to Persistence.
- The approved E6 lifecycle record in the Seven-Engine Register §9 and the accepted cross-system decisions require stable asset identity, managed bytes, verified references, staged restore, reference-aware retention, and conservative cleanup. The approved E6 deletion policy distinguishes Deleted/trash retention from immediate permanent deletion and protects active references, pending operations, History and in-flight backup/restore work.
- The integration edge ledger's E6/Persistence/Core edges require cross-store staging, commit/finalization, compensation and recovery. They do not assume that a SQLite transaction makes filesystem writes atomic.
- These are owner-approved design/ownership obligations, not proof that the current production implementation provides them. Asset lifecycle remains E6-owned; this audit does not transfer it to Persistence.

**P-08 conclusion:** Current production state is path-based and distributed. Some export/import paths copy bytes and update path references, but there is no demonstrated stable asset identity/reference catalog, consistent missing-asset policy, byte-integrity verification, cross-store recovery, or reference-aware cleanup. The observed missing-file handling is inconsistent across backup and embedded-PDF paths. P-08 is therefore NOT DEMONSTRATED — MATERIAL GAP.

### 2. P-09 — Delete & Lifecycle

**Assessment: NOT DEMONSTRATED — MATERIAL GAP.**

#### Production source evidence

- ExamDatabase.delete(String id) exists and deletes only the matching row from the SQLite exams table (exam_database.dart, L59–62). A complete scan of the 19 production Dart files found no direct caller of this method.
- The home-screen document list exposes open/create/import actions but no document delete, archive, trash, restore, duplicate, or permanent-delete action (exam_home_page.dart, L1–196). No production document lifecycle coordinator or retention/purge worker was found in the inspected Dart source.
- The database delete primitive has no visible coordination with E6 asset references or filesystem cleanup. If called, the row deletion alone does not establish whether referenced files remain needed, become orphaned, or are safe to remove.
- The question-management page exposes a question-delete callback, but this is a content-editing action, not a document-level delete/trash workflow. The inspected production source does not demonstrate E6 reference release, History-aware asset retention, or cleanup/recovery for assets formerly referenced by deleted content.
- There is no production document-copy/duplicate route in the inspected Dart inventory. Backup restore reuses the document IDs in the backup and calls raw save; because the database uses ConflictAlgorithm.replace, a same-ID restore can silently replace the existing row rather than presenting the explicit replace-existing versus recover-as-independent-copy choice required by DIR-DC-001.
- Embedded-project import adopts imported page/element content under the current editor document ID. The earlier P-05 finding records that complete destination-owned identity remapping is not evidenced in this path. This is relevant lifecycle evidence, not a new identity rule.
- No production Deleted/trash folder, deletedAt/expiry metadata, 30-day expiry enforcement, restore-from-trash operation, manual permanent-delete confirmation, or safe purge eligibility check was found in the tracked Dart source. The approved E6 asset Deleted/retention policy must not be mistaken for an implemented document-delete policy or for proof that any current cleanup is safe.

#### Existing test-source evidence

- test/exam_database_test.dart exercises direct deletion of a database row and confirms the row is absent. This establishes only the database primitive; it does not establish a production user workflow, asset-reference handling, trash/restore, retention, purge safety, duplicate/copy identity, or cross-system lifecycle behavior.
- test/engine_poc/assets_registry_poc_test.dart is an in-memory PoC and does not test production deletion or reference-aware cleanup.
- No inspected authored test demonstrates document delete/restore, asset retention through live History or pending operations, safe permanent purge, same-ID conflict selection, document duplication, or interrupted lifecycle recovery. No tests were run.

#### Approved ownership and design boundary

- DIR-DC-001 §§3, 8 and 10–11 establish identity and relationship preservation across restore/copy/import, explicit same-ID restore conflict handling, complete destination identity remapping, and no dangling references after deletion/undo/redo.
- G2 ownership closure assigns asset deletion/retention and cleanup to E6; Core validates document graph/reference integrity; Persistence owns durable document storage and recovery; Command & History owns live History reachability and operation coordination.
- The approved E6 policy's 30-calendar-day Deleted/trash retention and reference/in-flight protections apply to E6-managed assets. The inspected production source does not implement that policy. This does not establish a 30-day retention rule for whole exam documents.
- Where the approved records do not settle a document-level retention or purge policy, this audit records that as unresolved rather than inventing one.

**P-09 conclusion:** A database-row delete primitive exists, but no production caller or user-facing document lifecycle workflow was located. The primitive is not connected to asset-reference release, History protection, trash/restore, retention, or safe purge. Restore can silently replace a same-ID row, and copy/duplicate identity behavior is not demonstrated. P-09 is therefore NOT DEMONSTRATED — MATERIAL GAP.

### 3. Round-4 consolidated disposition

| ID | Final source assessment | Evidence conclusion |
|---|---|---|
| P-08 | **NOT DEMONSTRATED — MATERIAL GAP** | Path-based references; no production AssetId/catalog/reference accounting; inconsistent missing-asset handling; no demonstrated cross-store finalization, compensation, recovery, or safe cleanup |
| P-09 | **NOT DEMONSTRATED — MATERIAL GAP** | Database delete primitive only, no production caller or document lifecycle UI; no asset-aware deletion/retention/purge; same-ID restore replacement and copy lifecycle remain unsafe or unverified |

### 4. Round-4 exit review

- P-08 and P-09 were assessed against the fixed code baseline and the complete tracked production Dart inventory.
- Relevant E6, Document Core, Persistence and Command & History ownership boundaries were checked; no ownership transfer or new requirement was introduced.
- Relevant authored test sources were inspected, and their limits are recorded. No tests were executed.
- Asset lifecycle design decisions, including the E6 Deleted/retention policy, are distinguished from production implementation evidence.
- The assessment records both existing partial primitives and material missing lifecycle behavior; no inference is made about uninspected platform/plugin internals or runtime behavior.
- No code, database, schema, asset, API, test, CI, build, APK, or implementation change was made.

**ROUND 4: CLOSED — ASSESSMENT COMPLETED; GAPS RECORDED.**  
**G3: IN PROGRESS / NOT CLOSED.**  
**P-08–P-09: ASSESSED; MATERIAL IMPLEMENTATION GAPS REMAIN.**  
**P-01–P-09: ALL NINE FAMILIES HAVE NOW BEEN ASSESSED; FORMAL COVERAGE/DEPENDENCY REVIEW REMAINS.**

**Next permitted round:** Round 5 — review completeness across P-01–P-09, reconcile shared-system dependencies and ownership, check evidence/decision/blocker registers, and decide whether the G3 closure criteria can be met. This is an audit review only; it does not authorize implementation or closure by assumption.

**Change boundary:** Documentation-only update. No application source, database, schema, assets, tests, CI, builds, APKs, or device operations were changed or executed.


---

## G3 Round 5 — P-01–P-09 coverage, dependency and formal closure review (2026-12-02)

**Administrative status:** CLOSED — REVIEW COMPLETED.  
**Code baseline:** 26c8d605cc15e6157d83a03accb048e71d78f4b5.  
**Documentation branch:** phase-2-engine-map.  
**Review scope:** Consolidate Rounds 1–4, apply the nine G3 formal closure criteria in §6, reconcile ownership/dependencies against the approved G2 closure and integration ledger, and record bounded unknowns. Read-only documentation/source review only. No tests, CI, builds, APKs, runtime experiments, device operations, or implementation changes were performed.

### 1. P-01–P-09 consolidated assessment and accountable ownership

| ID | Round result | Accountable ownership / boundary | Round-5 disposition |
|---|---|---|---|
| P-01 Accepted Candidate | NOT DEMONSTRATED — MATERIAL GAP | Document Core owns admission and exact-candidate acceptance; Persistence owns enforcement at durable commit; producers/orchestrators must use the approved route | Assessed; no production admission/receipt enforcement evidenced |
| P-02 Revision & CAS | NOT DEMONSTRATED — MATERIAL GAP | Persistence owns durable Revision and expected-revision/CAS; Core supplies the accepted candidate/base context | Assessed; approved design exists, production Revision/CAS not evidenced |
| P-03 Atomic Commit | PARTIAL — END-TO-END COMMIT NOT DEMONSTRATED | Persistence owns database transaction/durability; E6 owns asset staging and lifecycle; Core owns acceptance; coordinating systems own operation sequencing | Assessed; SQLite write exists, cross-store atomicity/compensation not evidenced |
| P-04 Commit Outcome | NOT DEMONSTRATED — MATERIAL GAP | Persistence owns durable outcome and reconciliation; Command & History owns operation result/history publication and cursor | Assessed; no authoritative typed outcome or indeterminate reconciliation evidenced |
| P-05 Idempotency | NOT DEMONSTRATED — MATERIAL GAP | Persistence owns durable duplicate-commit protection; producer/orchestrator owns stable operation context; Core/DIR policy governs identity and restore conflict; E6 owns asset duplicate effects | Assessed; same-ID replacement and repeated asset side effects remain |
| P-06 Serialization Integrity | PARTIAL — CANONICAL INTEGRITY NOT DEMONSTRATED | Document Core owns canonical admitted document representation; E1–E7 own semantic payloads; Persistence stores the exact accepted snapshot | Assessed; selected round-trips exist, canonical exact-snapshot proof absent |
| P-07 Recovery | NOT DEMONSTRATED — MATERIAL GAP | Persistence owns database and commit recovery; E6 owns asset recovery/compensation; Command & History owns operation/history reconciliation | Assessed; no application-level interrupted-operation recovery demonstrated |
| P-08 Asset Consistency | NOT DEMONSTRATED — MATERIAL GAP | E6 owns AssetId, bytes, metadata, references and asset lifecycle; Core owns document-side reference integrity/admission; Persistence owns durable document state | Assessed; path-based distributed asset handling lacks demonstrated consistency/recovery |
| P-09 Delete & Lifecycle | NOT DEMONSTRATED — MATERIAL GAP | Persistence owns durable document-row operations; Core/E7 own semantic document/question integrity; E6 owns asset retention/purge; Command & History protects reachable history; Project Owner decides product policy where no approved policy exists | Assessed; no end-to-end document lifecycle workflow evidenced |

**Ownership conclusion:** No critical ownership contradiction or ownerless technical responsibility was found in the approved G2 closure and the cross-system records reviewed. Several responsibilities are joint hand-offs, not shared authority: Core accepts; Persistence commits; E6 manages assets; Command & History coordinates operation/history lifecycle. The current production gaps remain assigned to these owners and do not justify transferring one system's authority to another.

**Unresolved policy boundary:** The reviewed approved sources do not establish a general retention duration or purge policy for whole exam documents. The E6 30-calendar-day Deleted/trash policy applies to E6-managed assets and must not be extended to exam documents by inference. Any whole-document retention/purge policy remains a Project Owner decision before it can become an implementation obligation. This is recorded as an explicit undefined policy item, not as a hidden Persistence requirement.

### 2. Ten G3 failure-scenario coverage reconciliation

| # | Required scenario from §5 G3 | Families | Assessment/evidence disposition |
|---|---|---|---|
| 1 | Failure before a transaction begins | P-03, P-04, P-07 | Covered by save/error-path and recovery assessment; no complete recovery outcome evidenced |
| 2 | Failure during a write | P-03, P-04, P-07 | Covered by database and multi-step import/restore source review; cross-store recovery remains a material gap |
| 3 | Successful write with lost success acknowledgement | P-04, P-05 | Covered by outcome/retry assessment; authoritative reconciliation not evidenced |
| 4 | Re-submission of an operation already applied | P-04, P-05 | Covered by same-ID save, backup restore and legacy import review; operation-level deduplication not evidenced |
| 5 | Attempt to save an old Revision | P-02, P-03 | Covered by model/schema/write-path inspection; no production Revision/CAS guard evidenced |
| 6 | Two concurrent save attempts | P-02, P-03 | Covered by write-path and save-queue inspection; no durable expected-revision/concurrency guard evidenced |
| 7 | Interruption while saving a document with assets | P-03, P-07, P-08 | Covered by PDF/backup/embedded-project asset-before-document paths; no journal/compensation/startup reconciliation evidenced |
| 8 | Asset write succeeds but document write fails | P-03, P-07, P-08 | Covered by backup/PDF import sequence; no reference-aware compensation evidenced |
| 9 | Document write succeeds but acknowledgement to coordinator fails | P-04, P-05 | Covered at the Persistence/Command & History boundary; production durable result and publication reconciliation not evidenced |
| 10 | Backup restoration fails after partial restore | P-03, P-05, P-07, P-08, P-09 | Covered by backup restore path, asset writes, sequential document saves and identity conflict review; safe resume/rollback and explicit conflict choice not evidenced |

**Scenario conclusion:** All ten scenarios explicitly listed by the governing G3 plan have a recorded family mapping, observed-source assessment, and evidence limitation. No scenario is silently marked passed merely because a relevant method or test source exists. No runtime failure is claimed to have been reproduced.

### 3. Cross-system dependency and authority reconciliation

| Dependency | Authority boundary confirmed | Current implementation/evidence status |
|---|---|---|
| Document Core ↔ Persistence | Core admission; Persistence exact durable commit, Revision/CAS and reconciliation | Material production gaps remain (P-01–P-04, P-06) |
| Persistence ↔ Command & History | Persistence durable result/revision; Command & History operation/history publication, acknowledgement and cursor | Design/ownership boundary recorded; production durable hand-off/recovery not evidenced (P-04, P-05, P-07) |
| Persistence ↔ E6 Assets | E6 bytes/AssetId/reference/lifecycle; Persistence document durability; Core document reference admission | Cross-store stage/commit/finalize/compensate/recovery not evidenced (P-03, P-07, P-08, P-09) |
| Persistence ↔ E1 | E1 owns page/canvas interaction and visual semantics; Persistence stores accepted canonical state | No direct E1-to-database authority is intended; canonical page-state integration remains dependent on Core/Page Flow boundaries |
| Persistence ↔ E2–E5 | Each engine owns its semantic payload; Core validates/adopts; Persistence stores the accepted snapshot | No direct engine-to-database write route was found in the bounded production Dart inventory; payload completeness/version proof remains with the relevant owners |
| Persistence ↔ E7 | E7 owns question/part identity, ordering, grades and exam semantics; Core owns document graph acceptance | Existing model does not demonstrate the full approved semantic graph; persistence round-trip remains partial (P-06) |
| Persistence ↔ Page Flow | Persistence stores accepted page/order state; Page Flow owns pagination/reflow and derived layout | Page identity/order and revision-bound derived-state boundary are recorded in the integration ledger; implementation integration remains unverified |
| Persistence ↔ PDF & Print | Output consumes a selected accepted snapshot/revision; output failure must not mutate source | PDF embedded-project and asset paths are inspected; selected accepted-revision binding and complete resource consistency remain unverified |

**Dependency conclusion:** The critical dependency map exists in the approved ownership closure and shared-system integration ledger. Its edges distinguish intended ownership from observed production integration. The ledger's open interfaces and acceptance evidence remain future implementation/verification obligations; they are not represented as existing production capabilities.

### 4. Formal G3 closure-criteria assessment

The nine criteria are taken from §6 of this approved Persistence plan. “PASS” below means the audit has sufficiently characterized the subject and its gaps for this gate; it does not mean the implementation passed conformance.

| # | Formal criterion | Round-5 result | Basis |
|---|---|---|---|
| 1 | Reference baseline and evidence sources completely identified | PASS — bounded | Fixed code baseline is explicit; G0 inventory and source/test inventories are recorded. Platform/native source, dependency internals and external runtime state are explicitly outside the inspected evidence boundary. |
| 2 | Storage, read, delete and restore routes covered | PASS | G1 route reconciliation covers all twelve route families; absent delete/copy/recovery routes are explicitly bounded, not assumed to exist. |
| 3 | Ownership and authority boundaries defined without overlap | PASS | G2 closure and Round-5 crosswalk preserve Core, Persistence, E6, Command & History, engine, Page Flow and output ownership. No critical ownership contradiction remains in the reviewed records. |
| 4 | Save, Revision and failure-outcome obligations characterized | PASS — implementation gaps remain | P-01–P-05 and P-07 assessed against approved DC-ADM-001/DAC-DC-001 and source; production enforcement/reconciliation gaps and owners are explicit. |
| 5 | Serialization, upgrade and compatibility boundaries characterized | PASS — partial evidence recorded | P-06 and the G4 inventory distinguish database schemaVersion, document schemaVersion and approved canonicalization version; selected round-trip coverage and missing canonical/full-graph proof are explicit. |
| 6 | Asset integrity, restore and deletion obligations documented | PASS — implementation gaps remain | P-03/P-07/P-08/P-09 and E6 ownership/policy are reconciled; byte/reference consistency and cross-store recovery gaps are explicit. |
| 7 | Critical dependencies with other systems documented | PASS | Core, Command & History, E6, E1–E7, Page Flow and PDF & Print edges are cross-referenced to the approved integration ledger, with implementation evidence distinguished. |
| 8 | Every critical gap tied to an existing obligation, or recorded as undefined with an owner; no new contract authored | PASS | P-01–P-09 findings are mapped to approved authority and owners. The unresolved whole-document retention/purge policy is explicitly marked undefined and assigned to Project Owner decision; no policy is inferred. |
| 9 | Decision, evidence, dependency and limitation registers complete | PASS — within stated scope | Round 1 authority/evidence register, Rounds 2–4 source findings, G2 ownership closure, integration ledger, test-source limitations and platform/runtime boundaries are reconciled here. |

**Closure interpretation:** The formal criteria require the audit to characterize obligations, evidence, differences, owners, dependencies and limitations. They do not require this audit to repair the implementation or to execute tests that are expressly prohibited by the current authorization. A material implementation gap can remain open after the audit closes when it is assessed, traceable, assigned and carried forward. An unassessed or critically ownerless gap would prevent closure; none was identified within the declared evidence boundary.

### 5. Evidence limitations retained after closure

The following remain explicitly unverified and are not upgraded to PASS/Present/Verified implementation status:

- No tests were executed; authored test sources establish only the assertions they contain.
- No CI, build, APK, runtime, crash/power-loss, device, PDF artifact, or physical-print verification was performed.
- Native/platform behavior, dependency-internal behavior, external filesystem state and prior installed-app data were not inspected.
- Static source inspection cannot prove actual runtime transaction outcomes, plugin recovery behavior, filesystem durability, concurrency behavior or crash consistency.
- The bounded approved-source inventory does not claim to reconstruct every historical conversation or every repository revision; it uses the current controlling records and records the bounded search result.

These limitations do not invalidate the audit disposition because they are identified evidence boundaries and remain mandatory carry-forward proof for the appropriate implementation/integration/acceptance stages. They must not be used to claim production conformance.

### 6. Final G3 disposition

**ROUND 5: CLOSED — REVIEW COMPLETED.**  
**G3: CLOSED — EXISTING OBLIGATIONS & FAILURE-SEMANTICS AUDIT ONLY.**  
**P-01–P-09: ALL ASSESSED; MATERIAL IMPLEMENTATION GAPS REMAIN OPEN.**  
**Production conformance: NOT ESTABLISHED.**  
**No implementation, API/schema freeze, migration, tests, CI, build, APK, device, PDF or print work is authorized by this closure.**

This closes the Persistence G3 audit gate at its defined audit scope. It does not close the Persistence system, satisfy L1/L2 implementation maturity, close Document Core, or authorize design/implementation. The broader Phase 2 shared-system audit set and explicit project-owner transition approval remain separate controls.

**Next permitted action:** Stop the Persistence G3 audit. Carry P-01–P-09 gaps into the consolidated shared-system implementation-priority roadmap only after the required remaining shared-system audits and owner review. Do not start implementation from this closure.

**Change boundary:** Documentation-only. No application source, database, schema, assets, tests, CI, builds, APKs, device operations, or runtime state were changed or executed.


---

## G4 Round 1 — Serialization and schema source characterization (2026-12-02)

**Gate:** G4 — Serialization, Schema & Lifecycle Coverage.  
**Round status:** ROUND 1 COMPLETE — INITIAL SOURCE CHARACTERIZATION ONLY.  
**Gate status:** G4 IN PROGRESS.  
**Code baseline:** `26c8d605cc15e6157d83a03accb048e71d78f4b5` (the fixed Persistence audit baseline recorded in G3).  
**Inspected sources:**  
- `lib/models/exam_document.dart`
- `lib/data/exam_database.dart`
- `lib/data/backup_service.dart`
- `lib/data/legacy_import_service.dart`
- `test/exam_document_test.dart`
- `test/models/exam_document_test.dart`
- `test/exam_database_test.dart`
- `test/legacy_document_fixtures_test.dart`
- `test/fixtures/legacy_documents/README.md`

**Method and boundary:** Read-only source and test-source inspection. No tests, CI, builds, APKs, database files, runtime workflows, device operations, or PDF/print operations were executed. Test source is recorded as authored assertions only, not as passing evidence.

### 21.1 Version domains observed

| Version domain | Source observation | Initial audit status |
|---|---|---|
| SQLite database version | `ExamDatabase.database` opens `professional_exam_editor_v1.db` with database version `2`; `onUpgrade` adds the `grade` column when `oldVersion < 2`. | Present in source; migration runtime outcome unverified |
| Document schema version | `ExamDocument.schemaVersion` defaults to `1`; `toMap()` writes `schema_version`; `fromMap()` defaults a missing value to `1`. | Present in model; upgrade/version-dispatch behavior beyond this fallback not evidenced |
| Backup format version | Backup export writes `format=professional_exam_editor_backup` and `version=1`; import accepts only that format/version. | Present in source; compatibility beyond v1 not evidenced |
| Engine-payload version | No distinct engine-payload version field or dispatch path was identified in the inspected model/database/backup sources. | Unverified within this bounded source pass |
| Canonicalization version | No distinct canonicalization version or canonical snapshot/fingerprint field was identified in the inspected sources. | Unverified within this bounded source pass |
| Persistence Revision | No durable Revision field or expected-revision comparison appears in the inspected database/model write path. | Carry-forward from G3 P-02; not re-audited here |

### 21.2 Serialization and reconstruction observations

1. `ExamDocument.toMap()` stores document metadata in SQLite columns and stores pages plus sheet settings in a JSON `document_json` field.
2. `ExamPage.toMap/fromMap` serializes page width, height, imported-PDF flag, and elements. No independent Page ID field is present in the inspected `ExamPage` model.
3. `ExamElement.toMap/fromMap` serializes element ID, type, geometry, content, formatting, side labels, question-group identity, and segment indices/count.
4. Numeric geometry is reconstructed through `num.toDouble()`; selected optional fields receive defaults when absent. Required element identity/type/geometry fields use casts without a general validation or unknown-field preservation layer in the inspected factory.
5. `ExamSheetSettings.fromMap` supplies defaults for absent values and includes explicit legacy normalization for selected older header/time/year values. It also replaces certain recognized legacy header placeholders with the current default header.
6. The inspected factories reconstruct known fields; no general mechanism to retain unrecognized future fields was identified in this source pass.

**Initial finding:** Existing serialization covers a meaningful set of current document/page/element fields and includes selected legacy defaults, but the inspected code does not establish a versioned migration pipeline, preservation of unknown future fields, or canonical exact-snapshot proof. This is a source-level characterization, not a runtime loss/corruption claim.

### 21.3 Backup, restore and legacy-import observations

- Backup export serializes each document using `toMap()`, embeds bytes for image and PDF-background elements into `backup-image|...` payloads, and embeds a logo when its file exists. A missing referenced image/PDF asset throws during export; a missing logo is not treated the same way in the inspected path.
- Backup import accepts only backup format v1, creates asset directories, writes restored asset files, rewrites asset paths, and then saves documents one by one through `ExamDatabase.save()`.
- The inspected backup-import loop has no encompassing database transaction or rollback/compensation sequence covering all assets and all documents. A failure after earlier writes can therefore leave partial effects in the source-level sequence; actual runtime outcome was not exercised.
- Backup restore passes the imported document map through `ExamDocument.fromMap()` and saves using the document ID carried by the backup. The database save uses SQLite `ConflictAlgorithm.replace`; explicit user-selected restore conflict behavior is not visible in this route.
- Legacy import reads the old SQLite index and SharedPreferences XML, reconstructs question elements/pages, assigns IDs in the `legacy-<id>` namespace, and saves each imported document. Its source explicitly excludes legacy headers, logos, font paths, passwords and Tarwesah fields; this is a deliberate transformation in the inspected importer, not a general lossless migration.
- Legacy fixtures are documented as synthetic, source-shaped regression inputs rather than authentic user database backups. Their paths are placeholders and do not establish that referenced external assets exist.

### 21.4 Existing test-source coverage (not executed)

The inspected test files contain assertions for:
- document map round-trip of selected metadata, multiple pages, imported-PDF markers, text, sheet settings and logo path;
- question continuation fragments retaining a shared `questionGroupId` and segment ordering;
- side-label preservation;
- default handling for legacy schema-v1 fields and omitted page dimensions;
- fractional page/element geometry across repeated map round-trips;
- selected imported-PDF page ordering and content;
- SQLite save/read/reopen/update/delete behavior;
- PDF attachment persistence in a PDF save/reopen test.

These are test-source assertions only. No test result or runtime pass is claimed. The inspected tests do not, by themselves, establish full field-by-field preservation for every current or future engine payload, backup partial-failure recovery, asset rollback, migration failure recovery, unknown-field retention, or restore conflict resolution.

### 21.5 Initial G4 finding register

| ID | Topic | Initial status | Evidence / limitation |
|---|---|---|---|
| G4-S01 | Document map serialization | PARTIAL | Known document/page/element fields have explicit map conversion; no canonical/full-field proof |
| G4-S02 | Page identity and ordering | UNVERIFIED / GAP CANDIDATE | Page order is represented by list position; no Page ID field in inspected model. Compare against approved Document Core page-identity decision before classifying as Missing |
| G4-S03 | Document/database/backup version domains | PARTIAL | DB v2, document schema v1 and backup format v1 exist; broader migration/version compatibility not evidenced |
| G4-S04 | Unknown/future field preservation | UNVERIFIED | No general unknown-field retention mechanism identified in inspected factories |
| G4-S05 | Backup asset/document consistency | PARTIAL | Asset bytes are embedded/restored; import performs sequential asset writes and document saves without an encompassing rollback path in inspected source |
| G4-S06 | Restore conflict behavior | UNVERIFIED / GAP CANDIDATE | Restore saves original IDs with replace semantics; compare with approved identity/relationship decision before final classification |
| G4-S07 | Legacy compatibility | PARTIAL | Explicit v1 defaults and a legacy importer exist; importer deliberately excludes selected legacy metadata; authentic historical production fixtures are absent |
| G4-S08 | Test evidence | SOURCE-ONLY | Relevant test sources exist; none were executed under current authorization |

### 21.6 Round-1 limits and next action

This round is deliberately limited to the core model, database, backup/restore, legacy importer, and their identified test sources. It does not yet reconcile every field and transformation against the approved Document Core / identity decisions, inspect all asset ownership paths, or complete delete/copy/replace lifecycle coverage.

**Next round:** reconcile the observed page/document/element identity, ordering, restore conflict, legacy transformation and versioning behavior against the exact approved companion decisions and the Document Core audit records. Only after that authority cross-check should remaining G4 lifecycle/source coverage be expanded. Do not infer missing requirements from the model shape, and do not reopen G3.

**Change boundary:** Documentation-only audit record. No application source, database, schema, asset, test, CI, build, APK, device, PDF, or print artifact was changed or executed.


---

## G4 Round 2 — Reconciliation against approved Document Core identity, version and lifecycle decisions (2026-12-02)

**Gate:** G4 — Serialization, Schema & Lifecycle Coverage.  
**Round status:** ROUND 2 COMPLETE — CROSS-REFERENCE RECONCILIATION.  
**Gate status:** G4 IN PROGRESS.  
**Controlling references inspected:**
- `docs/architecture/PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` §16.
- `docs/architecture/PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md`, DC-PLAN-01 and DC-PLAN-04…08.
- `docs/architecture/PHASE-2_DOCUMENT_CORE_FUNCTIONAL_AUDIT.md`, especially the requirement approval table and legacy-compatibility boundary.
- G4 Round 1 source inventory and findings in §21 above.

**Method:** Compare Round-1 observations with the exact approved Document Core ownership/policy baselines and requirement approval states. This round does not create or freeze a physical schema, identifier encoding, rank-key algorithm, migration adapter, restore UI, or new behavior.

### 22.1 Page and semantic identity reconciliation

| Concern | Controlling decision / owner | Observed production representation | Round-2 assessment |
|---|---|---|---|
| Document identity | Core owns stable Document identity; Persistence stores it | `ExamDocument.id` exists and is persisted | PRESENT at basic model level; uniqueness/graph integrity and accepted-ID enforcement remain unverified |
| Page identity | DIR-DC-001 / DC-PLAN-04: Core owns stable Page identity | `ExamPage` has width/height/import flag/elements, but no Page ID | MISSING in inspected model relative to the approved identity baseline |
| Page membership and explicit order | Core owns Page membership/order; order must not be confused with visual coordinates | Pages are serialized as a list; no independent explicit order field was identified | PARTIAL: list sequence persists current order, but stable identity and independently represented order are absent |
| Element identity | Domain owner determines element semantics; Core validates references | `ExamElement.id` is persisted | PRESENT as a generic element identifier only; it is not proof of E7 Question/Part identity |
| Logical Question / Part identity | E7 owns semantic IDs/hierarchy/order; Core validates graph integrity | Generic element fields and `questionGroupId` / segment fields exist; no complete Question/Part/Content Block graph in the inspected model | MISSING / PARTIAL against the approved owner graph baseline; do not promote `questionGroupId` to canonical Question identity |
| Visual fragments and placement | E1 / Page Flow own placement and fragment identity; must remain separate from semantic identity | `segmentIndex` / `segmentCount` and element coordinates exist | PARTIAL; source fields alone do not prove stable fragment identity or semantic linkage |

**Disposition:** The lack of a stable Page ID is now a confirmed source-level gap against the approved Core identity baseline, not merely an open question. The absence of a separate order field is also confirmed in the inspected model; however, list sequence does preserve a current sequence, so the finding is **PARTIAL**, not total absence of ordering. The exact physical representation remains deliberately undecided.

### 22.2 Versioning and serialization-policy reconciliation

DC-PLAN-01 and DC-PLAN-05 distinguish the logical document envelope from physical JSON/SQLite choices and require separate version domains.

| Required domain / behavior | Round-1 observation | Round-2 assessment |
|---|---|---|
| SQLite database version | DB version 2; migration adds `grade` for old versions | PRESENT as a separate SQLite version mechanism; migration runtime/legacy corpus coverage unverified |
| Document schema version | `schemaVersion` v1 in document row/map | PRESENT at basic field level; deterministic version dispatch/adapter chain not evidenced |
| Canonicalization identifier | No field or canonical byte pipeline identified | NOT PRESENT in inspected model/path relative to DC-PLAN-01/03/05 logical envelope baseline |
| E1–E7 owner payload versions | No distinct payload-version declarations/fields identified | NOT PRESENT in inspected generic model; owner payload contracts remain external dependencies |
| Validator/ruleset versions and validation context | No persisted validation context/version identified | NOT PRESENT in inspected model/path |
| Persistence Revision | No durable Revision/expected-revision field in inspected model/write path | NOT PRESENT in inspected path; carried forward under G3 P-02, not re-opened here |
| Unknown/malformed/unsupported input policy | `fromMap()` applies defaults and direct casts; no general explicit policy/dispatch found | PARTIAL / UNVERIFIED: current fallback behavior is observed; approved handling remains deferred in DC-PLAN-05 and must not be invented here |
| Deterministic canonical serialization/fingerprint | Map/JSON conversion exists; no canonical byte/hash verification path identified | NOT PRESENT in inspected path against the logical canonicalization requirement; no runtime determinism claim made |

**Important boundary:** Database v2 and document schema v1 are distinct version fields, which is a useful separation already present. This does not satisfy the broader approved requirement to distinguish canonicalization, owner payload, validator/ruleset and Persistence Revision domains. No physical schema or migration design is authorized by this finding.

### 22.3 Restore, copy, replacement and legacy compatibility reconciliation

The controlling lifecycle baseline is DC-PLAN-07 and the approved legacy requirements table in the Document Core functional audit.

| Operation / requirement | Approved baseline | Observed source behavior | Assessment |
|---|---|---|---|
| Backup restore identity | Restore preserves identity only under an explicit same-record conflict policy | Backup import reconstructs the document map and calls `ExamDatabase.save`; the database save uses replace semantics for an existing ID | SOURCE BEHAVIOR PRESENT; policy alignment UNVERIFIED because no explicit same-record conflict decision is exposed in the inspected route |
| Independent copy / duplicate | Copy must create new owner-issued IDs and rewrite references | No complete independent-copy/remap path was identified in the inspected Persistence sources | UNVERIFIED in this bounded pass; not classified Missing globally |
| Legacy import identity | Must preserve provenance and use a traceable legacy-to-new mapping | Legacy importer assigns `legacy-<legacyId>` and re-import of the same legacy ID replaces that imported record | PARTIAL; deterministic legacy namespace is visible, but conflict/provenance and full owner-identity mapping are not established |
| Legacy field/function compatibility | REQ-DATA-005 is APPROVED + VERIFY; REQ-LEGACY-001/002/004 are APPROVED; REQ-LEGACY-003 remains PROPOSED | Importer explicitly excludes legacy headers, logos, font paths, passwords and Tarwesah fields; fixtures are synthetic, not authentic production exports | COMPATIBILITY NOT ESTABLISHED. The importer documents exclusions, but there is no authentic legacy corpus or complete legacy-function-to-new-path trace in this evidence set |
| Destructive migration / removal | No legacy function may be removed without explicit approval; no destructive migration inferred from proposed REQ-LEGACY-003 | No destructive migration was executed or inspected in this round | No violation or compliance claim made; retain as a mandatory later acceptance/change-control constraint |

**Restore distinction:** SQLite replace semantics describe what the current save call does when IDs collide. They do not, by themselves, establish the approved product policy for whether restore should replace, reject, merge, or preserve a same-record identity. That policy remains unresolved in DC-PLAN-07 and must stay visible as an open owner/operation contract.

**Legacy distinction:** Synthetic schema-v1 fixtures can demonstrate selected model defaults and map round-trips, but cannot establish compatibility with authentic historical SQLite/document_json records. REQ-DATA-005 therefore remains **APPROVED + VERIFY**, not passed.

### 22.4 Consolidated G4 finding updates

| ID | Round-1 topic | Round-2 disposition |
|---|---|---|
| G4-S01 | Document map serialization | PARTIAL — confirmed known-field map conversion; canonical/full-field proof absent |
| G4-S02 | Page identity and ordering | PAGE ID MISSING in inspected model against approved Core baseline; ordering PARTIAL via list sequence only |
| G4-S03 | Version domains | PARTIAL — DB/document versions present; canonicalization, payload, validator/ruleset and Persistence Revision domains not evidenced |
| G4-S04 | Unknown/future field policy | UNVERIFIED / OPEN POLICY — defaults and direct casts observed; final preserve/reject/quarantine behavior is deferred in DC-PLAN-05 |
| G4-S05 | Backup asset/document consistency | PARTIAL — sequential asset/document writes remain; no encompassing rollback proof |
| G4-S06 | Restore conflict behavior | SOURCE REPLACE SEMANTICS PRESENT; approved same-record conflict policy unresolved |
| G4-S07 | Legacy compatibility | NOT ESTABLISHED — synthetic fixtures and explicit importer exclusions do not satisfy authentic legacy compatibility proof |
| G4-S08 | Test evidence | SOURCE-ONLY — tests authored, not executed; no upgrade/restore fault proof |

### 22.5 Round-2 conclusion and next bounded action

Round 2 establishes the controlling interpretation for the findings that were previously only candidates:

1. Stable Page identity is an approved Core responsibility and is absent from the inspected production model.
2. Page sequence is persisted by list order, but explicit independent order and stable Page identity are not represented.
3. The current DB/document version fields are not a substitute for the distinct canonicalization, owner-payload, validator/ruleset and Persistence Revision domains in the approved logical baseline.
4. Backup restore's replace behavior is observable, but its conformance to the still-unresolved same-record conflict policy cannot be declared.
5. Legacy compatibility remains unverified until the approved old SQLite/document_json compatibility obligation is supported by authentic historical data and a complete trace; synthetic fixtures alone are insufficient.

**Next round:** inspect the remaining G4 lifecycle coverage in the Persistence route inventory—especially create/open/save, page mutation/reorder, deletion, embedded-project replacement, asset references and output/export snapshots—and reconcile each route with the approved lifecycle ownership boundaries. Do not repeat G3 atomicity/recovery analysis; carry its P-01…P-09 findings forward by reference. Do not invent missing policies or implement fixes.

**Change boundary:** Documentation-only. No application source, schema, database, assets, tests, CI, builds, APKs, device operations, PDF or print artifacts were changed or executed.


## G4 Round 3 — Persistence lifecycle route coverage and ownership reconciliation (2026-12-02)

**Gate:** G4 — Serialization, Schema & Lifecycle Coverage.  
**Round status:** ROUND 3 COMPLETE — LIFECYCLE ROUTE REVIEW.  
**Gate status:** G4 IN PROGRESS.  
**Scope:** Reconcile the existing G1 route inventory and bounded production source paths against DC-PLAN-07 (operation lifecycle) and DC-PLAN-08 (accepted-state/output hand-offs). This round does not repeat G3 atomicity/recovery analysis; P-01…P-09 remain carry-forward references only.  
**Method:** Read-only source and decision-record inspection. No application source, tests, CI, build, APK, database, assets, PDF or print artifacts were changed or executed.

### 23.1 Controlling ownership and lifecycle baseline

DC-PLAN-07 distinguishes create, open/load, edit/save, page replace, embedded-project replace-content, backup restore, legacy import, independent copy/duplicate, reorder, delete and export. It assigns orchestration to Command & History, candidate admission to Core, durable commit to Persistence, asset lifecycle to E6, semantic question operations to E7 and reflow to Page Flow. It explicitly leaves same-ID restore conflict, asset sharing/copy behavior and ambiguous legacy mapping deferred.

DC-PLAN-08 requires a known accepted document state/version to be consumed by PDF & Print; Persistence owns durable commit/revision/recovery, while PDF & Print owns preview/render/export/print fidelity. These are approved ownership boundaries, not proof that the current production routes implement them.

### 23.2 Route-by-route findings

| Route | Source-level evidence reviewed | G4 assessment against approved lifecycle baseline |
|---|---|---|
| Create | Existing G1 route record: home-page creation constructs a document and calls `ExamDatabase.save` before opening the editor. | Route exists. The inspected path is a direct raw-document save; Core admission/receipt hand-off is not evidenced (carry forward, not a new G3 assessment). |
| Open / load | Existing G1 route record: startup reloads the document list through `ExamDatabase.all()`; editor receives the selected document. `ExamDatabase.all()` reconstructs rows through `ExamDocument.fromMap`. | Basic list/load reconstruction exists. A separate accepted-state/revision check, graph-integrity validation, and asset-resolution lifecycle are not evidenced in these paths. |
| Edit / save | `ExamEditorPage._save()` calls `ExamDatabase.instance.save(_document())`; the database writes `document.toMap()` with SQLite replace semantics. | Save route exists, but remains a raw model serialization/upsert path. It does not demonstrate the approved accepted immutable candidate hand-off or a persisted Revision (the latter remains G3 P-02 carry-forward). |
| Page add / delete | `_addPage()` appends a new `ExamPage`; `_deleteCurrentPage()` removes the selected list entry and saves. | Add/delete are represented through list mutation and subsequent whole-document save. The inspected `ExamPage` model has no stable Page ID (confirmed in Round 2). |
| Page reorder | The bounded editor route inspection and existing G1 route inventory did not identify a user-facing reorder operation or a dedicated reorder persistence route. | NOT EVIDENCED in the inspected route boundary. Do not infer that list order cannot serialize; list sequence is preserved, as Round 2 records. |
| Document delete | `ExamDatabase.delete(id)` issues a row delete. The G1 complete tracked-Dart scan found no app-level caller. | Low-level database primitive exists; an end-user lifecycle route, Core/E6 reference handling, and delete orchestration are not evidenced. This is not a claim that the primitive itself is absent. |
| Embedded-project replace-content | `_restoreEmbeddedProject()` reads the PDF attachment, reconstructs the document map, extracts embedded image/PDF-background/logo bytes into a newly created RestoredAssets directory, rewrites paths and returns an `ExamDocument`. The import caller then replaces the editor's current pages/settings/content and saves. | Replacement route exists at editor level. The inspected route does not show a Core admission hand-off, explicit operation provenance, owner-issued identity reconciliation, or an E6-managed AssetId/staging lifecycle. The route's exact replace semantics must remain distinct from backup restore; no new policy is inferred. |
| Asset references | `ExamElement.content` and `ExamSheetSettings.logoPath` hold filesystem paths. PDF embedded restore rewrites paths; backup restore decodes path-encoded assets and writes files before saving documents. | Persistence serializes path references; E6 remains the owner of asset identity, bytes, metadata, resolution and lifecycle. Stable AssetId/reference-closure and coordinated ownership hand-off are not evidenced in the inspected model/routes. Carry P-08 forward by reference; do not repeat its atomicity analysis. |
| PDF export / print | Editor captures each page through a `RepaintBoundary`, temporarily changes the selected page, then passes `_document()` and captured images to `ExamPdfExportService.export`. The service serializes the document map and embeds available referenced asset bytes in a PDF attachment; print consumes the generated PDF bytes. | A visual PDF plus editable project payload is present. The route does not evidence an immutable accepted snapshot/version tying all page images, document payload and assets to the same accepted state. Output fidelity/print acceptance remains PDF & Print-owned under DC-PLAN-08, not a Persistence claim. |
| Backup restore | Round 1 and G1 records show asset files are written and document rows are saved sequentially; existing database replace semantics apply on ID collision. | Existing source behavior is known, but approved same-record conflict policy remains unresolved in DC-PLAN-07. Cross-store atomicity/compensation is not re-assessed here; retain the prior G3 P-08/P-09 findings. |
| Independent copy / duplicate | Round 2 found no complete independent-copy/remap path in the inspected Persistence sources. | NOT ESTABLISHED. DC-PLAN-07 requires new owner-issued IDs and rewritten references for a true copy; no route-level proof is added by this round. |

### 23.3 Consolidated lifecycle findings

1. The basic create, open/list, edit/save and page add/delete routes are present in the inspected baseline, but they remain direct model/database paths rather than demonstrated Core-admitted lifecycle hand-offs.
2. Page sequence is serialized through list order; stable Page identity remains absent from the inspected model. A dedicated page reorder operation was not identified in the bounded route inventory.
3. A document-delete database primitive exists, but an application-level deletion lifecycle and its cross-owner effects were not identified in the G1 tracked-source scan.
4. Embedded-project import is a distinct replace-content route. It restores path-based assets before replacing the current editor content and saving; this does not establish the separate backup-restore conflict policy or E6 lifecycle.
5. Asset paths are serialized as references, but E6-owned stable asset identity, managed resolution and full reference lifecycle are not demonstrated by these Persistence paths.
6. PDF export combines captured visual pages with a separately serialized editable project payload and any assets found at their paths. No accepted immutable snapshot/version binding across these inputs is evidenced in the inspected route.
7. These are bounded source findings. They do not establish runtime behavior, and they do not reopen or replace G3's P-01…P-09 assessments.

### 23.4 Evidence boundary and exclusions

- Production source evidence reviewed in this round includes `lib/features/editor/exam_editor_page.dart` (blob `fa121a1df84291e5c92ce5b176aa2c25bf3540f5`), `lib/data/exam_database.dart` (blob `5f30513263c4ba2f590436e06f084b65e43f0e5c`), `lib/data/exam_pdf_export_service.dart` (blob `2070f34d6647238741094df9eb55190e0f90d0bc`), and `lib/data/backup_service.dart` (blob `304d595c89871e8f42ba301863e8a103be9b3a55`).
- Architecture references: Document Core implementation-definition matrix DC-PLAN-07 and DC-PLAN-08; G1 route inventory §§16–17; G4 Rounds 1–2 §§21–22.
- Static inspection only. No tests were executed; no runtime, device, export, print or restore outcome is claimed.
- G3 P-01…P-09, including asset consistency and deletion/recovery failure semantics, are carried forward by reference and not repeated.

### 23.5 Round-3 disposition and next step

**Round 3: COMPLETE. G4: IN PROGRESS.** The route review has reconciled the major lifecycle paths with their approved owners and recorded the remaining evidence gaps without creating new policies or contracts.

**Next — G4 Round 4 (final gate reconciliation):** consolidate G4-S01…S08 with the Round-3 lifecycle findings; check that every G4 scope item and every material route has an explicit evidence classification, owner, limitation and carry-forward destination; then assess the G4 exit criteria. G4 must remain OPEN if any required item is unassessed or lacks sufficient audit evidence. This final round is an audit sufficiency review only and cannot claim production conformance.

**Change boundary:** Documentation-only. No application source, schema, database, assets, tests, CI, builds, APKs, device operations, PDF or print artifacts were changed or executed.


## G4 Round 4 — Final evidence sufficiency and gate exit assessment (2026-12-02)

**Gate:** G4 — Serialization, Schema & Lifecycle Coverage.  
**Round status:** ROUND 4 COMPLETE — FINAL GATE RECONCILIATION.  
**Gate disposition:** **G4 CLOSED — AUDIT EXIT CRITERION MET WITH EXPLICIT DEFERRED ITEMS.**  
**Important qualification:** This closes the G4 audit assessment only. It does not mean the production implementation conforms, that runtime behavior has passed, or that deferred contracts and verification work are complete.  
**Method:** Consolidation of G4 Rounds 1–3, the G4 §4.1–4.6 scope and exit criterion, and approved Document Core DC-PLAN-01…08. Read-only. No application source, tests, CI, build, APK, database, asset, PDF or print artifact was changed or executed.

### 24.1 G4 exit criterion applied

The controlling G4 exit criterion is:

> Each data category has a clear save, restore, and compatibility policy, or a justified deferral with an owner and a later gate identified.

The criterion is an audit-coverage and disposition criterion, not a production-conformance criterion. It permits explicit deferrals; it does not permit unclassified gaps, invented policies, or ownerless unresolved work.

### 24.2 Consolidated G4-S01…S08 disposition

| Finding | Consolidated evidence status | Accountable owner / boundary | Disposition and later destination |
|---|---|---|---|
| G4-S01 — Document serialization | PARTIAL. Known-field map conversion exists; complete canonical envelope, field-by-field preservation and exact accepted-candidate serialization are not evidenced. | Document Core owns envelope/field classification/canonical serialization; domain owners declare payloads; Persistence stores the accepted representation. | DEFERRED, owned. Core contract and owner payload declarations; cross-system proof in G5; formal evidence in G6. |
| G4-S02 — Page identity and ordering | PAGE ID MISSING in inspected model against approved Core baseline. Current sequence is represented by list order; independent order and stable identity are not both represented. | Core owns Page identity, membership and order; Page Flow owns placement/reflow. | DEFERRED, owned. Core identity/graph work and Page Flow integration; G5 integration, G6 evidence review. |
| G4-S03 — Version domains and schema evolution | PARTIAL. SQLite DB v2 and document schema v1 are present. Canonicalization, owner payload, validator/ruleset and Persistence Revision domains, deterministic adapters and migration/recovery evidence are not established. | Persistence owns DB schema migration and durable revision; Core owns document schema/canonicalization; E1–E7 own payload versions. | DEFERRED, owned by the respective authorities. Owner contracts and integration in G5; migration/compatibility proof in G6. |
| G4-S04 — Unknown/future/malformed fields | UNVERIFIED / OPEN POLICY. Defaults and direct casts are observed; no general preservation/rejection/quarantine policy is evidenced. | Core owns document-envelope/version interpretation; engine owners own payload interpretation; Persistence owns physical DB migration. | EXPLICITLY DEFERRED by DC-PLAN-05 to Core and owner payload contracts. No behavior is invented. Carry to G5/G6. |
| G4-S05 — Backup asset/document consistency | PARTIAL. Asset embedding/restoration exists; sequential writes are visible; complete cross-store transaction/compensation is not established here. | E6 owns asset identity, bytes, staging and lifecycle; Persistence owns durable document commit/recovery; Core owns document reference integrity. | DEFERRED, shared ownership explicit. E6/Persistence integration and failure evidence in G5/G6. G3 P-08/P-09 remain authoritative for prior failure semantics; not re-audited here. |
| G4-S06 — Restore conflict and identity behavior | SOURCE REPLACE SEMANTICS PRESENT; approved detailed same-ID conflict behavior remains an unresolved owner/operation contract. Copy/remap route is not established. | Command & History owns orchestration; producer owns provenance; Core owns admission; Persistence commits; E6/E7 own their IDs/references/semantics. | EXPLICITLY DEFERRED under DC-PLAN-07. Restore/copy operation contracts and integrated proof in G5/G6. No replace/merge/append policy inferred. |
| G4-S07 — Legacy compatibility | NOT ESTABLISHED. Importer and synthetic fixtures exist, but authentic historical corpus and complete legacy-to-new trace are absent; known exclusions remain documented. | Legacy importer/producer owns source transformation and provenance; Core owns accepted envelope/identity integrity; payload owners own their semantics. | REQ-DATA-005 remains APPROVED + VERIFY. Authentic corpus and compatibility trace deferred to later authorized verification, tracked through G5/G6. |
| G4-S08 — Test and runtime evidence | SOURCE-ONLY. Relevant test source exists; no tests were executed, and no runtime, migration, restore, export or print result is claimed. | Each owning system supplies its own acceptance evidence; Persistence supplies durable round-trip/migration/recovery evidence. | EXPLICITLY DEFERRED to G6/formal acceptance and the later authorized verification phase. Current no-test/no-CI authorization remains respected. |

### 24.3 Lifecycle route coverage reconciliation

| Lifecycle category | Round-3 route disposition | Owner / follow-up |
|---|---|---|
| Create, open/load, edit/save | Basic routes present; direct persistence paths do not demonstrate the approved Core-admission/accepted-candidate hand-off. | Producer + Command & History + Core + Persistence; G5 |
| Page add/delete/reorder | Add/delete source routes present; stable Page ID absent; dedicated reorder route not evidenced. | Core + Page Flow + Command & History; G5 |
| Document delete | Database primitive present; application-level delete lifecycle/cross-owner effects not evidenced in the bounded scan. | Command & History + Core + E6/E7 + Persistence; G5 |
| Embedded-project replace-content | Editor-level replacement and path-based asset extraction present; Core/E6 hand-offs and identity reconciliation not evidenced. | Producer + Core + E6 + Persistence; G5 |
| Asset references | Filesystem paths serialized; approved stable AssetId/reference ownership is not demonstrated in these routes. | E6 + Core + Persistence; G5 |
| PDF/export/print snapshot | Visual page captures and editable project payload are combined; a single accepted immutable snapshot/version binding is not evidenced. | Core + Persistence + Page Flow + PDF & Print; G5 |
| Backup restore | Existing save/replace and asset restore behavior recorded; detailed conflict policy and full recovery evidence remain deferred. | Command & History + Core + Persistence + E6; G5/G6 |
| Independent copy/duplicate | Complete independent identity remap route not established. | Command & History + Core + E6/E7 + Persistence; G5 |

### 24.4 G4 exit decision

**Decision: G4 CLOSED — AUDIT EXIT CRITERION MET WITH EXPLICIT DEFERRALS.**

Basis:

1. All eight registered G4 findings have a current evidence classification; none is left silently unassessed.
2. The serialization, schema/versioning, restore, legacy, asset, delete/copy/replace and output lifecycle categories have been reconciled against the approved architecture baseline.
3. Unresolved behaviors are explicitly marked as deferred rather than converted into invented policies. Their accountable owners and later destinations are recorded above.
4. Test/runtime limitations are explicit. No source-only test assertion is promoted to a passing result.
5. G3 P-01…P-09 remain carry-forward evidence and are not reopened by this closure.

**Closure boundary:** G4 closure means the Persistence audit has completed its serialization/schema/lifecycle coverage assessment and has assigned its remaining work. It does not close G5 or G6, does not certify production conformance, and does not authorize implementation.

### 24.5 Persistence gate status after G4

| Gate | Status |
|---|---|
| G0 — Baseline & Audit Control | CLOSED |
| G1 — Route Discovery | CLOSED |
| G2 — Ownership & Architecture | ASSESSMENT COMPLETE; EXIT CRITERION NOT MET |
| G3 — Existing Obligations & Failure Semantics | CLOSED |
| G4 — Serialization, Schema & Lifecycle Coverage | **CLOSED — WITH EXPLICIT DEFERRALS** |
| G5 — Cross-System Integration & Feasibility | NOT STARTED |
| G6 — Formal Closure Review | NOT STARTED |

**Next gate:** G5 — Cross-System Integration & Feasibility. Begin with an ownership-and-dependency map across Core, Command & History, E6, E1–E7, Page Flow and PDF & Print. Reuse the deferred items above; do not reopen G4 or repeat G3. G5 is an audit track only and remains subject to the no-code/no-tests/no-CI/no-build boundary.

**Change boundary:** Documentation-only. No application source, schema, database, assets, tests, CI, builds, APKs, device operations, PDF or print artifacts were changed or executed.


## 25. G5 — Cross-System Integration & Feasibility

### G5 Round 1 — ownership and dependency map reconciliation (2026-12-02)

**Gate:** G5 — Cross-System Integration & Feasibility.  
**Round status:** ROUND 1 COMPLETE — OWNER / DEPENDENCY MAP RECONCILED.  
**Gate status:** G5 IN PROGRESS — NOT READY TO CLOSE.  
**Purpose:** Establish the authoritative cross-system boundary map for Persistence by reconciling the already-recorded owner decisions and integration edges. This is not a new architecture design, feasibility experiment, or contract-definition exercise.

**Evidence baseline:** repository `mmnmmn3232-stack/exam-editor-pro` is NOT used. The active repository is `mmnmmn3232-stack/exam-editor-pro-build`, branch `phase-2-engine-map`. This round inspected the current Persistence plan, the Shared-System ↔ Engine Integration Edge Ledger, the Document Core final implementation-definition matrix, the Four Shared Systems final implementation-definition matrix, and the Command & History audit plan. The edge ledger is the controlling consolidated reference for the cross-system relationships summarized below.

#### 25.1 Architectural boundary confirmed

The architecture contains **five shared systems**: Document Core, Command & History, Persistence, Page Flow, and PDF & Print. They are not additional engines. **E1–E7 remain the seven engines** and retain their domain responsibilities. E6 is the asset-owning engine; it is not a sixth shared system.

The owner boundaries relevant to Persistence remain:

- **Document Core:** owns document structure, identity/graph integrity, semantic document-wide validation, and the final accept/reject decision for a candidate.
- **Command & History:** owns logical operation orchestration, grouping, undo/redo and operation/history publication. It does not own durable database commit or recovery.
- **Persistence:** owns durable storage, database/schema migration, durable revision/concurrency, exact accepted-state storage and persistence recovery. It does not own engine semantics or Core admission.
- **E1–E7:** own their respective domain payload meaning, validation and payload-version obligations. They do not write directly to Persistence; their canonical payloads reach it through the Core-admitted document representation.
- **E6 Assets:** owns AssetId, asset bytes, metadata, variants and asset lifecycle. Persistence owns the database side of document durability; the asset/document relationship is a coordinated cross-owner edge.
- **Page Flow:** owns measurement aggregation, pagination, fragmentation, continuation and reflow. It consumes accepted document/page state and produces a derived layout projection; it does not become a second canonical document writer.
- **PDF & Print:** owns output projection/composition, PDF/print mechanics and output fidelity. It consumes a selected accepted state/revision plus Page Flow and engine projections; output failure must not mutate canonical source state.

No ownership contradiction was identified in this bounded reconciliation. This finding confirms consistency of the recorded owner map only; it does not prove that production code follows it.

#### 25.2 Persistence integration edge register

| Edge | Relationship and classification | Data / responsibility crossing the boundary | Current audit disposition |
|---|---|---|---|
| SYS-CORE-PERS | Document Core → Persistence; direct shared-system edge | Exact Core-admitted candidate, trusted admission/fingerprint context and expected base revision; Persistence returns durable revision and commit outcome for reconciliation. | **CRITICAL / OPEN.** The authority boundary is established. Concrete receipt verification/consumption, CAS/revision binding, exact-candidate commit proof and indeterminate-outcome reconciliation remain technically unresolved. |
| SYS-CH-PERS | Command & History ↔ Persistence; direct shared-system edge | Operation identity, durable commit outcome/revision, and the signal needed for post-commit result/history publication and recovery. | **CRITICAL / OPEN.** Owner split is established. Durable publication, acknowledgement/deduplication, retry and restart recovery remain unresolved at the technical-contract/evidence level. |
| PERS-E6 | Persistence ↔ E6; conditional direct cross-store edge, coordinated with Core and Command & History | Persistence database transaction/revision and document references; E6 AssetId, catalog metadata, managed bytes/variants, hashes and asset lifecycle. | **CRITICAL / OPEN.** Split ownership is established. Cross-store staging/promotion/compensation, restore consistency, orphan protection and crash/indeterminate recovery are not demonstrated. Existing source inspection records asset-file writes before SQLite save in the inspected restore path, without evidenced unified compensation. |
| SYS-PERS-PF | Persistence → Page Flow / Page Flow reads accepted state; mediated read/derived-state edge | Durable accepted revision and persisted page/layout inputs; distinction between canonical page state and recomputable layout/cache data. | **OPEN / PARTIALLY DEFINED.** Ownership direction is recorded. Durable-versus-derived page/layout classification and revision-bound layout input/output association remain unresolved. |
| SYS-PERS-OUT | Persistence → PDF & Print; accepted-state selection edge | Explicit accepted snapshot/revision selected for preview, export and print. | **OPEN.** The requirement to consume a known accepted state is recorded. Selection of current in-memory accepted candidate versus last durably saved state, and the exact snapshot hand-off, must follow the approved output/Command & History policy; do not infer a choice. |
| PERS-E1/E2/E3/E4/E5/E7 | No direct engine → Persistence edge; mediated through Document Core | Versioned owner payloads included in the candidate admitted by Core; Persistence stores the exact accepted document representation. | **BOUNDARY ESTABLISHED.** Engine payload serialization/version migration belongs to each engine/Core boundary; database revision, transaction and database migration remain Persistence-owned. A direct engine-to-database write is a bypass, not an intended integration. |

#### 25.3 Critical integration chain and secondary integrity dependency

The consolidated critical path is:

`Engine / producer mutation → Command & History coordination (where applicable) → Document Core admission → Persistence exact accepted-state commit → durable outcome/revision reconciliation → Command & History result/history publication`

This sequence is an architectural dependency map, not an approved new protocol or proof of an existing production call chain. Each transition must remain distinguishable: proposal, Core acceptance, durable commit, and operation/history publication are not interchangeable states.

A second critical integrity dependency runs across **E6 ↔ Persistence**, coordinated with Core and Command & History: asset staging and integrity must be reconciled with document-reference admission and durable commit, including cancellation, restore, compensation, orphan protection and indeterminate outcomes. The present source evidence does not establish a unified cross-store recovery mechanism.

Page Flow and PDF & Print are downstream accepted-state consumers/projections. They must not create alternate canonical mutation or persistence paths. Their results need a clear association with the accepted source revision; the exact snapshot/layout binding remains open.

#### 25.4 Feasibility classification — what this round can and cannot conclude

| Question | Round-1 finding |
|---|---|
| Are the owner boundaries internally consistent? | **YES, at the recorded architecture/specification level.** No conflicting owner assignment was found in the inspected edge map. |
| Is the intended integration topology identifiable? | **YES.** The direct, mediated, conditional and no-direct-edge relationships are recorded above. |
| Is the end-to-end integration technically feasible and enforceable from existing contracts? | **NOT ESTABLISHED.** Critical receipt/commit/reconciliation and cross-store recovery details remain open. |
| Does the current production implementation conform to this topology? | **NOT ESTABLISHED.** This round is based on architecture/decision records and bounded source observations already recorded in prior gates; it does not claim end-to-end runtime evidence. |
| Are the remaining gaps ownerless? | **NO at the system-boundary level.** They remain assigned to the relevant system owners; detailed joint technical interfaces and acceptance evidence remain outstanding. |

#### 25.5 Carry-forward register (no re-audit)

| Carry-forward | Accountable owner(s) | Required later treatment |
|---|---|---|
| Exact accepted-candidate / receipt verification and durable revision/CAS reconciliation | Document Core + Persistence | Reconcile the existing DC-ADM-001 / DC-PLAN-03 and PERS-PLAN-01 obligations; do not define a new mechanism in this round. |
| Commit outcome, durable delivery and History publication/recovery | Persistence + Command & History, with Core as admission authority | Reconcile the approved Bundle A/B policy boundaries and the relevant CH/Persistence plans. |
| Asset/document cross-store lifecycle and recovery | E6 + Persistence + Command & History + Core | Carry forward the approved E6 ownership policy and existing G3 P-08/P-09 findings; do not repeat G3 failure analysis. |
| Engine payload/version obligations | E1–E7 respective owners + Document Core | Keep each payload semantic and version owner-specific; do not create direct engine database access. |
| Accepted revision and Page Flow state association | Persistence + Page Flow + Core | Classify canonical page inputs versus derived layout/cache outputs and identify the unresolved revision association. |
| Output snapshot selection and hand-off | PDF & Print + Command & History + Persistence + Core | Reconcile the existing approved output policy and DC-PLAN-08; do not choose a snapshot policy by inference. |

#### 25.6 Round-1 conclusion and next bounded action

**Round 1 conclusion:** the owner/dependency topology is sufficiently identifiable and no ownership contradiction was found. However, the critical end-to-end integration is **not technically established**. The exact Core-admission-to-Persistence-commit boundary, Command & History publication/recovery, E6 cross-store integrity, revision-bound Page Flow state and output snapshot selection remain open.

**Round 1 disposition: COMPLETE — MAP RECONCILED; G5 REMAINS OPEN.** This is not G5 closure, technical feasibility approval, production conformance, or implementation authorization.

**Next bounded round:** trace the major lifecycle hand-offs (create/edit/save, page mutation/reflow, asset-bearing question changes, restore/import/replace, and preview/export/print) against the edges above. For each, distinguish documented target, observed source route, missing contract, owner, and later acceptance evidence. Reuse G3/G4 findings by reference; do not reopen their assessments or repeat their failure analysis.

**Change boundary:** Documentation-only. No application code, schema, database, assets, tests, CI, build, APK, device, PDF or print activity was performed or authorized.


## 26. G5 — Round 2: lifecycle hand-off and source-route trace (2026-12-02)

**Gate:** G5 — Cross-System Integration & Feasibility.  
**Round status:** **ROUND 2 COMPLETE — FIVE LIFECYCLE ROUTES TRACED.**  
**Gate status:** **G5 IN PROGRESS — NOT READY TO CLOSE.**  
**Scope:** Static inspection of the five bounded lifecycle routes named in §25.6, against the active branch source and existing approved/documented ownership boundaries. This round records current source paths; it does not infer runtime behavior, invent a contract, or reopen G3/G4.

**Source baseline:** `mmnmmn3232-stack/exam-editor-pro-build`, branch `phase-2-engine-map`. Inspected source files and blob SHAs:

| Source | Blob SHA | Route relevance |
|---|---|---|
| `lib/features/exams/exam_home_page.dart` | `e175fc5f509b62f0be48d6c944d03f4b05e84544` | New-document creation and initial database write |
| `lib/features/editor/exam_editor_page.dart` | `fa121a1df84291e5c92ce5b176aa2c25bf3540f5` | Editor-local mutation, save, page operations, PDF import, embedded-project restore, export and print hand-off |
| `lib/data/exam_database.dart` | `5f30513263c4ba2f590436e06f084b65e43f0e5c` | SQLite schema/open, save, list and delete |
| `lib/data/backup_service.dart` | `304d595c89871e8f42ba301863e8a103be9b3a55` | Portable backup and restore |
| `lib/data/legacy_import_service.dart` | `aff4d54e89d826a980d6fb562aacc8a5ca6cdde9` | Legacy database/XML import |
| `lib/data/exam_pdf_export_service.dart` | `2070f34d6647238741094df9eb55190e0f90d0bc` | PDF artifact creation and embedded project payload |
| `docs/architecture/PHASE-2_FOUR_SHARED_SYSTEMS_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` | `8a07cae281b5f74b1951717bd7ba3d11400a37e0` | Existing target boundaries and later acceptance requirements |
| `docs/architecture/PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md` | `3bd1ce13efe80a7c1e213cfd00fb07a0255d8c3e` | Cross-system edge status and owner map |

### 26.1 Classification rule

Every finding below is separated into four categories:

- **Documented target / approved policy:** an existing owner-approved principle or documented target. A target does not prove implementation.
- **Source-observed route:** a static call/data path visible in the inspected source. It does not prove successful runtime behavior.
- **Missing or unverified hand-off:** a required cross-system transition, identity binding, recovery rule or acceptance proof not established by the inspected source.
- **Owner and later acceptance evidence:** the existing responsibility owner and the proof category required at a later authorized acceptance stage. These are not new contracts or newly approved requirements.

### 26.2 Route R2-01 — create, edit and save

**Documented target / approved policy**

- Document Core owns the final accept/reject decision for a canonical candidate.
- Persistence stores only the exact Core-admitted candidate and owns durable storage/revision/recovery.
- Command & History coordinates the operation lifecycle and publishes the result/history only after the applicable durable outcome.
- These are existing boundaries in §§2.1–2.2 and the SYS-CORE-PERS / SYS-CH-PERS edges; they are not evidence of the current production path.

**Source-observed route**

- `ExamHomePage._create()` constructs a new `ExamDocument` and calls `ExamDatabase.instance.save(doc)` before opening the editor (`exam_home_page.dart`, around lines 34–49).
- `ExamEditorPage._document()` reconstructs an `ExamDocument` from the widget's original ID/createdAt/schemaVersion plus editor-local title, subject, pages and sheet settings (`exam_editor_page.dart`, around lines 87–95).
- `_save()` calls `ExamDatabase.instance.save(_document())` directly (`exam_editor_page.dart`, around lines 97–124).
- `ExamDatabase.save()` inserts the map using `ConflictAlgorithm.replace` (`exam_database.dart`, around lines 42–46). No revision/CAS parameter, Core admission receipt, immutable accepted snapshot, or commit result object is exposed by this method.

**Missing / unverified hand-off**

- No source-observed Command & History dispatch/admission hand-off in these routes.
- No source-observed Document Core validation/acceptance call before the database write.
- No source-observed proof that the row written is byte-for-byte / semantically the exact accepted candidate.
- No durable document revision or expected-base-revision reconciliation is visible in this save API.
- A successful return from `save()` is only the completion of this method call; it is not evidence of the target Core receipt, cross-system operation publication, or runtime crash recovery.

**Owner and later acceptance evidence**

- **Owners:** Command & History (operation coordination); Document Core (candidate admission); Persistence (durable commit, revision and recovery).
- **Later evidence:** trace create/edit through the complete owner chain; prove rejected candidates cannot reach storage; bind the committed row to the exact admitted candidate and expected revision; demonstrate stale-write/conflict and indeterminate-commit handling; prove operation/history publication follows the durable outcome. Execution is deferred until separately authorized.

**Route disposition:** **SOURCE PATH PRESENT; TARGET HAND-OFF NOT ESTABLISHED.**

### 26.3 Route R2-02 — page mutation and question reflow

**Documented target / approved policy**

- Document Core owns canonical Document/Page identity and graph integrity.
- Page Flow owns measurement aggregation, pagination, fragmentation, continuation and reflow; its output is a derived projection, not a second canonical document writer.
- Persistence owns durable accepted page/document state, while canonical-versus-derived classification and revision-bound layout association remain open in edge `SYS-PERS-PF`.

**Source-observed route**

- `_setElements()` replaces the current `ExamPage` in the editor's local `_pages` list, marks the editor dirty and calls `_save()` (`exam_editor_page.dart`, around lines 351–357).
- Question insertion and editing update editor-local elements. The question reflow routine rebuilds question groups across `_pages`, constructs replacement `ExamPage` objects and then calls `_save()` (`exam_editor_page.dart`, around lines 733–896).
- Page creation appends an `ExamPage`; page deletion removes an item from `_pages`; both are followed by direct save (`exam_editor_page.dart`, around lines 924–974).
- The inspected source does not show a distinct Page Flow service boundary in these paths. The page list order is represented by the in-memory list; the model/source audit records no stable Page ID in the current `ExamPage` representation.

**Missing / unverified hand-off**

- No evidence that page/question mutations are represented as Command & History operations or admitted by Document Core before persistence.
- No stable canonical Page identity / revision association is evidenced in the inspected model-to-save path.
- The local reflow routine is source-observed behavior, not proof of a complete Page Flow contract, deterministic cross-session output, or approved semantic-fragment identity.
- No explicit distinction is evidenced in the save path between durable canonical page inputs and recomputable layout/cache output.
- No revision binding between a persisted document and a Page Flow projection is established.

**Owner and later acceptance evidence**

- **Owners:** Document Core (Page identity/order and canonical graph); Page Flow (reflow/fragmentation); E1 and relevant content engines (their coordinate/measurement semantics); Persistence (durable accepted page state); Command & History (operation lifecycle).
- **Later evidence:** page add/delete/reorder and question reflow traced through the approved lifecycle; stable identity preserved across reorder/reflow; accepted document revision associated with the derived layout; repeatable layout evidence for the same accepted input; no derived projection written as an alternate canonical source. No tests were run in this round.

**Route disposition:** **EDITOR-LOCAL PAGE/REFLOW PATH PRESENT; SHARED PAGE-FLOW / CORE / COMMAND HAND-OFF NOT ESTABLISHED.**

### 26.4 Route R2-03 — asset-bearing question/content changes

**Documented target / approved policy**

- E6 owns logical AssetId, asset metadata, managed bytes, variants, storage location and lifecycle.
- Document Core owns document-reference integrity/admission; Persistence owns database durability/revision; the document/asset lifecycle is a coordinated cross-owner edge.
- The E6/Persistence edge is **CRITICAL / OPEN**. The accepted asset policy distinguishes stable AssetId from filename, path, URI or content hash. The policy is a target specification, not production conformance evidence.

**Source-observed route**

- Custom logo selection copies the picked file into the app's `Branding` directory, stores the resulting absolute path in `ExamSheetSettings.logoPath`, marks the editor dirty and calls `_save()` (`exam_editor_page.dart`, around lines 127–163).
- PDF import writes page-image files into `ImportedPdf/PageImages` before the corresponding `pdf_background` elements, whose `content` stores file paths, are saved with the document (`exam_editor_page.dart`, around lines 389–397 and 524–577).
- The current document model serializes image/PDF-background paths inside element content and the logo path inside sheet settings; the inspected source does not expose a stable AssetId/catalog/reference service in these routes.
- Backup/PDF portability code reads referenced files by path and embeds bytes keyed by the path or basename-derived backup marker; it does not demonstrate an E6-managed identity/reference catalog.

**Missing / unverified hand-off**

- Stable AssetId, normalized owner-to-asset reference relations, catalog transaction and managed-byte resolver are not evidenced in these production paths.
- No single atomic transaction across file staging/promotion and SQLite document commit is evidenced.
- Cancellation, failure after file creation but before document save, process interruption, orphan cleanup, shared-reference protection and commit-indeterminate recovery are not demonstrated.
- The inspected route is consistent with the previously recorded finding that physical asset writes can precede the document database write; this round does not repeat G3 failure analysis or claim a new failure test.

**Owner and later acceptance evidence**

- **Owners:** E6 (asset identity/bytes/catalog/lifecycle); Persistence (database/document commit and recovery); Document Core (reference admission); Command & History (logical operation/cancel/undo lifecycle).
- **Later evidence:** prove stable AssetId/reference round-trip; inject failure at each existing stage under an authorized test plan; verify no accepted reference points to missing bytes, no active reference is deleted, no orphan is silently adopted, and restore/undo can recover required assets. Cross-store acceptance must be joint E6/Persistence/Core/Command & History evidence.

**Route disposition:** **PATH-BASED ASSET FILES PRESENT; E6 CATALOG AND CROSS-STORE INTEGRITY HAND-OFF NOT ESTABLISHED.**

### 26.5 Route R2-04 — import, restore and replacement

**Documented target / approved policy**

- Import/restore are producers of candidate document state, not alternate authorities.
- Document Core remains the final candidate admission boundary; Command & History owns the logical operation; Persistence owns durable commit; E6 owns asset bytes and lifecycle.
- Existing target matrices require backup/restore to preserve document and referenced asset integrity, with joint asset/database recovery. They do not authorize this round to select a new conflict or identity policy.

**Source-observed route**

- **PDF import:** `_importPdf()` first copies the selected original PDF into app-owned `ImportedPdf/Originals`. For an embedded project, `_restoreEmbeddedProject()` writes extracted asset files under `RestoredAssets`, reconstructs an `ExamDocument`, and the caller replaces editor-local pages/title/subject/settings before direct `_save()`. For generic PDFs, rendered page PNGs are written under `PageImages`, then imported pages are added/replaced in local state and directly saved (`exam_editor_page.dart`, around lines 196–280 and 378–577).
- **Backup restore:** `BackupService.importBackup()` decodes the backup, writes extracted image/PDF/logo files to their destination folders, rewrites path references and then calls `ExamDatabase.instance.save(ExamDocument.fromMap(map))` for each document (`backup_service.dart`, around lines 60–124).
- **Legacy import:** `LegacyImportService.pickAndImport()` reads the selected legacy SQLite/XML data, constructs `ExamDocument` instances and saves each directly to `ExamDatabase` (`legacy_import_service.dart`, around lines 26–190).
- The database save uses replacement conflict behavior for an existing primary key. The legacy importer explicitly uses a deterministic `legacy-${legacyId}` document ID and comments that re-import replaces that imported record.

**Missing / unverified hand-off**

- No common command/orchestration or Core-admission call is evidenced for the inspected PDF, backup and legacy import routes.
- Backup restore performs file writes and database writes sequentially, per document; no unified all-or-nothing DB+filesystem transaction, compensation journal or restart recovery is evidenced.
- PDF import preserves an app-owned original copy and may restore an embedded project, but this is not proof of canonical schema validation, asset identity integrity or atomic replacement.
- Same-ID replacement behavior is observable at the SQLite conflict policy, but a complete owner-approved conflict policy for general restore/import (replace, skip, merge, remap, or reject) is not established by that observation.
- A partial import/restore may leave extracted files or already-saved earlier documents if a later stage/document fails; this is a static consequence of the sequential code path, not an executed failure result.

**Owner and later acceptance evidence**

- **Owners:** Command & History (import/restore operation); Document Core (candidate validation/admission and identity graph); Persistence (database commit, import/restore durability and recovery); E6 (asset staging and lifecycle); E7 / domain engines (semantic identity and payload meaning).
- **Later evidence:** clean-install round-trip for backup and embedded PDF project; authentic legacy corpus mapping; conflict/duplicate identity cases; asset manifest/reference verification; injected failures before/after file promotion and each database commit; proof of compensation/restart recovery and preservation of prior valid data. These acceptance categories are already represented in the shared-system matrices; no tests were executed here.

**Route disposition:** **IMPORT/RESTORE ROUTES PRESENT; UNIFIED ADMISSION, IDENTITY AND CROSS-STORE RECOVERY NOT ESTABLISHED.**

### 26.6 Route R2-05 — preview, export and print

**Documented target / approved policy**

- PDF & Print owns output composition/rendering and output fidelity.
- It consumes a known accepted document state/version, Page Flow output and engine-owned render projections. It must not use the editor viewport as the canonical semantic source.
- Persistence supplies the durable accepted state/revision selection; the exact snapshot selection and hand-off remain open in edge `SYS-PERS-OUT`.
- The existing matrix classifies current raster export as a partial foundation, not a complete semantic renderer or output acceptance.

**Source-observed route**

- `_exportPdf()` iterates through editor-local `_pages`, changes the visible `_pageIndex`, captures each rendered editor page via `RenderRepaintBoundary.toImage()`, and passes those PNGs plus the current in-memory `_document()` to `ExamPdfExportService.export()` (`exam_editor_page.dart`, around lines 282–349).
- `ExamPdfExportService.export()` creates A4 PDF pages containing the supplied PNGs, attaches an `exam_editor_project.json` payload with document data and path-keyed Base64 assets, then writes the PDF file (`exam_pdf_export_service.dart`, around lines 12–108).
- Print uses the generated PDF bytes through `Printing.layoutPdf()` in the same editor export flow.
- The inspected export route checks `_saving` but does not first load a persisted accepted snapshot/revision from Persistence or establish that the editor-local candidate has passed Core admission. It may therefore consume current in-memory editor state rather than the last durable row; this is a source-route distinction, not a claim about a particular user-visible runtime outcome.

**Missing / unverified hand-off**

- No explicit accepted snapshot/revision selection or Persistence read/receipt is visible in the export/print call path.
- No Page Flow layout projection is passed to the export service; page output is captured from the current editor widget.
- The exact rule for exporting current accepted-but-unsaved state versus last durably saved state remains unresolved; this round does not choose between them.
- Raster page capture and a successful print API hand-off do not prove semantic PDF fidelity, reproducibility independent of viewport/widget rendering, or physical printer correctness.
- The embedded editable project attachment is a portability convenience in the current source, not proof of a canonical independent backup/restore contract.

**Owner and later acceptance evidence**

- **Owners:** PDF & Print (artifact and output fidelity); Persistence (durable state/revision); Document Core (accepted-state identity); Page Flow (layout projection); E1–E7 (semantic/render projections); Command & History (operation state and publication boundary).
- **Later evidence:** prove export and print use the explicitly selected accepted revision and corresponding Page Flow projection; compare editor preview, generated PDF and print output against the same approved fixtures; test independent rendering without relying on viewport screenshots; verify embedded project restore separately from visual PDF fidelity; physical-print evidence remains a distinct acceptance class.

**Route disposition:** **RASTER EXPORT / PRINT HAND-OFF PRESENT; ACCEPTED-REVISION AND PAGE-FLOW INPUT BINDING NOT ESTABLISHED.**

### 26.7 Consolidated route matrix

| Route | Source-observed implementation | Main missing / unverified hand-off | Accountable owners | Round-2 disposition |
|---|---|---|---|---|
| R2-01 Create/edit/save | UI creates and edits `ExamDocument`; direct SQLite save/replace | Command coordination, Core admission receipt, exact accepted candidate, revision/CAS and durable outcome reconciliation | Command & History + Core + Persistence | **NOT ESTABLISHED** |
| R2-02 Page mutation/reflow | Editor-local page list, question reflow, direct save | Canonical Page identity, Page Flow boundary, accepted-revision binding and canonical/derived split | Core + Page Flow + E1/E7 + Persistence + Command & History | **NOT ESTABLISHED** |
| R2-03 Asset-bearing content | Path-based files copied/written before document save | Stable AssetId/catalog/reference relations and cross-store atomicity/recovery | E6 + Persistence + Core + Command & History | **NOT ESTABLISHED** |
| R2-04 Import/restore/replace | PDF, backup and legacy routes reconstruct/write assets and directly save documents | Shared operation/admission boundary, conflict policy, cross-store compensation and restart recovery | Command & History + Core + Persistence + E6 + domain owners | **NOT ESTABLISHED** |
| R2-05 Preview/export/print | Widget capture to PNG, A4 PDF generation, project attachment and print API hand-off | Accepted revision selection, Page Flow projection binding, independent output fidelity evidence | PDF & Print + Persistence + Core + Page Flow + engines + Command & History | **NOT ESTABLISHED** |

### 26.8 Round-2 findings and feasibility conclusion

1. **All five lifecycle route families have source-observed paths.** The repository is not devoid of create/save, page, asset, import/restore or output behavior.
2. **The observed paths are predominantly editor-/service-local and direct.** The inspected production routes call the database directly or construct output from in-memory UI state; the intended shared-system chain is not evidenced end to end.
3. **The highest-risk integration gap remains E6 ↔ Persistence.** File writes/copies and database document writes are separate sequential operations in the observed paths. The accepted split ownership is known, but the production catalog/identity and cross-store recovery hand-off is not established.
4. **The output edge remains unresolved.** The export route consumes the visible editor widget and current in-memory document; no explicit durable accepted revision or Page Flow projection is bound to the artifact.
5. **The page-flow edge remains unresolved.** Current local reflow code is not evidence of a complete shared Page Flow service or revision-bound derived projection.
6. **No new owner conflict was discovered.** The source routes demonstrate conformance gaps against the already-recorded ownership boundaries; they do not justify transferring ownership or creating new interfaces.
7. **No runtime claim is made.** Static source inspection does not establish that a particular save/import/export succeeds, nor that failure recovery works. No tests, CI, build, APK, device, PDF generation, or print activity was performed.

**Round-2 conclusion:** The five major route families are traceable at source level, and the main gaps between current source behavior and the documented integration target are now localized. End-to-end integration feasibility remains **NOT ESTABLISHED** because Core admission, command orchestration, durable revision reconciliation, asset cross-store recovery, Page Flow revision binding and output snapshot selection are not evidenced as an integrated chain.

**Round-2 disposition: COMPLETE — FIVE ROUTES TRACED; G5 REMAINS OPEN.** This does not close G5, G2, Persistence, Document Core, or any other shared-system audit. It does not authorize API/schema design, contract freeze, implementation, testing, or Phase 3.

### 26.9 Next bounded action

The next G5 round should reconcile the already-recorded acceptance/evidence expectations for the critical edges—not repeat the source tracing above and not reopen G3/G4:

- SYS-CORE-PERS: accepted-candidate identity/receipt and durable revision evidence boundary.
- SYS-CH-PERS: commit outcome to operation/history publication and restart/retry boundary.
- PERS-E6: cross-store integrity and recovery evidence already required by the accepted E6 policy.
- SYS-PERS-PF: canonical page inputs versus derived layout outputs and revision association.
- SYS-PERS-OUT: accepted snapshot selection and output revision traceability.

For each edge, record whether the later acceptance evidence is already specified, incomplete, or unassigned; retain owner decisions that remain open. Do not define the mechanism or choose unresolved policy in Persistence's audit.

**Change boundary:** Documentation-only. No application source, database, schema, asset, test, CI, build, APK, device, PDF or print artifact was changed or generated by this round.


## 27. G5 — Round 3: acceptance-evidence reconciliation across five critical edges (2026-12-02)

**Gate:** G5 — Cross-System Integration & Feasibility.  
**Round status:** **ROUND 3 COMPLETE — ACCEPTANCE EVIDENCE RECONCILED.**  
**Gate status:** **G5 IN PROGRESS — NOT READY TO CLOSE.**  
**Scope:** Reconcile what the existing controlling documents actually specify for later acceptance on SYS-CORE-PERS, SYS-CH-PERS, PERS-E6, SYS-PERS-PF and SYS-PERS-OUT. This round does not repeat source-route tracing, reopen G3/G4, design mechanisms, freeze contracts, or claim that specified evidence has been executed.

**Inspected controlling references on `phase-2-engine-map`:**

- `PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md` — §4 shared-system spine, §5.1–§5.8 focused contract/owner decisions, §6 integrated acceptance crosswalk and §7 open decisions.
- `PHASE-2_FOUR_SHARED_SYSTEMS_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` — §4 Persistence work packages PERS-PLAN-01…04; §5 Page Flow PF-PLAN-01…04; §6 PDF & Print OUT-PLAN-01…05; §8 cross-system evidence ledger.
- `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` — §§14.2–14.6 current source-evidence and shared-system status.
- This Persistence execution plan — §§25–26 owner/dependency map and five source-observed route families.

**Evidence vocabulary used in this round**

- **Specified:** a controlling document names the acceptance outcome and minimum proof category/scenario.
- **Partially specified:** the target and some proof categories exist, but a material decision, boundary, fixture, threshold, or owner contract remains open.
- **Unassigned:** no accountable owner or later proof category is identified in the controlling references inspected.
- **Authored:** test/specification source exists; this does not mean it was run or passed.
- **Executed / accepted:** requires a recorded exact revision, procedure, environment, fixture, expected/actual result and artifact. No edge is promoted to this status in this round.

### 27.1 SYS-CORE-PERS — Core admission to durable Persistence commit

**Existing approved / documented target**

- Document Core alone admits or rejects the exact canonical candidate; Persistence owns durable commit, revision and recovery.
- The owner-approved DAC-DC-001 v0.1 baseline records canonical candidate fingerprinting with versioned `exam-document-c14n-v1`, RFC 8785 canonical JSON and SHA-256; Persistence-owned `DocumentRevision = (generationId, sequence)`; expected-revision comparison; and an opaque Core-issued receipt bound to the exact candidate/context with single-use policy.
- The accepted identity separation distinguishes Operation/Request ID, Candidate ID, content fingerprint and DocumentRevision. These identities are not interchangeable.

**Acceptance evidence status: SPECIFIED IN PART; TECHNICAL ENFORCEMENT / EXECUTION OPEN**

- PERS-PLAN-01 names exact candidate binding, rejection of raw/unadmitted writes, atomic commit, monotonic revision, stale/concurrent writer rejection, read-after-write/reopen equality and crash/interruption recovery.
- EDGE-T01 adds positive, negative and blocked candidate fixtures, immutable candidate/fingerprint and durable revision proof.
- The evidence envelope requires exact repository/branch/commit, contract/source version, command/procedure, platform/configuration, fixture identity, expected/actual and artifacts.
- **Still open:** enforceable receipt representation/verifier and commit-boundary consumption; exact API/payload; revision granularity/storage; CAS strategy; retry/idempotency details; authoritative proof of an indeterminate commit; and the complete Core/CH/Persistence production chain.
- **Evidence state:** source audit shows direct raw-document database writes, not the approved admission hand-off. No acceptance execution is recorded by this round.

**Owners:** Document Core (admission/receipt); Persistence (receipt enforcement, commit/revision/recovery); Command & History (operation context and outcome coordination).

**Later acceptance evidence:** jointly trace accepted and rejected candidates through the same governed path; prove unadmitted/raw/stale/replayed candidates cannot commit; verify exact fingerprint/receipt binding and atomic expected-revision behavior; reconcile an indeterminate commit without duplicate mutation; reopen and compare the exact accepted state. Evidence must be jointly attributable to Core and Persistence, with Command & History operation correlation.

**Disposition:** Acceptance categories are **defined**, but the enforceable contract and production evidence are **incomplete / unverified**. Not unassigned.

### 27.2 SYS-CH-PERS — durable outcome to Command & History publication/recovery

**Existing approved / documented target**

- Command & History owns logical operation coordination and History semantics; Persistence owns durable document outcome/revision.
- The owner-approved decisions in edge-ledger §§5.7–5.8 separate Operation ID, Candidate ID, content fingerprint and DocumentRevision; distinguish Request Result Delivery from History Publication; and require separate stable delivery identities, acknowledgements, deduplication and independent recovery.
- The Project Owner approved the durable-commit / pending-History policy: a committed document remains committed if History publication is pending; publication intent is to be durably recorded atomically with the revision; retry is idempotent; restart recovers pending publication without re-running the mutation; reads remain available while new mutations and Undo/Redo are suspended; user reporting distinguishes saved document from pending History completion.
- Command & History's own G5 is recorded as closed for Phase 2 audit reconciliation only. Its technical contracts and verification remain carry-forward obligations. That gate status does not close Persistence's G5 edge.

**Acceptance evidence status: SPECIFIED AT POLICY / SCENARIO LEVEL; TECHNICAL DETAILS AND EXECUTION OPEN**

- EDGE-T02 requires edit/undo/redo/save/reopen consistency, operation/result trace and executed round-trip evidence.
- EDGE-T01 and the G3 Round 36/37 decisions require durable outcome and independently acknowledged result/history delivery, no duplicate effects, and recovery without re-executing Commit.
- The edge ledger names commit-indeterminate reconciliation, post-commit publication failure, durable acknowledgement, idempotency and restart recovery as open technical obligations.
- **Still open:** concrete durable-intent/outbox representation and atomic transaction implementation; delivery identity storage/uniqueness; receiver acknowledgement persistence; exact reconciliation lookup and retry mechanics; observability/diagnostic proof. The owner-approved policy does not constitute implementation proof.
- **Evidence state:** no end-to-end source-observed operation/history/persistence chain or executed acceptance result is established in this round.

**Owners:** Command & History (operation/history lifecycle and receivers); Persistence (atomic durable outcome and delivery intents); Document Core (admitted candidate and revision identity).

**Later acceptance evidence:** record one Operation ID and its committed revision; prove atomic creation of the authoritative outcome and both delivery obligations; inject failure before/after dispatch and acknowledgement; prove duplicate delivery has one effect; restart with pending obligations and reconcile each independently; prove the original document mutation is never repeated; verify the approved user-visible pending-History barrier.

**Disposition:** Owner policy is **approved** and acceptance expectations are **specified**, but implementation/evidence is **not established**. Not unassigned.

### 27.3 PERS-E6 — document references and managed asset bytes/catalog

**Existing approved / documented target**

- E6 owns AssetId, asset metadata, managed bytes/variants, reference lifecycle and garbage collection; Persistence owns document/database commit and recovery; Core owns document-reference admission; Command & History owns the logical operation.
- The accepted direction requires stage/verify/promote and reference-aware compensation/recovery. Filesystem promotion and SQLite commit are explicitly not assumed to form one atomic transaction; the owners must establish a recoverable boundary.
- The edge ledger identifies PERS-E6 as CRITICAL / OPEN. The existing E6 source audit records that the production application remains path-based and that the approved ID-based registry/lifecycle is not implemented in the inspected baseline.

**Acceptance evidence status: SPECIFIED IN DETAIL; CONCRETE PROTOCOL AND EXECUTION OPEN**

- PERS-PLAN-03 names failure injection at read, decode, validation, staging, promotion, DB commit and finalization; rollback/compensation; missing/corrupt assets; collisions/duplicates; exact reference closure; restore idempotence; and preservation of pre-existing data.
- EDGE-T03 requires stable-ID fixtures, asset manifest/hash, reflow and output comparison.
- EDGE-T06 requires crash/fault injection at each stage, checksums, manifest, clean-destination restore and undo/redo.
- The E6 policy direction requires retaining staged/promoted bytes while a commit is indeterminate and forbids orphan cleanup until operation/document outcome and all references are reconciled.
- **Still open:** concrete stage/finalize/compensation mechanism; exact DB/catalog transaction boundary; manifest/reference schema; staging location; deduplication/collision policy; restore identity conflict; in-flight and History reference accounting; retry and cleanup mechanics.
- **Evidence state:** production source routes use file paths and sequential file/database writes. The acceptance matrix is specified, but no cross-store fault-injection or clean-restore acceptance is recorded here.

**Owners:** E6 (AssetId, bytes, catalog and asset lifecycle); Persistence (database commit/recovery); Document Core (reference admission); Command & History (operation and undo/redo lifecycle).

**Later acceptance evidence:** verify AssetId and byte/reference closure through create/edit/copy/restore/delete/undo; exercise every staged cross-store failure point; verify checksum and manifest integrity; prove active/in-flight/History references prevent premature cleanup; prove recovery after indeterminate commit and idempotent restore without damaging prior valid documents.

**Disposition:** Acceptance coverage is **specified**, while mechanism decisions and production evidence are **incomplete / unverified**. Not unassigned.

### 27.4 SYS-PERS-PF — durable page inputs and revision-bound derived layout

**Existing approved / documented target**

- Document Core owns Document/Page identity and canonical page structure/order.
- Page Flow owns pagination, placement, fragmentation and derived layout; Persistence owns durable accepted document state. Page Flow must not become a second canonical writer.
- The edge ledger explicitly leaves durable-versus-derived page/layout classification and revision-bound layout snapshot association open.

**Acceptance evidence status: PARTIALLY SPECIFIED; IDENTITY / REVISION POLICY OPEN**

- PF-PLAN-01 requires canonical page geometry, stable identity/order, units and coordinate-frame agreement, with acceptance across non-A4, portrait/landscape and mixed page sizes where supported.
- PF-PLAN-02 requires deterministic owner-supplied measurement projections, source revision/version binding, mixed-content fixtures, font/scale changes and stale-measurement rejection.
- PF-PLAN-03 requires legal/illegal breakpoints, oversized content, continuation, no lost/duplicated content, stable identity and deterministic page assignment.
- PF-PLAN-04 requires preview/cancel isolation, one logical accepted mutation on commit, failed reflow preserving the prior accepted state and stale async result rejection.
- EDGE-T04 and EDGE-T07 supply integrated mixed-content and stale-result evidence scenarios.
- **Still open:** exact canonical-versus-derived page/layout persistence classification; stable Page ID and identity migration policy in the current target chain; revision-bound layout snapshot/input-output association; cache invalidation and deterministic font/platform assumptions; unsupported-object and manual override persistence policy. The acceptance criteria cover outcomes but do not settle these choices.
- **Evidence state:** the inspected source has editor-local page/reflow state and direct save; no shared Page Flow service or revision-bound persisted layout is demonstrated.

**Owners:** Document Core (Page identity/order and canonical graph); Page Flow (derived layout and pagination); E1 (page-space geometry); E2–E6 (their measurement/asset projections); E7 (question/part semantics); Persistence (durable canonical inputs and revision); Command & History (logical mutation lifecycle).

**Later acceptance evidence:** stable Page identity through create/delete/reorder/reflow; explicit proof of what is canonical and what is derived; deterministic layout for the same accepted revision/configuration; revision-bound layout results; no stale result overwrite; preview/cancel and failed-reflow preservation; mixed content, overflow and continuation corpus.

**Disposition:** Outcome coverage is **partially specified**; the central canonical/derived and revision-binding decisions remain open. Not unassigned.

### 27.5 SYS-PERS-OUT — accepted snapshot selection for preview/export/print

**Existing approved / documented target**

- Persistence supplies a selected durable accepted state/revision; Document Core supplies accepted-state identity; Page Flow supplies the layout for that same revision; PDF & Print owns output composition/rendering and must not depend on the editor viewport.
- The edge ledger explicitly says the snapshot choice is unresolved and must not be inferred as current in-memory state or last-saved state.

**Acceptance evidence status: PARTIALLY SPECIFIED; SNAPSHOT POLICY OPEN**

- OUT-PLAN-01 requires preview/export/print to consume a stable accepted document revision and deterministic layout/output projections, independent of widget tree, zoom, selection UI or device resolution.
- OUT-PLAN-04 requires preview/export/print parity from the same accepted revision and layout, reproducibility, diagnostics and output failure isolation.
- EDGE-T05 requires a revision-bound snapshot record, PDF structural inspection, semantic extraction and visual golden tests.
- EDGE-T09 requires output failure to leave accepted document/assets unchanged and explicitly separates PDF success from physical print success.
- OUT-PLAN-05 separates editable project portability from the visible PDF artifact and their respective validation/retention.
- **Still open:** whether preview/export/print use last durable accepted state or an accepted-but-not-yet-durable state; exact snapshot acquisition/selection boundary; layout revision association; hybrid semantic/vector/raster policy; PDF conformance, page boxes, fonts and physical printer thresholds.
- **Evidence state:** current source captures editor widget pages and passes in-memory document data to export; no Persistence-selected accepted revision is evidenced. Existing authored PDF integration test coverage (signature, page count, attachment round-trip) is not equivalent to semantic renderer, revision binding, page-box, font or physical-print acceptance; execution is not established by the inspected audit.

**Owners:** PDF & Print (artifact/output fidelity); Persistence (durable snapshot/revision); Document Core (accepted-state identity); Page Flow (layout projection); E1–E7 (semantic/render projections); Command & History (operation-state coordination).

**Later acceptance evidence:** prove the selected revision and matching layout revision are recorded in the output operation; render the same revision independently of viewport/device; compare preview, PDF structure/text/visual output and print hand-off against approved fixtures; inject output failure and verify source document/assets unchanged; keep physical printer evidence separate from PDF-generation evidence.

**Disposition:** Acceptance outcomes are **partially specified**, but snapshot selection and several output criteria remain unresolved. Not unassigned.

### 27.6 Consolidated evidence status

| Edge | Acceptance criteria already recorded? | Owner assignment | Material unresolved item | Current evidence state |
|---|---|---|---|---|
| SYS-CORE-PERS | **YES — partial technical details open** | Core + Persistence + Command & History | Enforceable receipt, CAS/revision and indeterminate commit proof | Source-observed direct writes; no integrated acceptance execution |
| SYS-CH-PERS | **YES — policy and scenarios specified** | Command & History + Persistence + Core | Atomic durable delivery intents, acknowledgement/deduplication and recovery implementation | Owner policy approved; no integrated production/execution proof |
| PERS-E6 | **YES — detailed failure matrix** | E6 + Persistence + Core + Command & History | Cross-store protocol, transaction boundary, manifest and cleanup/recovery decisions | Path-based/sequential source route; no cross-store fault-injection proof |
| SYS-PERS-PF | **PARTIAL** | Core + Page Flow + E1–E7 + Persistence + Command & History | Canonical/derived classification and revision-bound layout identity | Editor-local reflow; no shared/revision-bound integration proof |
| SYS-PERS-OUT | **PARTIAL** | PDF & Print + Persistence + Core + Page Flow + E1–E7 + Command & History | Current accepted vs last durable snapshot and output/layout revision binding | Widget-capture export; no accepted-revision binding or output acceptance proof |

**Unassigned edge acceptance owner:** none identified among these five edges. Cross-owner coordination remains necessary; this is not a claim that every individual test/procedure operator or device has been named. In particular, physical printer models, test environments, representative legacy fixtures, quantitative thresholds and artifact custodians remain to be nominated where the relevant acceptance package requires them.

### 27.7 Round-3 conclusion

1. **No edge is unassigned at the accountable system-owner level.** All five edges have named accountable owners and at least a minimum later-evidence category.
2. **Three edges have substantial acceptance definitions already recorded:** SYS-CORE-PERS, SYS-CH-PERS and PERS-E6. Their open status is caused by unresolved technical enforcement/mechanisms and absent production proof, not by an absence of acceptance topics.
3. **Two edges remain only partially specified:** SYS-PERS-PF and SYS-PERS-OUT. Their key policy questions—canonical versus derived layout/revision association, and accepted snapshot selection—must remain open for their owners/project owner; this audit must not decide them.
4. **Specified evidence is not executed evidence.** Existing authored test references and scenario matrices do not prove a passing test, CI, device, PDF or print result. No tests or runtime procedures were executed in this round.
5. **No ownership contradiction was found.** The gaps are cross-owner technical and evidence gaps, not a reason to add another shared system or engine.
6. **G5 exit is not met.** The integrated chain remains unproven, and two critical edges still have unresolved policy/identity boundaries. This round does not close G5, G2, Persistence, Document Core or any other system.

**Round-3 disposition: COMPLETE — FIVE EDGE ACCEPTANCE MAPS RECONCILED; G5 REMAINS OPEN.**

### 27.8 Next bounded action

Before any further broad work, reconcile the open owner decisions that block an integrated feasibility conclusion:

- SYS-PERS-PF: record the controlling Core/Page Flow decision or explicit deferral for canonical Page identity, canonical-versus-derived layout state and revision association.
- SYS-PERS-OUT: record the controlling PDF & Print/Persistence decision or explicit deferral for accepted snapshot selection and layout/output revision binding.
- SYS-CORE-PERS / SYS-CH-PERS / PERS-E6: verify that the existing approved owner decisions are referenced consistently and isolate only the remaining technical feasibility questions; do not reopen approved policy.

Any unresolved project-owner decision must be presented for approval, not silently decided in Persistence's audit. Continue documentation-only; do not modify application code, schema, APIs, tests, CI, build, APK, device state or output artifacts.

**Change boundary:** Documentation-only. No application source, database, schema, asset, test, CI, build, APK, device, PDF or print artifact was changed or generated by this round.


## 28. G5 — Round 4: owner-decision status reconciliation for Page Flow and output edges (2026-12-02)

**Gate:** G5 — Cross-System Integration & Feasibility.  
**Round status:** **ROUND 4 COMPLETE — DECISION STATUS RECONCILED; OWNER-LEVEL OPEN ITEMS PRESERVED.**  
**Gate status:** **G5 IN PROGRESS — NOT READY TO CLOSE.**  
**Scope:** Reconcile the controlling records for SYS-PERS-PF and SYS-PERS-OUT, and consistency-check the previously reconciled SYS-CORE-PERS, SYS-CH-PERS and PERS-E6 decisions. This is a documentation/status reconciliation only. It does not approve an unresolved policy, select a technical mechanism, freeze a contract, or repeat source-route tracing.

### 28.1 Controlling sources inspected

- `PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md` — §§3.4–3.5 (Page Flow and PDF & Print edges), §4 (shared-system spine), §§5.1–5.8 (existing owner decisions), §6 (EDGE-T04/T05/T07/T09), and §7 (open decisions).
- `PHASE-2_FOUR_SHARED_SYSTEMS_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` — PF-PLAN-01…04 and OUT-PLAN-01…05.
- `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` — existing owner adjudication for Core/Page identity and order, E1 placement, Page Flow fragments/reflow, and E7 semantic identity/order.
- This Persistence execution plan — §§25–27, including the owner/dependency map, source-route trace and Round-3 evidence reconciliation.

### 28.2 SYS-PERS-PF — Page identity, canonical/derived state and revision association

**Decision status: PARTIALLY APPROVED / PARTIALLY SPECIFIED / UNRESOLVED.**

**Approved owner boundary (existing decision; not newly approved in this round):**
- Document Core owns Document/Page identity and explicit Page order. The existing owner adjudication distinguishes Page identity/order from Question/Part semantic identity.
- E1 owns page-space geometry and placement/interaction semantics.
- Page Flow owns pagination, reflow, fragmentation and derived layout orchestration; a visual fragment is not a replacement for a semantic Question/Part identity.
- Persistence owns durability of the accepted document state and its durable revision. Page Flow is not a second canonical document writer.

**What the controlling records specify:**
- PF-PLAN-01 requires stable Core-owned Page identity/order and page geometry independent of viewport pixels.
- PF-PLAN-02 requires measurement projections to identify their source revision/version.
- PF-PLAN-03 requires fragments to refer back to semantic owner IDs and forbids fragment identity from replacing semantic identity.
- PF-PLAN-04 requires deterministic reflow for a given accepted source revision/configuration, preview isolation, preservation of the prior accepted state on failure and stale-result rejection.
- EDGE-T04 and EDGE-T07 define mixed-content continuity and stale asynchronous-result acceptance evidence.

**Still unresolved — not approved or inferred:**
- Whether page placement/fragment records are canonical persisted candidate data, derived recomputable state, or a deliberately split representation by field/category.
- Whether generated layout is persisted, cached, recomputed, or some combination, and the exact association between a layout result and its source DocumentRevision.
- Whether stable Page IDs are introduced through a versioned migration and the precise treatment of legacy page-array positions/records. The target owner is clear, but production Page IDs are absent from the inspected baseline.
- Cache invalidation and determinism assumptions across font, platform, measurement configuration and owner-payload versions.
- Persistence rules for manual page overrides, unsupported objects and user-directed placement changes.

**Accountable owners:** Document Core (Page identity/order and canonical graph); Page Flow (layout/reflow/fragments); E1 (geometry/placement); E2–E6 (measurement/resource projections); E7 (question/part semantics); Persistence (accepted-state durability/revision); Command & History (logical mutation lifecycle).

**Persistence impact:** Persistence can be assigned responsibility for durably storing the accepted canonical inputs and revision, but it cannot yet classify all page/layout fields or claim that a persisted layout belongs to a particular accepted revision. The canonical/derived boundary and revision association are upstream owner decisions required before a complete Persistence integration contract can be assessed.

**Later acceptance evidence still required:** stable Page identity across create/delete/reorder/reflow; field-by-field canonical-versus-derived classification; deterministic layout for identical accepted revision and configuration; explicit source-revision binding on layout results; stale-result rejection; preview/cancel isolation; failed-reflow preservation; mixed-content, overflow and continuation fixtures; legacy migration/round-trip evidence.

**Disposition:** The top-level ownership boundary is approved in existing records. Canonical-versus-derived classification and exact revision association remain **UNRESOLVED**. No policy decision is made by this audit round.

### 28.3 SYS-PERS-OUT — accepted snapshot selection and layout/output revision binding

**Decision status: TARGET PRINCIPLE APPROVED / SELECTION POLICY UNRESOLVED / REVISION BINDING PARTIALLY SPECIFIED.**

**Approved/documented target (not a newly approved selection policy):**
- Preview/export/print must consume a stable accepted document state/revision and the corresponding deterministic Page Flow layout/output projections.
- PDF & Print owns output composition/rendering; Persistence owns durable accepted-state/revision; Core supplies accepted-state identity; Page Flow supplies layout; E1–E7 supply their owner-defined semantic/render projections.
- Output must not depend on the active editor widget tree, viewport zoom, selection chrome or device screen resolution.

**What the controlling records specify:**
- OUT-PLAN-01 requires a stable accepted revision and deterministic layout/output projections.
- OUT-PLAN-04 requires preview, exported PDF and print hand-off to derive from the same accepted revision and layout.
- EDGE-T05 requires an explicit revision-bound snapshot record and PDF structural, semantic-extraction and visual-golden evidence.
- EDGE-T09 requires output failure to leave accepted document/assets unchanged and separates PDF generation success from physical-print success.
- OUT-PLAN-05 keeps editable project portability distinct from the visible PDF artifact and their retention/validation.

**Still unresolved — not approved or inferred:**
- Which state is eligible for preview/export/print when the editor has an in-memory candidate that has not yet become a durable Persistence revision: the last durable accepted revision, or another explicitly admitted/selected state. Existing records explicitly prohibit silently assuming either.
- The authoritative snapshot-selection point and its coordination with Core admission, Command & History operation status and Persistence durability.
- The exact binding/record proving that the Page Flow layout and all output projections correspond to the selected document revision and configuration.
- Whether preview, PDF export and print share one immutable snapshot acquisition or have separately defined selection points while still preserving the required same-revision parity.

**Accountable owners:** PDF & Print (output artifact/fidelity); Persistence (durable snapshot/revision); Document Core (accepted-state identity); Page Flow (layout projection); E1–E7 (semantic/render projections); Command & History (operation-state coordination).

**Persistence impact:** Persistence is accountable for providing a durable revision when that is the selected source, but the audit cannot declare that Persistence always selects “last saved” or that an in-memory state is exportable before durable commit. Nor can it claim layout/output revision consistency until the selection policy and binding evidence are specified by the responsible owners.

**Later acceptance evidence still required:** record the selected state/revision for each output operation; prove layout and semantic projections bind to that same revision/configuration; repeat rendering independent of viewport/device; compare preview/PDF structure/text/visual output and print hand-off; inject output failure and verify accepted document/assets remain unchanged; preserve separate PDF-generation and physical-print evidence.

**Disposition:** Same-accepted-revision parity is a documented target. The snapshot-selection policy remains **UNRESOLVED**; layout/output revision binding is **PARTIALLY SPECIFIED**. No policy decision is made by this audit round.

### 28.4 Consistency check of previously reconciled edges — no reopening

| Edge | Existing decision status | Remaining gap carried forward | Round-4 treatment |
|---|---|---|---|
| SYS-CORE-PERS | Core admission authority, exact-candidate binding direction, canonical fingerprint baseline and Persistence-owned DocumentRevision are already recorded. | Enforceable receipt verification, atomic CAS/commit, indeterminate-outcome reconciliation and production evidence. | References checked; no policy reopened. |
| SYS-CH-PERS | Project Owner-approved separate Request Result Delivery and History Publication obligations, durable atomic origin, independent acknowledgement/retry/recovery and History-pending barrier are recorded. | Durable representation, receiver deduplication, acknowledgement storage, ordered recovery and executable proof. | References checked; no policy reopened. |
| PERS-E6 | Project Owner-approved stage/verify/promote direction, AssetId/reference ownership and post-commit finalization/definitive-noncommit compensation boundary are recorded. | Concrete cross-store protocol, manifest/reference persistence, crash recovery, cleanup safety and fault-injection proof. | References checked; no policy reopened. |

These decisions remain design/policy evidence, not proof of production conformance. No technical mechanism is selected by this round.

### 28.5 Round-4 findings and G5 impact

1. **The Page identity owner is not ambiguous:** Core owns stable Page identity and explicit order in the existing owner records. This does not establish that the current production model has stable Page IDs.
2. **The canonical/derived boundary is not fully decided:** the records distinguish canonical semantic identity from visual fragments and assign Page Flow derived-layout responsibility, but do not fully classify every persisted page-placement/fragment field or settle whether/how layout is durably associated with a DocumentRevision.
3. **The output target is clearer than its selection policy:** same accepted revision/layout parity is required by the existing target records, but the choice of eligible snapshot and the exact revision-binding record remain unresolved/partial.
4. **No ownerless edge was discovered:** all relevant system owners remain named. This does not mean every test operator, fixture, platform, font environment, printer or quantitative threshold has been assigned.
5. **Previously approved Core/Command & History/E6 policies were not reopened.** Their technical feasibility and implementation evidence remain outstanding.
6. **No runtime or execution claim is made.** No tests, CI, build, APK, device, PDF or print procedure was run. Specified acceptance evidence remains distinct from executed evidence.
7. **G5 exit criteria remain unmet:** two critical integration edges still have unresolved selection/classification/binding decisions, and the integrated source-to-accepted-commit-to-layout/output chain is not proven.

**Round-4 disposition: COMPLETE — OWNER-DECISION STATUS RECONCILED; OPEN POLICY ITEMS EXPLICITLY PRESERVED; G5 REMAINS OPEN.**

### 28.6 Next bounded action

Present the unresolved Project Owner decisions for explicit disposition before treating the relevant integration boundaries as settled:

- **SYS-PERS-PF:** decide or explicitly defer the canonical-versus-derived classification of persisted page placement/fragment/layout data, and the required association of derived layout with a source DocumentRevision.
- **SYS-PERS-OUT:** decide or explicitly defer which accepted state may be selected for preview/export/print when the current in-memory candidate is not yet durably committed, and how output/layout revision consistency must be evidenced.

Do not ask Persistence to choose these policies on behalf of Core, Page Flow or PDF & Print. Once the Project Owner records the decisions, a later bounded reconciliation can update the edge statuses. Do not repeat the completed source-route or G3/G4 work.

**Change boundary:** Documentation-only. No application source, database, schema, API, asset, test, CI, build, APK, device state, PDF or print artifact was changed or generated by this round.


## 29. G5 — Round 5 (part 1): project-owner approval of Page Flow persistence classification (2026-12-02)

**Gate:** G5 — Cross-System Integration & Feasibility.  
**Round status:** **ROUND 5 PARTIALLY COMPLETE — SYS-PERS-PF CLASSIFICATION APPROVED; SYS-PERS-OUT DECISION PENDING.**  
**Gate status:** **G5 IN PROGRESS — NOT READY TO CLOSE.**  
**Scope:** Record the project owner's explicit approval of the proposed field-based distinction between canonical page state and derived Page Flow layout results. This approval settles the conceptual classification only; it does not define a schema, API, cache implementation, migration, or technical contract.

### 29.1 Approved classification — SYS-PERS-PF

The project owner approved the following classification:

| Data category | Approved treatment | Ownership / boundary |
|---|---|---|
| Page identity and explicit page order | Canonical accepted document data; persisted | Document Core owns identity/order; Persistence owns durability |
| Page geometry and placement that represent accepted user choices | Canonical accepted document data; persisted | E1 owns geometry/placement semantics; Core admits the candidate; Persistence commits it |
| Pagination, fragmentation and reflow results | Derived results; recomputable from the accepted source state and applicable configuration | Page Flow owns derivation/orchestration; derived fragments do not replace semantic identities |
| Temporary layout and preview results | Transient; do not mutate accepted canonical state | Page Flow preview/reflow boundary |
| Layout results retained for performance | Cache only, not canonical source data; must be associated with the source revision from which they were derived | Page Flow owns layout meaning; Persistence may provide durability only where an existing approved implementation decision later requires it |

**Revision safety condition:** Any retained layout result/cache must identify the exact source DocumentRevision and relevant layout/configuration version sufficiently to prevent a stale result from being treated as current after the accepted document state changes. This records the approved integrity condition; it does not prescribe its technical representation or invalidation mechanism.

### 29.2 Explicit limits and remaining open items

This approval does not settle:
- The field-by-field inventory of all legacy page/placement/fragment fields and their migration classification.
- The exact representation of layout/configuration version identity.
- Cache invalidation, retention, recomputation and cross-platform determinism mechanisms.
- Treatment of legacy page-array positions and migration to stable Core-owned Page IDs.
- Technical enforcement and acceptance evidence for stale-result rejection and deterministic recomputation.
- Whether any additional field discovered during implementation belongs to canonical state or derived output; such a field requires its actual semantic owner and project-owner decision rather than automatic classification.

**Owners:** Document Core (canonical Page identity/order and accepted graph); E1 (geometry/placement semantics); Page Flow (derived layout/reflow/fragments); Persistence (durability/revision); Command & History (logical mutation lifecycle); relevant engine owners for their semantic payloads.

**Disposition:** The high-level canonical-versus-derived classification is **PROJECT-OWNER APPROVED**. Detailed field inventory, migration and technical enforcement remain **OPEN / NOT SPECIFIED**. No API, schema, migration or implementation contract is approved by this entry.

### 29.3 Next bounded action — SYS-PERS-OUT

Continue Round 5 with the separate project-owner decision for output snapshot selection: determine how preview/export/print should treat an accepted but not-yet-durable candidate, and how the selected document revision must correspond to its Page Flow layout/output projections. Do not infer the policy from the approved Page Flow classification.

**Change boundary:** Documentation-only. No application source, database, schema, assets, tests, CI, build, APK, device, PDF or print activity was performed or authorized.


## 30. G5 — Round 5 (part 2): project-owner approval of accepted-state output snapshot policy (2026-12-02)

**Gate:** G5 — Cross-System Integration & Feasibility.  
**Round status:** **ROUND 5 COMPLETE — SYS-PERS-PF AND SYS-PERS-OUT OWNER POLICIES APPROVED; TECHNICAL BINDING REMAINS OPEN.**  
**Gate status:** **G5 IN PROGRESS — NOT READY TO CLOSE.**  
**Scope:** Record the project owner's explicit approval of option 3 for SYS-PERS-OUT. This settles the output-state selection policy at the product/architecture level only; it does not define or approve a technical snapshot API, schema, transaction protocol, or implementation mechanism.

### 30.1 Approved policy — current accepted state may be used before durable save

The project owner approved the third option:

- Preview, PDF export and print may use the current **Document Core-accepted candidate**, even when that accepted candidate has not yet been durably committed as a Persistence revision.
- The output operation must select and hold a specific, stable snapshot of that accepted candidate; it must not read a moving editor state while rendering.
- The selected snapshot must be identifiable and bound to the accepted candidate identity/version, and the Page Flow layout plus semantic/render projections used for output must correspond to that same selected snapshot and its applicable layout/configuration version.
- A successful preview/export/render/print hand-off does **not** establish that Persistence durably saved the candidate. Output completion and durable-save completion remain distinct outcomes.
- A failed output operation must not mutate or invalidate the accepted document state or its assets; this remains an existing output-edge obligation, not a new mechanism introduced here.

### 30.2 Meaning and boundaries

This policy means the output source is the latest state that has passed Document Core admission and is explicitly selected for the output operation—not necessarily the last durable Persistence revision.

It does **not** authorize output from:
- A producer-created candidate that Document Core has not accepted.
- A rejected, cancelled, stale or superseded candidate.
- An unstable editor/widget tree or a layout result that cannot be shown to correspond to the selected accepted snapshot.

It also does not collapse the following distinct outcomes:
1. Candidate accepted by Document Core.
2. Snapshot selected for preview/export/print.
3. Output artifact/render/print hand-off completed.
4. Candidate durably committed by Persistence.
5. Operation/history outcome published by Command & History.

The sequence and technical coordination among these outcomes remain subject to the existing system boundaries and later integration review.

### 30.3 Unresolved technical and evidence items

The owner-approved policy does not settle:
- The concrete identity/version representation for an accepted but not-yet-durable candidate.
- The exact snapshot capture/retention mechanism or its coordination with Command & History and Persistence.
- The concrete binding record proving that Page Flow layout, engine projections and output all derive from the same selected accepted snapshot and configuration.
- Stale-result rejection, cancellation, concurrency and supersession enforcement.
- Whether preview, PDF export and print share one snapshot-acquisition path or use separate paths that demonstrably preserve same-snapshot parity.
- Production implementation conformance and acceptance evidence for the above.

These remain assigned to the relevant owners: Document Core (acceptance and candidate identity); Command & History (operation lifecycle); Persistence (durable revision and commit outcome); Page Flow (matching layout); PDF & Print (output composition/rendering); E1–E7 (semantic/render projections). No ownerless policy boundary is introduced by this decision.

### 30.4 Round-5 disposition and next action

**SYS-PERS-OUT disposition:** **PROJECT-OWNER APPROVED — CURRENT ACCEPTED STATE MAY BE SELECTED FOR PREVIEW/EXPORT/PRINT BEFORE DURABLE SAVE, SUBJECT TO STABLE SNAPSHOT IDENTITY AND MATCHING LAYOUT/PROJECTION BINDING.** Output success is explicitly not durable-save proof.

**Round-5 disposition:** **COMPLETE — BOTH OWNER-DECISION ITEMS (SYS-PERS-PF AND SYS-PERS-OUT) HAVE PROJECT-OWNER DISPOSITIONS.** The approval resolves the policy choices, not their technical implementation or evidence.

**G5 remains open.** Continue with Round 6: reconcile the remaining E1–E5 and E7 integration edges against their existing authoritative engine/system decisions and source references. Do not re-audit engine specifications, define APIs/schemas/contracts, or modify application code. Rounds 7 and 8 remain required before G5 can be assessed for closure.

**Change boundary:** Documentation-only. No application source, database, schema, API, assets, tests, CI, build, APK, device, PDF or print activity was performed or authorized.


## 31. G5 — Round 6: remaining engine-to-Persistence integration edges (2026-12-02)

**Gate:** G5 — Cross-System Integration & Feasibility.  
**Round status:** **ROUND 6 COMPLETE — E1–E5 AND E7 PERSISTENCE EDGES RECONCILED TO EXISTING OWNER AND EVIDENCE RECORDS.**  
**Gate status:** **G5 IN PROGRESS — NOT READY TO CLOSE.**  
**Scope:** Reconcile the remaining engine-to-Persistence boundaries using the existing seven-engine audit register, shared-system integration edge ledger and Persistence requirement-to-source trace. This round does not repeat engine specifications, re-audit individual engine capabilities, or create new engine contracts.

### 31.1 Controlling records and evidence limits

Records reconciled:
- `PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md` — §3.3 (explicit no-direct-edge rule for E1/E2/E3/E4/E5/E7), §3.4 (PF-E1…PF-E7), §3.5 (OUT-E1…OUT-E7), §4 (shared-system spine), §§5–7 (cross-edge invariants, acceptance scenarios and open decisions).
- `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` — §§13.3–13.5 (current generic persistence/backup/restore and output boundaries), §14.7.3 (Persistence requirement-to-source trace), §§19–23 (four-axis E1–E5 evidence audits), §15.4 and §15.8 (E7 ownership and cross-system dependencies), and §13.3 (legacy question import).
- This Persistence plan — §§25–30, including owner map, source-route findings, edge acceptance map and the two approved Round-5 owner decisions.

**Evidence limitation:** The engine four-axis records cite their own inspected commits and scoped source files; this round reuses those recorded findings and does not claim that every engine source was re-opened and revalidated against the latest branch head. Authored tests, historical CI and PoC results remain separate from current production integration proof. No tests, CI, build or runtime activity was performed.

### 31.2 Reconciled engine-to-Persistence edge matrix

| Engine edge | Existing owner boundary / intended persistence route | Existing source evidence relevant to persistence | Gap / evidence status | Accountable resolution path |
|---|---|---|---|---|
| **E1 — Page & Canvas** | E1 owns page-space geometry, placement and interaction semantics. Document Core owns canonical Document/Page identity and accepted graph. Persistence stores the exact accepted canonical page state through Core; E1 has no direct Persistence/SQLite edge. Page Flow-derived pagination/fragments remain governed by the approved classification in §29. | The engine audit records `ExamPage` dimensions and generic `ExamElement` fields (ID, type, x/y, width/height, content/style), with current editor paths using local state and SQLite save. Persistence trace records generic document JSON CRUD. | **Partial source evidence; intended Core-mediated route not established in production.** Existing generic page/element serialization is not proof of Core admission, stable Page identity, accepted-candidate binding or exact durable revision. | E1 + Document Core define canonical page/placement payload meaning and identity; Page Flow classifies derived layout; Persistence proves exact accepted-state durability; Command & History coordinates the mutation. Reconcile legacy page-array and element-field migration without assuming array index is Page identity. |
| **E2 — Text** | E2 owns text source, shaping, bidi, typography and measurement semantics. Canonical text payload is proposed/admitted by Core and persisted by Persistence; measurement/layout is derived and revision-bound through Page Flow. No direct E2-to-Persistence write. | The engine audit records current question text as a single `String` in `ExamElement.content`, with whole-element style fields serialized; RTL editing/rendering/measurement exists in the inspected paths. Persistence's generic JSON route can retain these current fields. | **Partial serialization evidence; typed text-payload/version contract and integrated accepted mutation route are not established.** Current generic string/style round-trip does not prove structured text runs, persisted direction metadata, or revision-bound measurements. | E2 owns text meaning and payload evolution; Core owns admission; Persistence owns durable revision/database serialization; Page Flow owns derived measurements/layout. Identify current legacy fields and payload-version/migration responsibility before implementation planning. |
| **E3 — Mathematics & Matrix** | E3 owns typed mathematical and matrix semantics and its versioned canonical payload. Core admits the candidate; Persistence stores that accepted payload without interpreting math meaning. Measurements/render projections are derived and associated with the selected accepted snapshot. No direct E3-to-Persistence write. | The engine audit records a standalone LaTeX authoring/preview path, a generic math renderer branch and standalone matrix-entry payload. The inspected source does not establish a connected authoring-to-document lifecycle. | **Payload/renderer presence only; persistence integration unproven.** No established production round-trip for typed math or matrix state, payload-version migration, or matching layout/output projection. | E3 defines semantic payload/version and compatibility requirements; Core validates/adopts the typed payload; Persistence preserves the exact accepted representation and schema/version metadata; Page Flow/PDF consume owner-defined projections. Do not treat TeX text alone as proof of a complete matrix/math domain model. |
| **E4 — Geometry** | E4 owns geometry objects, construction meaning, constraints and dependencies. Core admits the canonical typed geometry payload; Persistence stores it unchanged as part of the accepted candidate. Page Flow and PDF consume derived measurements/render projections. No direct E4-to-Persistence write. | The engine audit records a standalone basic-shape tool and a geometry rendering branch, plus a simple serialized shape/bounds payload. The inspected source does not establish a connected main-editor lifecycle or a semantic construction/constraint graph. | **Partial isolated payload evidence; accepted document round-trip and versioned semantic persistence are unproven.** Historical PoC tests are not production persistence/integration tests. | E4 owns typed geometry semantics and payload evolution; Core owns admission; Persistence owns durable exact snapshot; Page Flow/PDF consume owner-provided geometry projections. Keep production acceptance separate from isolated geometry PoC evidence. |
| **E5 — Chemistry** | E5 owns typed chemistry/reaction semantics and payload version. Core admits the canonical candidate; Persistence stores the accepted payload without parsing or rewriting chemistry. Page Flow and PDF consume versioned measurements/render projections. No direct E5-to-Persistence write. | The engine audit records standalone reaction authoring and a generic chemistry JSON/text rendering branch. An isolated renderer PoC exists but is not connected to the production authoring/document lifecycle. | **Partial payload/render source evidence; production semantic round-trip, migration and output consistency unproven.** PoC execution does not establish production chemistry persistence. | E5 owns semantic payload/version and compatibility; Core owns admission; Persistence owns exact accepted durability; Page Flow/PDF consume the matching revision-bound projections. Keep renderer PoC evidence distinct from product payload and save/reopen evidence. |
| **E7 — Questions & Exam Structure** | E7 owns exam/question identity, canonical question order, parts/relationships, ordered content blocks, marks and numbering policy. E6 owns asset identity/bytes/lifecycle. Core admits the semantic graph; Persistence stores the exact accepted graph and versioned E7 payload. E7 has no direct database write. | The register records the current generic `ExamElement(type: 'question')` and path-based image representation, legacy import into generic question elements, and absence of typed question IDs/parts/grade/numbering/image relations in current persistence. The E7 persistence dependency and identity/grade invariants are documented in §15.8 and §15.8.1 onward. | **Critical semantic persistence gap.** Generic question text and legacy fields do not establish stable question/part identity, canonical order independent of page/index, grade ownership, interleaved content-block identity, AssetId relations, or versioned E7 save/restore. Existing `questionGrades` / `sideLabelLeft` concerns remain carry-forward items, not re-adjudicated here. | E7 owns semantic graph and payload evolution; E6 owns AssetId relations/bytes; Core owns admission and identity consistency; Persistence owns exact durable snapshot and compatibility envelope; Command & History coordinates compound question/asset/grade mutations. Reconcile legacy grade and question representations through the existing Document Core investigation before any implementation decision. |

### 31.3 Cross-engine persistence invariants reconciled

1. **No direct engine writer:** E1–E5 and E7 submit owner-defined typed candidate data through Document Core. Direct SQLite writes from an engine are a bypass, not the intended architecture.
2. **Meaning stays with the engine:** Persistence stores and restores engine-owned payloads; it does not parse, validate or reinterpret page, text, math, geometry, chemistry or question semantics.
3. **Version responsibilities remain split:** Persistence owns database/document storage versioning and durable DocumentRevision; each engine owns the meaning and evolution of its payload version; Core owns accepted document graph and admission consistency. Exact version envelopes/migration mechanisms remain unspecified.
4. **Derived projections are not canonical payloads:** E1/E2/E3/E4/E5 measurements and render inputs, and E7-to-Page-Flow fragments, must remain projections of the accepted source state. Their revision/configuration binding follows the approved SYS-PERS-PF and SYS-PERS-OUT owner policies in §§29–30.
5. **Question and asset identity remain distinct:** E7 owns question/content-block semantics and relation order; E6 owns AssetId and asset lifecycle. Persistence stores the accepted references and durable metadata but does not become the asset or question authority.
6. **Legacy compatibility is an evidence gap, not an implied migration contract:** current generic JSON, legacy page arrays, generic question elements and path-based images must not be silently treated as the approved future typed payload format.

### 31.4 Round-6 findings and G5 impact

- All six in-scope engine edges have a named semantic owner, an intended Core-mediated Persistence route, existing source/decision references, a bounded gap statement and an accountable resolution path.
- E1 and E2 have limited evidence that current generic page/element/text fields can be serialized; that evidence does not prove the intended Core-admitted revision path.
- E3, E4 and E5 have standalone authoring/payload or renderer source evidence, but their connected production document persistence lifecycle is not established by the inspected engine records.
- E7 has the largest semantic persistence gap: current generic question/legacy representations do not establish the approved stable identity, parts, grading, numbering and ordered asset-relation model.
- The E6 cross-store edge remains governed by §§25–28 and is not reopened here.
- No ownerless E1–E5/E7 Persistence edge was identified. This does not mean payload schemas, migration plans, APIs, test fixtures or technical mechanisms have been approved.
- Round 6 is a documentation reconciliation, not current-head revalidation or production conformance proof. No tests, CI, build, APK, device, PDF or print work was run.

**Round-6 disposition: COMPLETE — ENGINE-EDGE OWNERSHIP AND RESOLUTION PATHS RECONCILED; PRODUCTION INTEGRATION REMAINS UNPROVEN.**

### 31.5 Next bounded action — Round 7

Build one integrated cross-system matrix from the completed G5 rounds:
- producer/engine mutation → Command & History → Document Core admission → Persistence commit/revision → Page Flow layout → PDF & Print output;
- include E6 asset staging/reference/recovery as the conditional cross-store branch;
- classify each dependency as evidenced, decision-specified, unproven, or deferred with named owner and resolution path;
- check for critical dependencies without an owner or resolution path.

Do not repeat G3/G4, re-audit engine specifications, select technical mechanisms, define APIs/schemas, or modify application code. Round 8 remains the separate G5 exit assessment.

**Change boundary:** Documentation-only. No application source, database, schema, API, assets, tests, CI, build, APK, device, PDF or print activity was performed or authorized.


## 32. G5 — Round 7: integrated cross-system dependency and evidence matrix (2026-12-02)

**Gate:** G5 — Cross-System Integration & Feasibility.  
**Round status:** **ROUND 7 COMPLETE — INTEGRATED SYSTEM SPINE AND CRITICAL DEPENDENCIES RECONCILED.**  
**Gate status:** **G5 IN PROGRESS — ROUND 8 EXIT ASSESSMENT PENDING.**  
**Scope:** Consolidate the completed G5 rounds and the authoritative shared-system/engine edge records into one lifecycle matrix. This is a traceability and ownership check, not a new design round, implementation audit or approval of unresolved contracts.

### 32.1 Controlling basis and status vocabulary

This matrix reconciles:
- Persistence plan §§25–31, including owner map, five source-route reviews, five critical integration edges, approved SYS-PERS-PF and SYS-PERS-OUT owner policies, and E1–E5/E7 Persistence edge reconciliation.
- `PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md` §§3–7: CORE-E1…E7, CH-E1…E7, PERS-E6, PF-E1…E7, OUT-E1…E7, system spine, cross-edge invariants, EDGE-T01…T09 and open-decision owners.
- `PHASE-2_FOUR_SHARED_SYSTEMS_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` §§7–10: dependency order, current evidence/acceptance gaps, mandatory evidence envelope and shared-system L1/L2/L3 dispositions.
- `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` §§13–15 and §§19–23 for bounded production observations, legacy persistence/output limitations and engine evidence boundaries.

Classification:
- **EVIDENCED (bounded):** source or recorded decision evidence establishes only the stated limited fact; it is not automatically end-to-end acceptance.
- **DECISION-SPECIFIED:** project-owner/owner principle is approved, but implementation and execution proof may remain absent.
- **UNPROVEN:** source or admissible execution evidence does not establish the intended integrated behavior.
- **DEFERRED WITH OWNER/PATH:** a material decision or technical mechanism remains open but has a named accountable owner and a resolution route.
- A row may carry more than one status where policy is decided but implementation is unproven.

### 32.2 Integrated lifecycle matrix

| Lifecycle stage / dependency | Authority and responsibility | Evidence/status | Critical gap or failure boundary | Accountable owner and resolution path |
|---|---|---|---|---|
| **1. Engine/producer mutation intent (E1–E7)** | Each engine owns its typed domain meaning, payload version, validation declaration and inverse/replay semantics. E6 separately owns AssetId, bytes, metadata and asset lifecycle. Engines propose; they do not commit canonical document state or write Persistence directly. | **DECISION-SPECIFIED** for ownership/no-direct-write principles. **UNPROVEN** for complete production integration. Existing audits show generic page/text serialization and standalone E3/E4/E5 tools; typed end-to-end lifecycles are not established. | Stale or malformed payload, unsupported version, missing owner declaration, engine bypass, incomplete compound operation, or a producer mutating canonical state before admission. | E1–E7 owners for semantic payload/validator/inverse declarations; E6 for assets; Document Core for admission boundary; Command & History for operation coordination. Resolve through owner declarations and integrated mutation fixtures, not engine-to-database shortcuts. |
| **2. Logical operation coordination** | Command & History owns Operation lifecycle, sequencing, grouping, request/result delivery and in-session history. Engines own domain inverse/replay. It does not own Core admission or Persistence commit. | **DECISION-SPECIFIED** for ownership and session-history policy. **UNPROVEN** for production command/history implementation and end-to-end publication. Existing source audit found direct UI/database paths and no production command/history module in the reviewed tree. | Duplicate/retried operation, partial participant failure, undo/redo divergence, failed publication after commit, or falsely reported success. | Command & History with each participating engine; Core and Persistence for admission/commit hand-off. Resolve via command lifecycle, inverse/replay and publication/recovery evidence under the existing CH gate. |
| **3. Document Core candidate admission** | Core owns canonical Document/Page identity, document-wide invariants, candidate admission/rejection and accepted-state identity. Each engine remains owner of domain validation/meaning; E6 supplies asset reference/integrity evidence. | **DECISION-SPECIFIED** at authority/identity principle level. **UNPROVEN** in production source: existing audit found no production Core admission boundary, immutable Candidate/receipt model or full graph/reference closure. | Candidate mutation after validation, stale receipt/candidate, broken Page/Question/Asset reference, validator applicability ambiguity, or a bypass path. | Document Core with E1–E7/E6 declarations; Persistence and Command & History for exact hand-off. Resolve through the existing Core admission and receipt-verification work; do not invent a new contract in this round. |
| **4. Persistence durable commit and revision** | Persistence alone owns database transaction, durable DocumentRevision, exact accepted-candidate commit, migration and recovery. It stores engine-owned payloads without interpreting their domain semantics. | **EVIDENCED (bounded):** SQLite CRUD and basic JSON persistence exist. **DECISION-SPECIFIED:** commit only exact Core-admitted candidate and revision ownership. **UNPROVEN:** Core receipt-gated commit, revision/CAS, indeterminate commit recovery and accepted-state durable revision path. | Direct database save bypass, wrong/stale candidate commit, commit-indeterminate ambiguity, schema/domain migration incompatibility, or false durable-success claim. | Persistence + Core + Command & History. Resolve with exact admission/commit verification, revision and retry/reconciliation evidence, versioned migration corpus and failure/restart evidence. |
| **5. E6 asset staging, reference commit and recovery (conditional cross-store branch)** | E6 owns AssetId issuance, bytes, metadata, variants, staging/promotion and reference lifecycle. Core validates candidate reference closure. Persistence owns database revision/transaction. Command & History coordinates operation/replay and compensation. | **DECISION-SPECIFIED:** split ownership and stage/verify/promote plus reference-aware recovery direction. **EVIDENCED (bounded):** current backup/restore copies path-based files and saves document sequentially. **UNPROVEN:** stable catalog, atomic cross-store recovery and production reference accounting. | Crash between file and DB steps, missing/corrupt bytes, stale/orphan reference, premature cleanup while History can reach an asset, restore partial success, indeterminate commit. | E6 + Persistence + Core + Command & History. Resolve through PERS-E6 / CORE-E6 / CH-E6 and EDGE-T06 fault-injection, hash/manifest, reference-reachability and clean-restore evidence. |
| **6. Page Flow layout and reflow** | Page Flow owns measurement aggregation, pagination, fragmentation, continuation and derived layout. E1 owns canonical page geometry/placement; E2–E5 own semantic measurements; E6 may supply conditional asset dimensions/state; E7 owns logical question/part/content order and fragment-to-source mapping. | **DECISION-SPECIFIED:** §29 approved canonical/derived classification — Page identity/order and accepted user page geometry/placement are canonical; reflow/fragments are derived; previews transient; cache not authoritative and must be revision-bound. **UNPROVEN:** integrated deterministic layout and stale-result enforcement. | Coordinate units/precision, measurement/break adapters, legal split/continuation rules, asset intrinsic-dimension hand-off, stale cache/result, layout not tied to accepted candidate/configuration, or lost/duplicated content. | Page Flow + E1–E7 + E6 as applicable + Core. Resolve via PF-E1…PF-E7 owner decisions and EDGE-T04/T07 deterministic mixed-content, overflow, stale-response and identity-preservation evidence. |
| **7. PDF & Print output projection** | PDF & Print owns composition, page boxes, fonts/resources, PDF generation and print hand-off. It consumes selected accepted snapshot, matching Page Flow layout and owner-defined semantic/render projections. Output failure cannot mutate source state. | **DECISION-SPECIFIED:** §30 owner-approved policy allows the current Core-accepted candidate before durable save, provided a stable snapshot is selected and matching layout/projections are bound; output success is not durable-save proof. **EVIDENCED (bounded):** current raster capture/A4 PDF path. **UNPROVEN:** semantic independent output, exact binding and output/print fidelity. | Candidate/snapshot identity, matching layout/configuration, stale output, viewport dependence, page box/font/render fidelity, and confusion between PDF success and physical print completion. | PDF & Print + Core + Persistence + Page Flow + Command & History + E1–E7. Resolve via OUT-E1…OUT-E7, SYS-PERS-OUT and EDGE-T05/T09 structural/visual PDF, viewport-independence, failure-isolation and named printer evidence. |
| **8. Restore/reopen and lifecycle reconciliation** | Persistence restores durable document state; E6 restores/resolves assets; Core validates graph/identity; engine owners preserve typed payload meaning; Command & History starts a new document session under the approved session-history policy. | **EVIDENCED (bounded):** basic generic document save/reopen and path-based backup/restore code/tests are recorded. **UNPROVEN:** typed E1–E7 graph restoration, stable IDs, asset catalog/reference recovery, migration across supported versions and full integrated acceptance. | Partial restore, silently guessed legacy conversion, duplicate/reused identity, broken asset references, or treating a basic JSON round-trip as proof of future semantic model compatibility. | Persistence + Core + E6 + E7 + all payload-owning engines + Command & History. Resolve through EDGE-T06/T08, authentic versioned legacy fixtures, repeatable migration/restore and identity/reference verification. |

### 32.3 Consolidated dependency status

| Dependency | Round-7 classification | Owner/path status |
|---|---|---|
| Engine typed payload and domain validation → Core | **DECISION-SPECIFIED / UNPROVEN** | Engine-specific owners named; resolve through CORE-E1…E7 declarations and admission evidence. |
| Operation lifecycle → Core admission → Persistence commit → History publication | **DECISION-SPECIFIED / UNPROVEN** | Command & History, Core and Persistence named; resolve through existing CH/Core/Persistence gates and commit/publication recovery evidence. |
| Exact Core-admitted candidate ↔ durable revision | **DECISION-SPECIFIED / UNPROVEN** | Core + Persistence + Command & History; receipt, verifier and commit reconciliation remain open. |
| E6 bytes/catalog ↔ canonical document references ↔ durable commit | **DECISION-SPECIFIED / UNPROVEN** | E6 + Core + Persistence + Command & History; cross-store recovery remains a critical unresolved technical proof. |
| Canonical page state ↔ derived Page Flow layout | **DECISION-SPECIFIED / UNPROVEN** | §29 owner classification approved; Page Flow + E1 + Core + Persistence own technical binding and deterministic proof. |
| E2–E7 semantic measurements/fragment constraints → Page Flow | **DECISION-SPECIFIED / UNPROVEN** | Each semantic owner + Page Flow; measurement/break adapters and fragmentation policies remain open. |
| Accepted candidate snapshot ↔ Page Flow/engine projections ↔ PDF/Print | **DECISION-SPECIFIED / UNPROVEN** | §30 output-state policy approved; Core + Page Flow + Persistence + PDF & Print + engine owners own stable identity/binding and fidelity proof. |
| Legacy generic document/question/image data → typed future graph and assets | **DEFERRED WITH OWNER/PATH / UNPROVEN** | Persistence + Core + E6 + E7 + relevant engines; requires supported-version decision and authentic legacy corpus. |
| Undo/redo reachability ↔ asset retention/cleanup | **DECISION-SPECIFIED / UNPROVEN** | Command & History + E6 + Persistence; resolve through engine inverse/replay and resource reachability/fault evidence. |

### 32.4 Critical-path and ownerless-dependency check

**Critical path checked:** engine intent → Command & History operation → Document Core admission → Persistence exact commit/revision → Page Flow matching layout → PDF & Print output.

**Conditional resource path checked:** E6 asset staging/verification → candidate reference validation → Persistence commit → E6 promotion/finalization → History reachability and eventual cleanup; restore/recovery must preserve the same identity/byte/reference invariants.

**Result:** No critical dependency in the reconciled matrix is ownerless or lacks a documented resolution route. This is an ownership/traceability result only. It does not mean that:
- the route exists in production;
- the owner has completed the work;
- the technical contract or API/schema is frozen;
- the relevant tests have been executed;
- any runtime, CI, device, PDF or physical-print acceptance criterion has passed.

Several critical dependencies remain **UNPROVEN**, particularly Core receipt/commit binding, Command & History publication/recovery, E6 cross-store atomicity, typed E7 persistence/identity, Page Flow measurement/revision binding and output snapshot/layout binding. Their named owners and resolution paths prevent an ownerless planning gap; they do not remove the technical blockers.

**Older ledger item reconciliation:** the earlier open decision “accepted snapshot selection for export/print” is now resolved at the owner-policy level by §30. It must be read as **policy decided; technical candidate/snapshot/layout binding still open**, not as an unresolved product choice. Other open items in ledger §7 remain open unless explicitly settled in §§29–30.

### 32.5 Round-7 disposition and next action

**ROUND 7: COMPLETE.** The integrated lifecycle and conditional E6 branch have been traced; every critical dependency has a named owner and resolution route; evidence status is separated from approved policy; no new technical mechanism or owner decision was invented.

**G5 remains OPEN.** Round 8 is the final exit assessment against the original G5 criterion:

> Every critical dependency is supported by a document or source evidence, or recorded as unresolved with an owner and resolution path.

Round 8 must verify the criterion against the integrated matrix, distinguish policy approval from production proof, and decide whether G5 can close for audit purposes or must remain open due to any critical dependency that still lacks sufficient documentary/source support or a credible owner/path. G5 closure, if achieved, will not mean implementation or runtime acceptance is complete.

**Change boundary:** Documentation-only. No application source, database, schema, API, assets, tests, CI, build, APK, device, PDF or print activity was performed or authorized.



## 33. G5 — Round 8: formal exit assessment against the original criterion (2026-12-02)

**Gate:** G5 — Cross-System Integration & Feasibility.  
**Round status:** **ROUND 8 COMPLETE — ORIGINAL G5 EXIT CRITERION SATISFIED.**  
**Gate status:** **G5 CLOSED FOR AUDIT PURPOSES.**  
**Scope:** Apply the exact exit criterion defined in §3 / the original G5 gate statement to the integrated dependency matrix in §32. This is a documentation and traceability closure assessment. It is not an implementation-conformance review, technical contract approval, or executed acceptance review.

### 33.1 Controlling criterion and interpretation

The original G5 exit criterion is:

> Every critical dependency is supported by a document or source evidence, or recorded as unresolved with an owner and resolution path.

The assessment therefore asks, for each critical dependency:
1. Is the dependency represented in the integrated matrix and tied to an authoritative requirement, decision, source-audit record or integration-edge record?
2. If its intended behavior is not established, is the gap explicitly marked unresolved/unproven?
3. Are the accountable owner(s) and a concrete documentary resolution route identified?

The criterion does **not** require every dependency to be implemented or runtime-proven. Conversely, a bare owner name without a recorded obligation, evidence reference and resolution route would not pass. The G5 assessment must not be confused with the stricter, separate G6 formal closure rules in §5.

### 33.2 Critical dependency-by-dependency exit matrix

| Critical dependency | Supporting documentary/source basis | Current disposition | Owner and resolution route | G5 criterion |
|---|---|---|---|---|
| **Engine-owned typed payloads and validation → Document Core** | Integration Edge Ledger §3.3 (no-direct-write rule and Core-mediated payload path); CORE-E1…E7 in §§3.1–3.2; Seven Engine Register §§13–15 and engine evidence audits §§19–23; Persistence §31. | Ownership boundary is decision-specified; production typed payload/admission integration remains unproven. | E1–E7 own domain meaning and payload evolution; Core owns admission. Resolve through the existing CORE-E1…E7 owner declarations and candidate-admission evidence; Persistence stores the admitted representation without interpreting semantics. | **PASS — documented; open proof has owner/path.** |
| **Logical operation lifecycle → Core admission → Persistence commit → History publication** | Integration Edge Ledger §§3.1–3.2, §4 system spine, §§5–7 invariants/scenarios/open decisions; Command & History owner-approved policy addendum; Persistence §§25–28 and §32. | Ownership and selected policy boundaries are specified; production command lifecycle, publication, acknowledgement/deduplication and recovery remain unproven. | Command & History coordinates operation and history publication; Core owns admission; Persistence owns durable commit/revision. Resolve through the existing CH/Core/Persistence gates and their command lifecycle, commit-outcome and publication/recovery evidence. | **PASS — documented; open proof has owner/path.** |
| **Exact Core-accepted candidate ↔ durable Persistence revision** | Document Core final implementation-definition matrix and DAC-DC-001 baseline; Integration Edge Ledger SYS-CORE-PERS / §§3.1–3.2 and cross-edge invariants; Persistence §§25–28 and §32. | The authority principle is specified; production receipt/fingerprint verification, exact-candidate commit, revision/CAS and indeterminate-commit reconciliation remain unproven. | Document Core owns candidate acceptance/identity; Persistence owns exact durable commit and revision; Command & History coordinates operation outcome. Resolve through the existing Core admission/receipt work and Persistence commit/revision/recovery obligations. | **PASS — documented; open proof has owner/path.** |
| **E6 asset bytes/catalog/references ↔ document commit and recovery** | Integration Edge Ledger PERS-E6 in §3.3, CORE-E6 / CH-E6, EDGE-T06 and §§5–7; E6 audit records; Persistence §§25–28, §32. | Split ownership and stage/verify/promote plus reference-aware recovery direction are specified; production catalog, cross-store atomicity, compensation and restore proof remain unproven. | E6 owns AssetId/bytes/catalog/lifecycle; Core owns reference closure; Persistence owns database revision; Command & History coordinates compound operation/recovery. Resolve through PERS-E6/CORE-E6/CH-E6 and EDGE-T06 fault/recovery evidence. | **PASS — documented; open proof has owner/path.** |
| **Canonical page state ↔ derived Page Flow layout** | Integration Edge Ledger PF-E1…PF-E7 in §3.4, EDGE-T04/T07 and §§5–7; Persistence §29 and §32. | Owner-approved classification is specified: Page identity/order and accepted user geometry/placement are canonical; reflow/fragments are derived; previews transient; cache is non-authoritative and revision-bound. Deterministic production layout and stale-result enforcement remain unproven. | Core owns page identity/order; E1 owns page geometry/placement; Page Flow owns derived layout; Persistence owns accepted-state durability/revision. Resolve through PF-E1…PF-E7 and EDGE-T04/T07 layout, identity and stale-result acceptance evidence. | **PASS — documented; open proof has owner/path.** |
| **E2–E7 semantic measurements and fragmentation constraints → Page Flow** | Integration Edge Ledger PF-E2…PF-E7 in §3.4 and EDGE-T04/T07; Seven Engine Register §§13–15 and §§19–23; Persistence §31. | Engine ownership of semantic meaning/measurement is recorded; common adapters, legal break/fragment rules and deterministic integrated behavior remain open/unproven. | E2–E7 own domain semantics and measurement declarations; Page Flow owns aggregation, pagination and fragmentation; Core preserves logical identity. Resolve through the corresponding PF edge records and owner-specific mixed-content, overflow, continuation and reflow evidence. | **PASS — documented; open proof has owner/path.** |
| **Accepted candidate snapshot ↔ matching Page Flow/engine projections ↔ PDF/Print** | Integration Edge Ledger OUT-E1…OUT-E7 in §3.5, EDGE-T05/T09 and §§5–7; Persistence §30 and §32. | The project-owner policy is approved: output may use the current Core-accepted candidate before durable save, provided a stable snapshot and matching layout/projections are used. Technical snapshot identity/binding and output fidelity remain unproven. | Core owns accepted candidate identity; Page Flow owns matching layout; engine owners provide semantic/render projections; PDF & Print owns output; Persistence owns durable revision only. Resolve through OUT-E1…OUT-E7, SYS-PERS-OUT and EDGE-T05/T09 evidence. | **PASS — documented; open proof has owner/path.** |
| **Legacy generic document/question/image data → future typed graph/assets** | Persistence §§26 and 31; Seven Engine Register §§13.3–13.5 and §15.8; Integration Edge Ledger §§3.3–3.5 and §7; Four Shared Systems Matrix §§8–9. | Current generic/path-based representations and their limits are recorded; supported legacy versions, authentic corpus and migration policy remain deferred/unproven. | Persistence + Core + E6 + E7 + relevant domain engines. Resolve through an explicit supported-version/compatibility decision and provenance-backed legacy corpus, followed by owner-specific migration/round-trip evidence. | **PASS — explicitly deferred with owners and resolution route.** |
| **Undo/redo reachability ↔ E6 asset retention and cleanup** | Integration Edge Ledger CH-E6/PERS-E6, EDGE-T06 and cross-edge invariants in §§3–7; Command & History approved session-history policy; Persistence §§25–28 and §32. | Ownership and session-history boundary are specified; resource reachability, retention coordination and crash-safe cleanup remain unproven. | Command & History owns operation/history reachability; E6 owns asset lifecycle; Persistence owns durable references/revision. Resolve through CH-E6/PERS-E6, inverse/replay declarations and reference-reachability/fault-recovery evidence. | **PASS — documented; open proof has owner/path.** |

### 33.3 Separation of approval, evidence and proof

The following statuses are deliberately kept distinct:

- **Approved policy/owner decisions:** the ownership and authority boundaries; the Page Flow canonical-versus-derived classification in §29; and the pre-durable-save accepted-candidate output policy in §30. These establish intended responsibility and policy, not implementation.
- **Documentary/source evidence:** current SQLite/JSON/path-based persistence and restore observations; generic page/text/question representations; standalone E3/E4/E5 authoring or renderer paths; and the controlling edge/requirement records cited above. Each establishes only its stated bounded fact.
- **Implementation proof:** **NOT ESTABLISHED** for the critical integrated paths, including Core receipt-gated commit/revision, production Command & History publication/recovery, E6 cross-store consistency, typed E7 persistence, deterministic revision-bound Page Flow, and snapshot-bound PDF/Print projections.
- **Executed acceptance evidence:** no new tests, CI, build, APK, device, PDF, printer or fault-injection activity was performed in this round. Authored tests and historical runs are not upgraded to passing evidence by this assessment.

### 33.4 Exit decision

**Result: PASS — the original G5 exit criterion is satisfied.**

All critical dependencies in §32 are:
- represented in the integrated lifecycle/dependency matrix;
- supported by the controlling documents, recorded source audits or owner-approved decisions appropriate to the claim being made; and
- where intended production behavior remains unresolved or unproven, explicitly recorded with accountable owner(s) and a documentary resolution path.

No critical dependency was found to be ownerless, unsupported by the controlling audit record, or left without a resolution route. The earlier open technical items are not reclassified as implemented or accepted; they remain open implementation/verification obligations.

**G5 is therefore CLOSED FOR AUDIT PURPOSES ONLY.** This closure means the cross-system integration obligations, evidence limits, ownership boundaries and resolution routes are sufficiently accounted for under the original G5 criterion. It does **not** mean:
- Persistence or any other shared system is technically closed;
- L1/L2/L3 requirements are met;
- production integration or implementation conformance is proven;
- technical APIs, schemas, transaction protocols or migrations are approved;
- tests, CI, device, PDF, print or recovery acceptance has passed;
- G2 is closed, G6 is complete, Document Core is closed, or implementation is authorized.

### 33.5 Round-8 disposition and work boundary

**ROUND 8: COMPLETE. G5: CLOSED FOR AUDIT PURPOSES.**

**Next status:** G5 requires no further audit round under its original exit criterion. Its unresolved technical obligations remain in the dependency/owner registers and must be carried into the later consolidated implementation roadmap and their separately authorized design/verification gates. Do not reopen G5 merely because implementation proof is still pending; reopen only if new evidence reveals a critical dependency that was omitted, lacks authoritative support, or has no accountable resolution path.

**Change boundary:** Documentation-only. No application source, database, schema, API, assets, tests, CI, build, APK, device, PDF, print or fault-injection activity was performed or authorized.


## 34. G6 — Round 1: formal closure-criteria crosswalk and gate-state reconciliation (2026-12-02)

**Gate:** G6 — Formal Closure Review.  
**Round status:** **ROUND 1 COMPLETE — INITIAL CRITERION CROSSWALK RECORDED.**  
**Gate status:** **G6 IN PROGRESS — NO CLOSURE DECISION.**  
**Method:** Read-only reconciliation of the nine formal G6 criteria in §5 against the recorded G0–G5 gate dispositions, especially the G2 exit assessment (§19.7), G3 formal closure (§20), G4 closure (§24), and G5 exit assessment (§33). This round does not repeat the underlying audits or re-open closed gates.

### 34.1 Gate-state snapshot

| Gate | Recorded status | G6 treatment |
|---|---|---|
| G0 — Baseline & Audit Control | CLOSED | Accept recorded inventory closure and its explicit source-boundary limitations |
| G1 — Storage Route Discovery | CLOSED | Accept the twelve route-family coverage and bounded negative findings recorded in §18 |
| G2 — Ownership & Architecture | **CLOSED — ownership and architecture audit only** | Accept the authoritative user-approved closure in §19.14 and PHASE-2_OWNERSHIP_AND_ARCHITECTURE_AUDIT_CLOSURE_RECORD.md; implementation gaps remain deferred |
| G3 — Existing Obligations & Failure Semantics | CLOSED | Accept §20 formal audit closure; P-01–P-09 implementation gaps remain carry-forward obligations |
| G4 — Serialization, Schema & Lifecycle Coverage | CLOSED WITH EXPLICIT DEFERRALS | Accept §24; retain each owned deferral and its stated destination |
| G5 — Cross-System Integration & Feasibility | CLOSED FOR AUDIT PURPOSES | Accept §33 under its original criterion; no production-conformance inference |

### 34.2 Formal G6 criterion crosswalk

| # | Formal closure criterion (§5) | Round-1 assessment | Basis / limitation |
|---|---|---|---|
| 1 | Reference baseline and evidence sources completely identified | **PASS — bounded** | G0 records the fixed code/document baselines and explicit limits for platform, dependency internals and external runtime state |
| 2 | Storage, read, delete and restore routes covered | **PASS — bounded** | G1 covers the twelve route families; absent or unverified routes and search boundaries are recorded |
| 3 | Ownership and authority boundaries defined without overlap | **PASS — G2 CLOSED AT OWNERSHIP/ARCHITECTURE LEVEL** | The user-approved G2 closure record and §19.14 establish distinct owners for Core↔Persistence, Persistence↔E6, and Persistence↔Command & History; O05 and O08 were resolved at architecture level. Production-path conformance and operational coordination remain implementation/evidence gaps, not unresolved ownership ambiguity |
| 4 | Save, Revision and failure-outcome contracts characterized | **PASS — audit characterization only** | G3 assesses P-01–P-09 and records material gaps; approved design-level obligations are distinguished from production proof |
| 5 | Serialization, upgrade and compatibility boundaries characterized | **PASS — with explicit deferrals** | G4 records schema/version domains, serialization limitations, legacy corpus and migration gaps with owners and destinations |
| 6 | Asset integrity, restore and deletion requirements documented | **PASS — requirements/gaps documented** | G3/G4 and E6-related records identify asset ownership, lifecycle obligations and missing production proof. Whole-document retention/purge remains an explicitly undefined Project Owner policy decision, not an inferred requirement; resolve it before implementing document-level retention/purge |
| 7 | Critical dependencies with other systems documented | **PASS — audit traceability** | G5 §32–§33 provides the integrated dependency matrix and owner/resolution paths for all nine critical dependencies |
| 8 | Every critical gap tied to an existing obligation, or explicitly recorded as undefined with an owner; no new contract authored | **PASS — Round 2 reconciliation complete** | G2-O01…O10 are mapped in §35 to their approved owner boundaries, later audit findings and follow-up routes; O05/O08 are resolved at architecture level while implementation proof remains deferred |
| 9 | Decision, evidence, dependency and limitation registers complete | **PASS — within declared evidence boundary** | G0–G5 records, the canonical G2 closure record, the G5 dependency matrix and the bounded evidence limitations are cross-reconciled in §35; no source-only claim is promoted to runtime proof |

### 34.3 Principal issue identified

G2's earlier non-closure status in §19.7 and the ten-item carry-forward summary in §19.8 are historical snapshots. The later authoritative addendum §19.14 and canonical user-approved closure record supersede that status. The closure resolved ownership/authority ambiguity; it did not repair or prove production behavior.

The G6 distinction is therefore:

- **Ownership definition:** PASS. Core, Persistence, E6 and Command & History boundaries are explicitly separated; the seven engines and five shared systems have assigned primary responsibilities.
- **Observed conformance / operational evidence:** NOT ESTABLISHED for several production paths, including exact-candidate admission/commit, Revision/CAS, asset cross-store recovery and Command & History delivery/reconciliation.
- **Audit closure:** G2 is closed within its stated ownership/architecture scope. The remaining implementation/evidence gaps must remain assigned to their owners and later verification routes; they do not reopen G2 by themselves.

No new ownership decision, technical contract, API, schema, mechanism or implementation requirement is created by this reconciliation.

### 34.4 Round-1 disposition and next action

**ROUND 1: COMPLETE — STATUS CORRECTION REQUIRED AND APPLIED IN ROUND 2.** The initial crosswalk's criterion 3 HOLD and its provisional treatment of criteria 8–9 were based on an incomplete reading of the record: it failed to apply the later, authoritative G2 closure addendum §19.14. The canonical closure record confirms G2 CLOSED for ownership/architecture only. Round 2 records the correction and reconciles O01–O10 below.

**Change boundary:** Documentation-only. No application source, database, schema, API, assets, tests, CI, build, APK, device, PDF, print or runtime operation was performed or authorized.

## 35. G6 — Round 2: G2-O01…O10 owner, evidence and carry-forward reconciliation (2026-12-02)

**Gate:** G6 — Formal Closure Review.  
**Round status:** **ROUND 2 COMPLETE — TEN OF TEN ITEMS RECONCILED.**  
**Gate status:** **G6 IN PROGRESS — FINAL CROSS-REGISTER CHECK REMAINS.**  
**Method:** Documentation-only reconciliation of the ten G2 carry-forward items against the authoritative G2 closure record, §19.14, G3 P-01…P-09, G4 S-01…S-08, and the G5 integrated dependency matrix (§33). No new source-code investigation, test execution, implementation design or owner decision was performed.

### 35.1 Authority correction carried from Round 1

The authoritative G2 disposition is **CLOSED — ownership and architecture audit only**, as recorded in §19.14 and PHASE-2_OWNERSHIP_AND_ARCHITECTURE_AUDIT_CLOSURE_RECORD.md (user-approved 2026-12-02). The old §19.7 status and intermediate §19.11–§19.13 cumulative statements are historical snapshots explicitly superseded by §19.14. Round 1's G2 non-closure interpretation was therefore incorrect and is corrected here. This correction does not change the historical findings or imply implementation repair.

### 35.2 Ten-item reconciliation

| G2 item | Approved owner / boundary | Later audit characterization and route | G6 classification |
|---|---|---|---|
| **O01 — Core admission and Persistence save** | Document Core owns final candidate acceptance and exact-candidate admission; Persistence owns durable storage/commit and Revision; Command & History coordinates the operation lifecycle | G3 P-01…P-04 assesses accepted-candidate binding, save outcomes and caller/operation paths; G5 records the Core→Persistence→History dependency and its remaining receipt/commit/publication proof | **OWNERSHIP RESOLVED; IMPLEMENTATION/EVIDENCE GAP CARRIED** |
| **O02 — Page ID and migration** | Document Core owns Page identity, membership, uniqueness and canonical order; E1 owns page geometry/interaction; Page Flow owns derived pagination/fragments; Persistence stores accepted state | G4 S-01/S-02 and lifecycle route review record the absent stable Page ID and migration/reflow proof as deferred Core/engine/Persistence integration work; G5 records Core/Page Flow and identity dependencies | **OWNERSHIP RESOLVED; IDENTITY/MIGRATION EVIDENCE DEFERRED** |
| **O03 — Document Revision and CAS** | Persistence owns durable Revision generation/sequence and storage concurrency; Core binds the expected revision to admission; Command & History coordinates operation outcome | G3 P-01/P-02/P-04 and P-05…P-07 assess Revision, stale-write, concurrency and recovery obligations; G5 records exact accepted-candidate↔durable-revision dependency with implementation proof open | **OWNERSHIP RESOLVED; REVISION/CAS IMPLEMENTATION GAP CARRIED** |
| **O04 — Asset ID and asset catalog** | E6 owns AssetId, metadata, bytes/variants, catalog, references, integrity and lifecycle; Core owns document reference integrity; Persistence owns durable document storage | G3 P-08/P-09, G4 S-05 and G5 PERS-E6/CORE-E6/CH-E6 dependency records preserve catalog, reference, integrity, staging/finalization and recovery evidence as E6-led cross-system follow-up | **OWNERSHIP RESOLVED; ASSET CATALOG/INTEGRATION EVIDENCE DEFERRED** |
| **O05 — Asset/document consistency** | E6 owns asset state/lifecycle; Core owns graph/reference validation and acceptance; Persistence owns durable document transaction/recovery; Command & History coordinates compound operations when applicable | G2-C4 and §19.14.2 resolve the ownership question. G3 P-08/P-09, G4 S-05 and G5 EDGE-T06 retain cross-store finalization, compensation, reference-safe cleanup and recovery as implementation evidence | **RESOLVED AT ARCHITECTURE LEVEL; IMPLEMENTATION DEFERRED** |
| **O06 — Document schema compatibility and unsupported versions** | Core owns document-envelope/schema interpretation; each engine owns its typed payload/version semantics; Persistence owns physical database schema migration and durable storage compatibility | G4 S-03/S-04 and its compatibility/migration findings record schema domains, unknown/future/malformed-field policy and migration evidence as explicit deferrals to the relevant owners; G5 records legacy/typed-payload compatibility dependencies | **OWNERSHIP RESOLVED; COMPATIBILITY POLICY/PROOF DEFERRED WHERE UNSETTLED** |
| **O07 — Restore identity collision and silent replacement** | Core owns semantic document identity/admission; Command & History owns restore operation orchestration; Persistence commits; each domain owner controls its identities | G3 P-05/P-09 and G4 S-06 record same-ID conflict, restore and replacement semantics; G2 closure requires explicit replace-existing or independent-copy outcome, not silent merge/replacement; G5 records restore/copy dependencies | **OWNERSHIP AND ARCHITECTURE POLICY RESOLVED; ROUTE CONFORMANCE DEFERRED** |
| **O08 — Identity remapping and shared-asset preservation on embedded restore** | Core owns document identity/graph; each engine owns its semantic identities; E6 alone decides asset share-versus-copy and AssetId; Persistence stores accepted result; Command & History coordinates operation | G2-C4 and §19.14.3 resolve the architecture policy. G4 S-06/S-07 and G5 record complete remap, relinking, asset relationship and safe restore/copy proof as deferred | **RESOLVED AT ARCHITECTURE LEVEL; IMPLEMENTATION DEFERRED** |
| **O09 — Durable outcome boundary with Command & History** | Persistence owns durable commit, Revision/CAS and recovery; Command & History owns operation lifecycle, reversible commands, Undo/Redo and History publication/cursor; Core owns admission | G3 P-04/P-07 and G5 operation→Core→Persistence→History dependency record acknowledgement, delivery, deduplication and restart reconciliation as unproven implementation evidence | **OWNERSHIP RESOLVED; DELIVERY/ACKNOWLEDGEMENT/RECOVERY EVIDENCE DEFERRED** |
| **O10 — Historical compatibility and operation provenance for legacy re-import** | Legacy importer/producer owns source transformation and provenance; Core owns accepted envelope and identity integrity; payload owners own semantics; Persistence owns durable storage/schema migration | G4 S-07 records authentic historical corpus and complete legacy-to-new trace as not established; G5 records legacy generic document/question/image migration as explicitly deferred with owners and a resolution route | **OWNERSHIP RESOLVED; LEGACY CORPUS/PROVENANCE/COMPATIBILITY EVIDENCE DEFERRED** |

### 35.3 Consolidated result

- **10/10** G2 items have an explicit owner boundary and later audit/verification route.
- **O05 and O08** are specifically resolved at the architecture/ownership level by G2-C4; their implementation proof remains deferred.
- **O01–O04 and O06–O07 and O09–O10** are not ownerless. Their remaining technical behavior, policy detail where not yet approved, or implementation proof remains with the named system/producer and later audit route.
- No item in this bounded reconciliation remains an unresolved ownership/authority contradiction.
- This result does not assert that the underlying production behaviors are implemented, safe, complete or runtime-verified. It does not close Persistence implementation conformance, Document Core, any engine, or any acceptance requirement.

### 35.4 G6 criteria update after Round 2

| Criterion | Updated result |
|---|---|
| 1 — Baseline and evidence sources | PASS — bounded to declared source/runtime limits |
| 2 — Storage/read/delete/restore route coverage | PASS — bounded route coverage and explicit absent/unverified routes |
| 3 — Ownership and authority boundaries | **PASS — G2 is authoritatively CLOSED at ownership/architecture level** |
| 4 — Save/Revision/failure obligations | PASS — characterized by G3; production gaps retained |
| 5 — Serialization/schema/compatibility | PASS — characterized by G4 with explicit deferrals |
| 6 — Asset integrity/restore/deletion | PASS — requirements, owners and gaps recorded |
| 7 — Critical cross-system dependencies | PASS — G5 matrix and owner/resolution paths recorded |
| 8 — Critical gaps mapped to obligations and owners | **PASS — G2-O01…O10 cross-reconciled** |
| 9 — Decision/evidence/dependency/limitation registers | **PASS — cross-record reconciliation complete within the stated evidence boundary** |

**Round-2 conclusion:** All nine formal G6 criteria now have a PASS assessment within the explicitly declared audit/evidence boundaries. The remaining work is one final G6 consistency and closure pass: verify that the top-level status, the historical/superseding G2 statements, and the G6 criterion crosswalk are mutually consistent, then record the formal G6 decision without converting any implementation gap into a passing implementation claim.

**Next bounded action — G6 Round 3 (final review):** perform a documentation-only consistency check of §§5, 19.14, 33, 34 and 35; confirm the canonical G2 closure precedence and G5 closure scope; ensure all remaining production/acceptance gaps remain explicitly outside audit-closure claims; then issue a G6 close/not-close decision against the original nine criteria. Do not run tests, CI, builds, APKs, device operations or code changes.

**Change boundary:** Documentation-only. No application source, database, schema, API, assets, tests, CI, build, APK, device, PDF, print or runtime operation was performed or authorized.

## 36. G6 — Round 3: final consistency review and formal audit-closure decision (2026-12-02)

**Gate:** G6 — Formal Closure Review.  
**Round status:** **ROUND 3 COMPLETE — FINAL CROSS-REGISTER REVIEW PASSED.**  
**Gate status:** **G6 CLOSED FOR AUDIT PURPOSES ONLY.**  
**Method:** Documentation-only consistency review of the original nine criteria (§5), G2's authoritative closure addendum (§19.14 and canonical closure record), G3's formal closure (§20), G4's explicit-deferral closure (§24), G5's original exit decision (§33), and the G6 crosswalk/reconciliation (§§34–35). No source-code audit, test execution, implementation design, or runtime activity was added.

### 36.1 Final gate-state consistency

| Gate | Authoritative disposition | G6 consistency result |
|---|---|---|
| G0 — Baseline & Audit Control | CLOSED within baseline/inventory scope | Consistent; source and platform/runtime limits remain explicit |
| G1 — Storage Route Discovery | CLOSED within twelve route-family coverage | Consistent; bounded absent/unverified routes remain recorded |
| G2 — Ownership & Architecture | CLOSED by user-approved §19.14 and canonical closure record | Consistent; historical non-closure text is superseded, not erased |
| G3 — Existing Obligations & Failure Semantics | CLOSED for audit only; P-01–P-09 assessed | Consistent; material implementation gaps and Project Owner policy question remain carried forward |
| G4 — Serialization, Schema & Lifecycle | CLOSED with explicit owned deferrals | Consistent; S-01…S-08 findings remain visible with owners/destinations |
| G5 — Cross-System Integration & Feasibility | CLOSED under its original dependency/owner/resolution-path criterion | Consistent; all nine critical dependencies have accountable owners and resolution paths, while implementation proof remains unestablished |
| G6 — Formal Closure Review | **CLOSED FOR AUDIT PURPOSES ONLY** | Final disposition recorded in this section |

### 36.2 Nine-criterion final decision

| # | Original G6 criterion (§5) | Final result | Closure basis and retained boundary |
|---|---|---|---|
| 1 | Reference baseline and evidence sources completely identified | **PASS — bounded** | G0 and the evidence registers identify the reviewed baseline and declare excluded platform, dependency-internal and runtime evidence. Completeness is asserted only within that stated boundary. |
| 2 | Storage, read, delete and restore routes are covered | **PASS — bounded** | G1's twelve route families and G3/G4 lifecycle reconciliation cover located routes and explicitly record absent, indirect or unverified routes. Coverage does not mean every route exists or works. |
| 3 | Ownership and authority boundaries are defined without overlap | **PASS** | G2's authoritative user-approved closure and §19.14 define the ownership/authority scope. Production conformance is a separate, open matter. |
| 4 | Save, Revision and failure-outcome contracts are characterized | **PASS — audit characterization only** | G3 P-01…P-09 assesses the obligations, failure scenarios, evidence limits and owners. Material implementation gaps remain open. |
| 5 | Serialization, upgrade and compatibility boundaries are characterized | **PASS — with explicit owned deferrals** | G4 S-01…S-08 classifies current evidence, unresolved policies, migration/legacy gaps and accountable owners. No source-only assertion is promoted to acceptance proof. |
| 6 | Asset integrity, restore and deletion requirements are documented | **PASS — requirements and gaps documented** | E6 ownership and asset lifecycle requirements, restore/copy boundaries, cross-store gaps and deletion limits are recorded. Whole-document retention/purge is explicitly undefined and assigned to Project Owner decision; the E6 asset trash policy is not extended to documents. |
| 7 | Critical dependencies with other systems are documented | **PASS — traceable** | G5 §32–§33 maps the critical cross-system dependencies, authority edges, evidence state, accountable owners and resolution routes. |
| 8 | Every critical gap is described against an existing obligation, or explicitly recorded as an undefined obligation requiring an owner decision; no new contract is authored | **PASS — traceable** | G2-O01…O10, G3 P-01…P-09, G4 S-01…S-08 and the G5 dependency records retain each identified gap, owner and follow-up route. Undefined policy is explicitly labeled as such; this review creates no new obligation or technical contract. |
| 9 | Decision, evidence, dependency and limitation registers are complete | **PASS — within declared evidence boundary** | The controlling records and superseding dispositions are cross-reconciled. Historical snapshots remain identifiable; no conflict is silently promoted to implementation proof. |

### 36.3 Critical-gap rule and deferred matters

The G6 closure rule in §5 prevents closure when a critical gap remains unassessed or lacks an accountable resolution path. The final review found no such unassessed or ownerless critical gap within the declared audit boundary:

- All nine G5 critical dependencies have documented authority, owner(s), evidence status and resolution path.
- All ten G2 carry-forward items are reconciled to an approved owner boundary and later audit/verification route (§35).
- G3 P-01…P-09 and G4 S-01…S-08 are assessed and retain explicit owners, limitations and destinations.
- Remaining production integration, migration, restore, asset consistency, Command & History delivery, Page Flow/PDF snapshot binding and executed acceptance work are characterized carry-forward obligations, not claims of successful implementation.
- The general retention/purge policy for whole exam documents is not established by the approved sources. It remains an explicit Project Owner policy decision, not an inferred requirement and not an ownerless technical gap. It must be decided before document-level retention/purge behavior is designed or implemented. The E6 30-day asset-trash policy remains limited to E6-managed assets.

The decision is therefore an **audit closure**, not a waiver of product decisions, implementation gaps, or later acceptance evidence. If later evidence establishes that a currently deferred item is a critical unmet obligation or that a dependency was omitted/ownerless, the relevant gate must be reopened under the existing change-control rule.

### 36.4 Formal G6 disposition

**G6 — FORMAL CLOSURE REVIEW: CLOSED FOR AUDIT PURPOSES ONLY.**  
**Nine of nine formal criteria: PASS within the declared evidence boundaries.**  
**G0–G5: retain their own recorded, scope-limited dispositions.**  
**Persistence production conformance: NOT ESTABLISHED.**  
**Executed acceptance evidence: NOT PROVIDED / NOT RUN under current authorization.**  
**Whole-document retention/purge policy: UNDEFINED — Project Owner decision required before implementing that behavior.**

This closes the Persistence audit's formal review gate. It does **not**:
- close the Persistence system's implementation work or establish L1/L2/L3 maturity;
- close Document Core or any of the seven engines;
- certify production integration, runtime safety, crash recovery, migration, asset consistency, PDF/print output or device behavior;
- approve new APIs, schemas, transaction protocols, migration mechanisms or implementation order;
- authorize application-code changes, tests, CI, builds, APKs, device checks, PDF export or physical printing.

**Next permitted project step:** carry the remaining owned gaps and undefined Project Owner decisions into the consolidated Phase 2 implementation roadmap and later design/verification gates, only after the user approves that transition. Do not reopen G0–G5 merely because their implementation obligations remain open; reopen only on new evidence that invalidates a recorded audit disposition.

**Change boundary:** Documentation-only. No application source, database, schema, API, assets, tests, CI, build, APK, device, PDF, print or runtime operation was performed or authorized.
