# Version Conflicts and Concurrent Changes During Restore

1. Purpose and Scope

This document defines architectural requirements governing version conflicts, concurrent changes, and recovery behavior during document restoration.

Its purpose is to ensure that restoration preserves document identity, revision integrity, admission correctness, persistence guarantees, asset consistency, and Command & History coherence.

The requirements apply across the seven engines and five shared systems. They define technology-neutral behavioral contracts and architectural obligations. They do not prescribe a concrete transaction protocol, storage implementation, synchronization primitive, or execution sequence beyond explicitly established ordering and consistency requirements.

This document must be interpreted together with:

- **Primary governing architecture reference:** [NOON MASTER ARCHITECTURE V4.9.2 — Independent Source Copy](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/review/restore-concurrency-policy-final-review/docs/architecture/NOON_MASTER_ARCHITECTURE_V4_9_2_INDEPENDENT_SOURCE.md) — the complete V4.9.2 architecture document is preserved as a separate, read-only review reference alongside this Axis 3 source. It governs architectural interpretation within its approved scope; this link does not amend V4.9.2 or imply a new architecture revision.

- **Primary Phase 2 functional-audit reference:** [PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/phase-2-engine-map/docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md) — the controlling consolidated register for the seven engines and five shared systems, including their audited responsibilities, maturity, dependencies, evidence boundaries, and owner decisions. Use it as the primary reference when assessing engine/system scope, ownership, audit status, and open obligations.

- The applicable Document Admission Contract (DAC).

- The applicable Document Identity and Relationship contract (DIR).

- The applicable Command & History policies, including CH-POL-10 and CH-POL-12.

Where a requirement remains open or deferred in the governing architecture or audit register, this document must not be interpreted as independently approving or finalizing it.

Where this document restates a requirement established by a more specific or later governing decision, that decision remains authoritative. Nothing in this document may weaken an established requirement merely because an earlier baseline document uses broader or less specific wording.

Where this document identifies a required behavioral outcome but the governing contracts have not yet established the mechanism or precise ownership boundary needed to achieve it, that mechanism or boundary remains an open architectural obligation. The behavioral requirement must not be treated as approval of an unreviewed implementation.

The terms accepted, durably committed, published, delivered, and acknowledged describe distinct states. They must not be used interchangeably unless an applicable governing contract explicitly defines their equivalence.

2. Restore Baseline and Conflict Assessment

2.1 Restore Baseline

A restore operation must be evaluated against an explicitly identified target-document baseline.

The baseline must provide sufficient information to determine whether the target document has changed since the restore operation was prepared or initiated.

The baseline must be associated with the target document identity and the relevant authoritative document-state context, including:

- The target Document ID and generation.

- The accepted durable DocumentRevision, where one exists.

- Any applicable accepted in-memory candidate.

- Any outstanding operation that can affect the target document.

- Any unresolved commit outcome that may affect the authoritative state.

A durable DocumentRevision is authoritative for durable revision ordering. Its conceptual form is Persistence-owned (generationId, sequence). A revision sequence must be interpreted within its document generation. A sequence number from a previous generation must not be treated as current merely because the Document ID is unchanged.

The absence of a previous durable revision must be represented explicitly when the applicable operation is creating a new document or performing an approved recreation flow. The system must not invent a previous DocumentRevision to represent that absence.

A DocumentRevision has the conceptual form (generationId, sequence). Persistence assigns a fresh collision-resistant generationId when a document identity is first created. The initial sequence is 1, and each subsequent successful replacement of that document advances the sequence by exactly one. Creation must atomically verify that the target identity is absent and establish the new record and its initial generation/revision. Deletion followed by recreation must establish a fresh generation; a prior generationId or sequence must never be reused. Persistence alone owns generation and sequence assignment.

Checking the durable revision alone must not be treated as sufficient when another accepted candidate or an unresolved operation can affect the same target document.

A restore operation must not silently overwrite changes that occurred after its baseline was established, bypass a newer accepted candidate, or proceed on the assumption that an outstanding commit has failed when its outcome remains indeterminate.

The precise representation and lifecycle of the baseline, including whether it is session-bound or operation-bound, remain subject to the applicable approved consistency contract.

2.2 Conflict Detection

Before applying a restore operation, the system must assess whether the target document's current state remains compatible with the baseline on which the restore was prepared.

The assessment must account for relevant durable revisions, accepted candidates, and outstanding operations affecting the same target document.

An authoritative expected-base-revision mismatch must invalidate the baseline and produce a revision conflict. The system must not treat such a mismatch as a warning that can be ignored or as permission to continue using the old candidate.

For a creation operation with no previous durable revision, the applicable contract must verify the continued absence of the target record at the authoritative persistence boundary. A concurrent creation or recreation that invalidates this condition must prevent the stale creation candidate from committing.

If the target has changed in another way that invalidates the baseline, the restore must not proceed as though the original baseline were still valid.

A detected revision conflict must require a new baseline assessment and a newly prepared candidate. The previous candidate must not be silently rebased or treated as though it had been admitted against the new state.

Where another operation has an indeterminate commit outcome, the system must reconcile that operation before making a conflicting restore decision that depends on whether the earlier operation committed.

A conflict assessment performed before the authoritative commit boundary does not, by itself, guarantee that the baseline remains valid at commit time. The applicable Persistence contract must protect the authoritative comparison and state transition against intervening changes.

2.3 Session Context and Baseline Validity

The relationship between a restore baseline and the lifetime of an editing session requires an explicit approved consistency rule.

A session-bound baseline may be adopted as a design rule if the architecture formally establishes that closing a session terminates the baseline's validity and that reopening a document establishes a new baseline context.

Until that rule is explicitly approved and incorporated into the governing contract, session termination must not be treated as an independently established architectural requirement.

Regardless of session boundaries, the system must verify that the baseline remains valid against authoritative target-document state and all applicable accepted or unresolved changes before committing a restore.

A new editing session must not, by itself, make a stale candidate, receipt, or baseline valid again.

2.4 Accepted but Not Yet Durably Committed Candidates

A candidate accepted by Document Core but not yet durably committed remains distinct from a durably persisted document revision.

Nevertheless, it must not be ignored when assessing a concurrent restore against the same target document.

The operation-coordination contract must ensure that a restore cannot silently bypass, overwrite, or incorrectly treat such an accepted candidate as though it did not exist.

The system must determine whether the accepted candidate or its outstanding operation affects the restore baseline. If it does, the restore must be coordinated against that state rather than relying solely on the last durable DocumentRevision.

The required behavior must prevent conflicting operations from committing in an order that invalidates an already accepted candidate or allows a stale restore to overwrite a newer accepted state.

An accepted in-memory candidate must not be represented as a new durable DocumentRevision unless the applicable persistence contract has actually committed it.

This requirement does not prescribe a particular locking, queueing, cancellation, or synchronization mechanism.

3. Document Identity and Restore Semantics

3.1 Restore into the Same Document

Restoring an earlier historical state into the same document must preserve the identity of the target document.

The restored content represents a new durable state of that same document. It is a successful replacement within the existing document generation and must therefore advance the document's durable revision sequence by exactly one rather than moving the sequence backward, restoring a historical DocumentRevision, or reusing a historical revision number.

The restore must not erase the historical record of intervening durable revisions.

A same-record restore must preserve the valid identities belonging to that document and its owned entities according to DIR. It must not regenerate Page, Question, Part, Content Block, or Asset identities merely because an earlier historical state is being restored.

Ownership and identity preservation must follow the applicable contracts:

- Document identity and Page identity remain under their established Core ownership.

- Question and Part semantic identities remain under their established E7 ownership.

- Asset identity, asset references, and asset lifecycle remain under E6.

- Other owned identities must remain governed by their respective authoritative contracts.

Values such as grades and marks must remain associated with their owning Question or Part entities. They must not be detached from their owners or converted into unrelated identity records merely because a historical state is restored.

If a document is deleted and subsequently recreated, the new record must be protected by a new document generation. An old receipt or operation context from the previous generation must not be accepted as valid for the recreated record.

A conflict involving an existing Document ID must never result in a silent overwrite or silent merge.

DIR-DC-001 §14, decision 5, establishes the permitted outcomes for a conflict involving an existing Document ID: the outcome must be selected explicitly as either Replace Existing or Recover as an Independent Copy. Silent overwrite, silent merge, and creation of a second record with the same Document ID are prohibited.

This document does not establish a universal default or automatic selection between the two outcomes. The applicable workflow must make the choice explicit before proceeding, and the selected outcome must follow the approved identity-mapping contract.

Where Replace Existing is selected, it must preserve the destination Document ID and distinguish that identity from the identities of its owned entities. Selecting replacement does not authorize replacing the destination Document ID.

3.2 Independent Copy

Creating an independent copy must establish a destination document with its own Document ID and destination-owned identities.

Identities owned by the destination document's respective subsystems must be remapped according to their ownership and identity contracts.

The copy operation must preserve valid internal relationships while ensuring that destination-owned identities do not incorrectly collide with or remain bound to the source document's owned entities.

Mark allocations are values owned by their corresponding Question or Part entities; the mark value itself is not a separate identity. The approved DIR-DC-001 policy requires duplicate Question/document operations to copy mark allocations as initial assessment-design values while issuing new semantic IDs and never sharing grade-record identity. For import into an existing document, marks are preserved only when source-owner mapping is unambiguous; otherwise source values are preserved for review and must not be guessed. These approved rules govern those operation types and must not be generalized into an unresolved blanket copy/import policy.

For the specific same-Document-ID conflict outcome Recover as an Independent Copy, the grade/mark value-handling rule remains open where DIR §8 leaves it unresolved; the approved duplicate/import defaults must not be silently extended to this distinct restore-conflict path.

The approved default grade representation is an optional typed integer mark owned directly by its Question or Part; a separate Grade Record entity/ID is not introduced by default. If E7 and the project owner later select a separate Grade Record entity for a defined need, it must have its own identity and exactly one Question-or-Part owner. The mark value itself does not become an identity by virtue of allocation.

Asset identity and lifecycle are governed by E6. E6 must determine whether an asset is shared or cloned and how AssetId and asset-reference mapping are handled. Independent-copy processing must not assume that every source AssetId is necessarily remapped.

3.3 Identity and Relationship Integrity

The restore or copy operation must preserve valid references and relationships.

It must not produce:

- Dangling references.

- Invalid ownership relationships.

- Duplicate destination-owned identities.

- Cross-document aliases that violate the applicable ownership contract.

- Partially reconstructed document structures.

- References to assets that cannot be resolved under the applicable E6 contract.

If required identities, relationships, or assets cannot be resolved consistently, the operation must be rejected as a whole unless an explicitly approved contract permits a different outcome.

Questions and Parts remain E7-owned semantic entities. Pages and Document identity remain Core-owned. Page placements and visual fragments must not be substituted for semantic Question or Part identity.

Every copy/import operation that creates destination-owned entities must maintain a complete and consistent identity mapping for the applicable owned entities and their references before the destination candidate is committed.

3.4 Provenance

Restore and independent-copy operations must retain the applicable provenance information needed to identify the source and nature of the operation.

The provenance record for every in-scope restore, import, or duplicate operation must include:

- Source Document ID, when a source document exists.

- The Operation ID assigned to the applicable logical document operation under the identity and retry rules in §§4.1 and 5.1.

- Origin or source kind.

- Operation timestamp.

- Identity-mapping or compatibility version.

These fields are mandatory. Source Document ID is conditional only on whether a source document exists. The Operation ID remains stable across eligible retries of the same logical document operation. A newly prepared or changed candidate that requires fresh Core admission begins a new logical document operation with a new Operation ID. A higher-level user-request or batch correlation identity, where required by an applicable approved contract, remains distinct from the Operation ID and is not mandatory otherwise.

These fields must be retained as provenance information rather than treated as substitutes for authoritative document identity, revision, or admission evidence.

Provenance must remain consistent with the applicable DIR ownership and identity contracts. It is audit metadata and must not, by itself, be treated as proof that source data is authentic or valid.

3.5 Stable Snapshot for PDF, Print, and Applicable Preview Output

PDF and Print generation must consume one exact, stable document snapshot.

Where the applicable output contract covers preview generation, the same snapshot-consistency requirements apply to that preview path.

The output, layout, projections, and required resources must all correspond to that same snapshot. Output generation must not combine content, layout, or resources taken from different candidates or document revisions.

For the approved export/print workflow, the selected source must be the latest Core-accepted in-memory canonical candidate, including unsaved edits. It need not have a durable Persistence revision, provided it is a stable Core-accepted snapshot and all dependent layout, projections, and required resources are bound to that exact snapshot. Output generation must not implicitly save the candidate or create a History transition. PDF preview remains subject to its separate preview contract.

The precise eligibility rule for accepted but unsaved candidates must remain consistent with the governing output and admission contracts. This document does not independently expand the set of candidates eligible for output.

An accepted but unsaved candidate must not be represented as a durably saved document state. Generating PDF, Print, or applicable preview output from it must not implicitly save the candidate, create a durable document revision, or publish a History transition.

An unaccepted candidate, a rejected candidate, or a candidate whose admission context has been invalidated by a revision conflict must not be treated as a valid accepted output snapshot.

A candidate accepted earlier but subsequently invalidated by a revision conflict must not remain eligible merely because an earlier admission decision existed.

The snapshot selected for output must remain stable throughout generation. A concurrent document change must not cause output generation to mix different states.

A pending or indeterminate persistence operation must not cause output generation to infer that a candidate is durably saved or definitively unsaved. Output eligibility must be determined from the applicable accepted-snapshot contract, independently of an unsupported assumption about the unresolved commit outcome.

4. Concurrent Changes and Operation Coordination

4.1 Logical Operation Coordination

A user-initiated restore or other higher-level workflow may coordinate one or more logical document operations. Each logical document operation has its own Operation ID, issued by the shared change gateway when that operation begins.

The Command & History shared system coordinates the workflow lifecycle and its relationship with the relevant engines and shared systems, within the ownership boundaries established by its governing contract.

The system must distinguish:

- The higher-level user-initiated workflow or batch, where applicable.

- The Operation ID identifying each logical document operation.

- The Candidate ID identifying each immutable candidate.

- The separate identities of its Request Result Delivery and History Publication obligations.

- Any higher-level request or batch correlation identity required by an applicable approved contract.

A retry of the same logical document operation under valid retry conditions retains its Operation ID and Candidate ID.

A revision-conflict recovery, or another change that requires a newly prepared candidate and fresh Core admission, begins a new logical document operation and must receive a new Operation ID and Candidate ID.

For a multi-document restore batch, each constituent document operation must retain its own independent Operation ID and Candidate ID. A batch correlation identity, where required, must not replace or be confused with those identities.

This coordination does not, by itself, establish a concrete cross-store transaction mechanism or global atomicity guarantee.

4.2 Candidate Immutability

Each candidate submitted for admission must represent an immutable snapshot of the proposed document state.

If the candidate changes, it must be treated as a different candidate and must undergo the applicable admission process.

A candidate admitted against one baseline must not be silently reused against a different baseline.

A retry of the same immutable candidate is permitted only under the retry conditions established by the applicable admission and persistence contracts.

4.3 Admission Authority and Producer Boundaries

Document Core remains the sole authoritative admission boundary for the complete candidate.

Engine-level validation and preflight checks do not replace Core admission.

A candidate must not be treated as accepted merely because individual engines or subsystems have completed their own validation.

Every production path capable of creating or committing a document state must pass through the applicable Document Core admission boundary and provide the required admission evidence to Persistence.

This includes, where applicable:

- New-document creation.

- Editor save.

- Import.

- Backup restore.

- Approved replacement operations.

- Independent-copy creation.

- Other document-producing or document-mutating paths.

No producer, adapter, import service, restore service, or raw-save path may bypass Core and commit an accepted document state directly to Persistence.

Persistence must not accept a producer's assertion that a candidate has already been accepted in place of the required Core-issued admission evidence.

The same boundary must apply to alternate, recovery, batch, and background paths. A path does not become exempt merely because it is not initiated through the ordinary editor interface.

4.4 Concurrent Execution Contexts

The architecture must ensure that concurrent operations cannot bypass the authoritative baseline, admission, or persistence checks.

Any in-memory coordination mechanism must be evaluated against the execution contexts in which the relevant operations can actually run.

If operations can execute independently across isolates, processes, or other execution contexts, an in-memory guard confined to one context is not sufficient to establish global consistency.

Concurrency must also remain correct when asynchronous execution within one isolate permits other work to run between baseline assessment and durable commit.

The authoritative persistence boundary must protect the required comparison and state transition against concurrent changes, irrespective of whether the competing work originated in the same isolate or another execution context.

The concrete synchronization and concurrency-control mechanism remains an implementation decision and must not be inferred from this behavioral requirement alone.

4.5 Ordering of Accepted Candidates and Durable Commit

The operation-coordination and persistence contracts must prevent an older candidate from committing after a newer accepted candidate or conflicting operation has invalidated its baseline.

The authoritative baseline comparison and durable state transition must account for relevant outstanding operations and accepted candidates, not merely the order in which individual asynchronous tasks began.

The implementation must preserve the required consistency outcome without assuming that an in-memory execution order alone establishes durable serialization.

An operation must not be considered safe to commit solely because its baseline check succeeded earlier. The applicable authoritative checks must still hold at the commit boundary.

5. Operation Identity, Admission Evidence, and Persistence

5.1 Operation and Candidate Identity

The shared change gateway must issue an opaque Operation ID when each logical document operation begins.

Each immutable candidate must have a distinct Candidate ID.

Operation IDs and Candidate IDs must be opaque, offline-capable identifiers and must satisfy the identifier-strength requirements established by their applicable governing contracts. They must not be derived from document content fingerprints.

A retry of the same immutable candidate under a still-valid context must retain its original Operation ID and Candidate ID.

A BLOCKED operation may resume with the same candidate and identities only while the candidate remains unchanged and its admission context remains valid.

A definitive NOT_COMMITTED retry may retain the original Operation ID, Candidate ID, and unconsumed admission receipt only while all applicable retry conditions remain valid.

A revision-conflict recovery, or another change requiring a newly prepared candidate and fresh Core admission, must begin a new logical document operation and receive a new Operation ID, a new Candidate ID, and new Core admission evidence.

The previous Operation ID must not be reused with the new Candidate ID.

Persistence must reject reuse of an Operation ID with a different candidate.

A higher-level user-request or batch correlation identity is not mandatory unless required by an applicable approved contract. Where present, it must remain distinct from the Operation ID.

5.2 Delivery Identities

Request Result Delivery and History Publication must use separate stable delivery identities.

Each delivery identity must be associated with its logical-operation Operation ID and delivery type, and must remain stable across retries of the same delivery obligation.

Delivery identities must be sufficiently unique for their defined delivery scope and must satisfy the applicable governing contract. An entropy requirement established for Operation IDs or Candidate IDs must not automatically be extended to delivery identities unless a governing contract explicitly establishes that requirement.

A batch correlation identity may be used where an approved contract requires it. It remains a correlation concept and must not be interpreted as a mandatory additional identity in every workflow.

The delivery identity must not be replaced merely because a delivery is retried, delayed, interrupted, or acknowledged more than once.

5.3 Core Admission Receipt

A successful Core admission receipt must bind the admitted candidate to the complete relevant admission context.

The binding must include, at minimum:

- Decision identity and issuing Document Core authority.

- Operation ID.

- Candidate ID.

- Document identity and generation.

- Schema identity and version.

- Candidate revision or equivalent immutable snapshot identity.

- Canonicalization identifier/version (exam-document-c14n-v1).

- Canonical candidate fingerprint.

- Expected base DocumentRevision, where a base revision exists.

- Explicit no-base creation context, where applicable.

- Admission context.

- Validation policy and required validator-set versions.

- References to the validator attestations used.

- Decision timestamp.

- Trace or correlation metadata, where applicable, without creating a mandatory additional operation identity unless required by an applicable approved contract.

The canonicalization identifier/version and canonical candidate fingerprint must be bound together in the Core admission receipt and verified against the exact canonical bytes/content at commit. The applicable DAC establishes `exam-document-c14n-v1`, RFC 8785 canonical JSON, and SHA-256 over the exact UTF-8 canonical bytes. A canonicalization-version change is an explicit contract/version change; an existing receipt must not be reinterpreted under a different canonicalization identifier/version. Canonicalization identity/version is distinct from schema identity/version.

This document does not independently select or approve a different canonicalization algorithm, serialization standard, hash function, or fingerprint field set beyond the binding requirements established by DAC.

The fingerprint must cover the persisted semantic fields and references whose changes could affect validity, in accordance with that approved design.

The receipt must be opaque or otherwise protected against producer construction or alteration within the application's approved threat model.

It must not be transferable to a different candidate, document, baseline, schema, generation, or admission context.

The receipt must be consumed only as part of a confirmed successful durable commit outcome. A receipt must not be treated as consumed merely because a commit attempt was initiated or because a request was interrupted.

Where a commit is definitively NOT_COMMITTED, the receipt remains unconsumed only if the applicable retry contract permits reuse and the candidate and admission context remain valid.

For a new-document creation or an approved recreation flow where no previous durable revision exists, the receipt and commit contract must represent the absence of an expected base revision explicitly. It must not invent a previous DocumentRevision.

5.4 Persistence Commit Boundary

Persistence must commit the exact candidate admitted by Document Core.

Before committing, Persistence must verify that the candidate fingerprint, document identity, generation, expected base revision or explicit no-base context, candidate/snapshot identity, and all applicable admission evidence and context still match the Core-issued receipt.

The verification must cover the complete receipt binding and its applicable context, not merely the candidate fingerprint and base revision.

For each successful durable document operation, the required durable commit must provide an all-or-nothing outcome covering:

- The accepted document state.

- The new durable DocumentRevision.

- The authoritative committed outcome for the Operation ID.

- The applicable admission-receipt consumption or recording.

- The durable asset-reference and asset-catalog state required by the accepted document.

- The durable Request Result Delivery intent associated with the successful operation.

- The durable History Publication intent associated with the successful durable document commit.

The approved Command & History policy requires both Request Result Delivery and History Publication intents for every successful durable document commit within its scope. Both intents are distinct and are created atomically with the committed document state and revision.

The durable operation outcome must distinguish a confirmed commit from a confirmed non-commit. COMMIT_INDETERMINATE is not a third durable document outcome to be written as though the transaction itself had atomically completed in an unknown state. It describes the system's inability to establish which authoritative outcome occurred and must trigger reconciliation.

For a successful durable document commit, all required records within the approved Persistence transaction boundary must be committed consistently. Subsequent delivery and acknowledgement lifecycles remain separate from the document commit.

The base-revision comparison and document-state write must be protected against concurrent changes as one atomic persistence boundary.

For creation or approved recreation where no prior durable revision exists, the applicable absence-of-record condition must be protected against concurrent creation or recreation at the authoritative persistence boundary.

The document state must not become durably committed while its required durable asset references or catalog state remain inconsistent or unresolved.

The physical asset bytes must satisfy the applicable E6 durability and resolvability requirements before the document commit is confirmed. This document does not imply that physical bytes in every external asset store participate in one global atomic transaction.

This requirement defines the required persistence outcome. It does not approve a particular database, transaction API, distributed transaction protocol, physical asset-storage transaction, or cross-store atomicity mechanism.

5.5 Admission and Persistence Outcome Semantics

The following states must remain distinct and must preserve their applicable retry, identity, and recovery rules.

ACCEPTED

Document Core has accepted the exact candidate and issued the applicable receipt. Acceptance alone is not durable commitment.

BLOCKED

The admission decision cannot yet be completed because required validation, decision context, or operational prerequisites are unavailable or incomplete.

BLOCKED is non-final, produces no admission receipt, and must not proceed to Persistence.

The same unchanged candidate and identities may resume only while the admission context remains valid.

REJECTED

Document Core has made a definitive rejection.

The candidate must not proceed to Persistence, and the rejected attempt's identities must not be reused for a different candidate or a new attempt.

COMMITTED

Persistence has durably committed the exact admitted candidate.

Re-querying the same Operation ID must return the original committed outcome and DocumentRevision without repeating the mutation, even if later operations have changed the current document state.

NOT_COMMITTED

Persistence has authoritatively established that the relevant commit did not occur.

It remains queryable and retryable with the same identities and unconsumed receipt only while the candidate, receipt, and context remain valid under the applicable retry contract.

REVISION_CONFLICT

The expected base revision or other authoritative baseline condition is invalid.

The old candidate cannot be committed or retried as though its baseline remained valid. A new attempt and new admission are required.

COMMIT_INDETERMINATE

The system cannot yet establish whether the durable commit occurred.

This is an unresolved knowledge and reconciliation state, not proof of either commit or non-commit. Authoritative reconciliation is required before retry or definitive reporting.

A final user-facing result must not collapse these distinct states into a generic success or failure where doing so would conceal whether the document was durably committed.

The applicable contracts must define which states are authoritative operation outcomes, which are admission decisions, and which are temporary reconciliation states. They must not treat all of these terms as interchangeable values in one undifferentiated outcome field.

5.6 Commit Indeterminacy and Revision Conflict

COMMIT_INDETERMINATE means that the system cannot yet determine whether the durable commit occurred.

The system must reconcile the operation using its original Operation ID and authoritative persistence evidence before retrying or reporting a definitive outcome.

A missing response, interrupted communication, or storage error must not be treated as proof of non-commit.

REVISION_CONFLICT means that the expected base revision no longer matches the authoritative target revision or that the applicable baseline has otherwise become invalid.

A revision conflict requires:

- A new baseline assessment.

- A newly prepared immutable candidate.

- A new Candidate ID.

- A new Operation ID for the new logical document operation.

- New Core admission evidence and receipt.

- A new expected base revision or explicit no-base creation context, as applicable.

The previous candidate, Operation ID, and admission receipt must not be reused as though the baseline had not changed.

A higher-level user-request or batch correlation identity may continue to associate the new logical document operation with the same user-initiated workflow only where an applicable approved contract requires it. It must not be confused with or substituted for the new Operation ID.

A revision conflict must not be treated as NOT_COMMITTED retry eligibility for the old candidate. It requires preparation and admission against the updated baseline.

Reconciliation of an indeterminate commit must not automatically create a new attempt. If reconciliation establishes COMMITTED, the original operation is complete. If it establishes NOT_COMMITTED, retry eligibility must be evaluated against the original candidate and admission context. If the baseline has become invalid, a new candidate and admission are required.

5.7 Final No-Save Outcomes and Request Result Delivery

Final no-save outcomes, including Core rejection and revision conflict, must be recorded as durable Request Result Delivery obligations.

They must not create a History Publication for a document state that was not durably committed.

The system must retain sufficient authoritative outcome evidence and the corresponding stable Request Result Delivery identity to support reliable reporting, replay, and recovery of these final no-save outcomes.

A final no-save result must not be considered delivered merely because it was generated, placed in memory, or sent to a receiver.

The designated Request Result receiver must durably accept the result and its delivery identity before issuing the required acknowledgement.

The sending side must durably record the acknowledgement before treating the Request Result Delivery obligation as completed.

Repeated delivery of the same obligation must be idempotent at the receiver and must not produce duplicate user-visible or authoritative effects.

A final no-save outcome must not be reported while the commit outcome remains indeterminate.

A retryable NOT_COMMITTED result must not be converted into a final user-facing failure acknowledgement while the approved retry conditions remain available.

A NOT_COMMITTED attempt that remains retryable must preserve sufficient authoritative evidence to resume the same attempt under its original valid identities and unconsumed receipt.

The durable recording and recovery of a no-save Request Result Delivery obligation must not depend on a document commit having occurred.

The obligation must survive process interruption and must be recoverable without assuming that a document revision or History Publication exists.

The storage and reconciliation mechanism for no-save outcomes must be explicitly established by the applicable contract. This document requires durable recoverability but does not prescribe where the evidence must be stored or require it to be written through the document-commit transaction.

5.8 Storage Failure and Outcome Classification

Storage failure, definitive non-commit, and commit indeterminacy must remain distinct concepts.

- STORAGE_FAILURE describes a storage-related failure condition. It does not, by itself, establish whether a durable commit occurred.

- NOT_COMMITTED is an authoritative outcome that may be reported only when sufficient evidence proves that the relevant commit did not occur.

- COMMIT_INDETERMINATE applies when the system cannot yet establish whether the commit occurred and reconciliation remains necessary.

A storage failure with proven non-commit may result in NOT_COMMITTED.

A storage failure without sufficient evidence to determine the commit outcome must remain COMMIT_INDETERMINATE.

No outcome classification may be inferred solely from a missing response, missing operation record, or generic storage error.

The absence of an operation record is not sufficient evidence of non-commit unless the applicable Persistence recovery and operation-status evidence establishes complete coverage for the relevant transaction and proves that the commit did not occur.

The operation-status and reconciliation contract must define how the system establishes authoritative coverage, including the treatment of interrupted writes, incomplete status records, and recovered commits.

6. Asset Lifecycle and Recovery

6.1 Asset Preparation and Availability

Required assets must be durably staged, verified by E6, and promoted/registered into durable managed storage so they are resolvable before Core admission. Verification must cover the exact asset bytes, metadata, integrity, and required document references. The word "temporary" describes the staged asset's provisional lifecycle state; it does not mean that the staged bytes may be non-durable.

For restore, DAC-DC-001 R1-DAC-05 establishes the high-level sequence: E6 durably stages and verifies the bytes, then promotes/registers the verified resources into durable managed storage before the document commit is attempted. This pre-commit promotion/registration is distinct from post-commit finalization.

At the Persistence Commit boundary, Persistence must commit the accepted document state and its required durable document-to-asset reference/catalog state consistently. E6 retains ownership of AssetId, asset identity, reference meaning, and asset lifecycle semantics; Persistence owns the durable commit mechanism for the document and the required reference/catalog records. After confirmed Commit, E6 finalizes the same operation using its Operation ID. This post-commit finalization must not repeat the document commit. The exact physical staging/promotion, registry, and cross-store recovery mechanisms remain implementation obligations. This ordering does not imply one global transaction over external filesystem bytes or transfer E6 ownership to Persistence.

A candidate must not be accepted or committed on the assumption that a required asset will become durable or resolvable later if the applicable admission and commit contracts require it to be available at that point.

E6 must provide the applicable asset-resolution and integrity evidence for Core's admission process.

A candidate must not be accepted if it depends on missing, invalid, colliding, or unresolved required assets.

Asset verification and promotion are not substitutes for Document Core admission. E6's preparation, integrity, and reference-validation obligations must not be interpreted as independently accepting the complete document candidate.

6.2 Durable Asset State at Commit

At the durable document Commit boundary, Persistence must commit the accepted document state and its required durable asset-reference and asset-catalog state consistently. E6 retains ownership of AssetId, asset identity, reference meaning, and lifecycle semantics; Persistence owns the durable commit mechanism for the document and required catalog/reference state.

The accepted document state must not become durable while its required asset references remain inconsistent or unresolved.

The physical bytes must satisfy the durability and resolvability requirements established by the approved E6 preparation and storage contract.

The persistence commit must establish the corresponding durable document-to-asset relationship and applicable catalog state within its approved transaction boundary.

E6 owns asset identity, registry semantics, reference meaning, ownership, and lifecycle rules. Persistence owns the applicable durable storage and commit mechanisms for the data under its responsibility.

Neither ownership boundary may be interpreted as transferring the other's responsibilities.

This obligation does not imply that the physical asset bytes and every external asset store participate in one global atomic transaction.

6.3 Asset Identity Collisions

An existing AssetId must not be overwritten with different asset bytes or silently reassigned to a different asset identity.

Where the same AssetId and identical verified content are encountered, reuse may be idempotent only where permitted by E6's approved registry and ownership policy.

Where the same AssetId is associated with different bytes, inconsistent metadata, or an ambiguous mapping, the operation must be blocked or rejected according to the applicable E6 contract.

The system must not guess, silently replace the existing asset, or weaken the identity boundary.

Where content equivalence cannot be established reliably, the system must treat the mapping as unresolved rather than assume that the existing asset is interchangeable.

Asset collision handling must preserve all valid existing owners and references.

6.4 Finalization and Compensation

E6 must finalize the relevant asset lifecycle operation in accordance with its approved contract after the system has authoritative evidence of the durable document outcome.

If the commit is definitively NOT_COMMITTED, E6 may perform the applicable compensation only after confirming that the assets are no longer required by:

- A valid retry.

- An accepted document state.

- A retained history state.

- A pending delivery obligation.

- An unresolved operation.

- Another valid owner or reference.

A NOT_COMMITTED determination alone must not trigger cleanup while the same operation remains retryable or while any applicable dependency or reference still requires the assets.

If the commit outcome is COMMIT_INDETERMINATE, the system must not perform cleanup or compensation that could destroy assets required by a commit that may already have succeeded.

If the durable document commit succeeded but E6 finalization did not complete, the document commit must not be repeated merely to retry asset finalization.

The outstanding E6 lifecycle obligation must instead remain recoverable and be reconciled using the applicable Operation ID and authoritative commit evidence.

Recovery must be capable of distinguishing an uncommitted operation from a committed operation whose asset finalization remains incomplete.

This section establishes lifecycle and recovery obligations. It does not approve a concrete promotion, compensation, rollback, or cross-store recovery protocol.

6.5 Asset Integrity and Retention

Asset cleanup must not remove an asset that remains referenced by an accepted document or another valid owner.

Retention decisions must account for applicable references and obligations arising from:

- Accepted document states.

- Retained history states and any valid Undo/Redo-related references.

- Pending Request Result Delivery or History Publication obligations where they depend on the asset.

- Retryable or unresolved operations.

- Other valid owners established by E6.

Asset sharing, cloning, identity mapping, reference accounting, and lifecycle behavior must follow E6's approved ownership contract.

An asset must not be considered eligible for cleanup solely because it is absent from the latest visible document state if another valid retained state or outstanding obligation still depends on it.

7. Command & History Coherence

7.1 History Publication and Commit Relationship

History Publication must not publish a candidate that has merely passed engine validation or Core admission but has not satisfied the authoritative document-state requirements established by the governing Command & History and Persistence contracts.

After a successful durable document commit covered by the approved Command & History policy, History Publication must use that exact committed DocumentRevision and must not precede confirmed Commit.

The approved trigger is the successful durable document Commit, not Core admission alone or an ambiguous use of the word "accepted". The same atomic Persistence commit must create both distinct durable obligations: Request Result Delivery and History Publication.

Final no-save outcomes, including Core rejection and revision conflict, create Request Result Delivery only. They must not create History Publication for a document state that was not durably committed.

Request Result Delivery and History Publication are independent obligations. The existence or completion of one must not be used as evidence that the other has completed.

History Publication is the distinct durable post-Commit delivery and acknowledgement obligation for the committed DocumentRevision. It does not replace, redefine, or by itself satisfy the command-acceptance or session-scoped History commitment described in V4.9.2 §§7 and 13. Those command and session lifecycle semantics remain governed by V4.9.2 and the applicable approved Command & History contracts; this section adds the separate durable publication, acknowledgement, and cursor-integrity obligations.

7.2 Delivery and Acknowledgement

History Publication must use its stable delivery identity across retries.

The designated history receiver, as defined by the applicable Command & History contract, must durably accept the History transition and its effect before issuing the required acknowledgement.

Receiver-side idempotency must prevent repeated delivery of the same obligation from applying the same History effect more than once.

The deduplication scope must distinguish the delivery obligation type and its stable Delivery ID.

The sending side must durably record the receiver's acknowledgement before treating the delivery obligation as completed or advancing the authoritative History cursor.

Command & History must advance its authoritative History cursor only after the required receiver acknowledgement has been received and its persistence has been established.

Repeated delivery must be handled idempotently. A repeated, delayed, or duplicated acknowledgement must not cause the same revision to be advanced more than once or cause the cursor to move beyond the acknowledged History sequence.

Request Result Delivery and History Publication are separate delivery obligations. Their identities, receivers, delivery states, durable acknowledgements, retries, and recovery must not be conflated.

Each obligation must be recoverable independently. Failure or delay in one delivery path must not erase, complete, or substitute for the other obligation.

Neither delivery retry may repeat the document commit.

7.3 Ordering and Cursor Integrity

History transitions must be published and accepted in the order of their corresponding durable DocumentRevisions for each document. The system must not publish or advance History in a way that contradicts the authoritative durable revision sequence.

The authoritative History cursor is the highest contiguous sequence of revisions for which the required receiver acknowledgements have been received and durably recorded. A later acknowledged revision must not permit the cursor to skip an earlier revision whose required acknowledgement remains outstanding.

Cursor reconstruction after interruption must preserve the same contiguous-ordering rule and must be idempotent.

A persisted acknowledgement followed by interruption before cursor advancement must not cause the acknowledgement or History effect to be lost or duplicated.

The system must not infer that a revision has been published merely because a later revision has been acknowledged.

7.4 Pending Publication and Mutation Coordination

While History Publication is pending in the originating live session, the document remains durably saved and reads remain available against the committed state. New mutations to that document, including restore and other document-changing operations, and Undo/Redo must remain suspended until the required ordered History acceptance and durable acknowledgement are complete.

The pending publication state must be preserved sufficiently to prevent mutation processing from resuming prematurely. A pending History Publication does not undo or invalidate the confirmed document Commit.

The system must not infer that a pending publication means the preceding document commit failed. The committed document remains saved if the authoritative commit succeeded, even when History Publication remains outstanding.

The concrete representation of pending state, enforcement mechanism, retry/transport behavior, and recovery implementation remain technical obligations.

This document does not independently establish a timeout, retry schedule, user-interface design, or manual recovery mechanism.

7.5 Restart and Session Recovery

After process restart, the system must reconcile outstanding durable operation, Request Result Delivery, and History Publication obligations before enabling a new editable session or mutations that depend on their outcomes.

Once reconciliation settles, the new editing session must begin with an empty session-scoped Undo/Redo History stack. The previous session's in-memory stack must not be restored or represented as durable History.

The reconciliation process must preserve durable revision ordering and must not infer successful History Publication from the absence of a pending in-memory notification.

Recovery must be idempotent across repeated interruptions. It must not duplicate document commits, delivery effects, or History transitions.

Where a Request Result Delivery obligation exists independently of a document commit, restart recovery must reconcile it independently and must not assume that the document-commit record contains the complete evidence for that no-save result.

7.6 Undo and Redo Safety

Undo and Redo must follow the same applicable Document Core admission and Persistence commit boundaries as other canonical document mutations.

The domain inverse or replay behavior remains owned by the responsible engines. Command & History coordinates the operation and its History transition without taking ownership of engine-specific semantics.

The Undo or Redo cursor must move only after the corresponding inverse or replay operation has achieved its required authoritative acceptance and durable commit outcome, together with the applicable History acceptance requirements defined by the governing CH contract.

A rejected, failed, stale, or indeterminate inverse/replay operation must not advance the cursor as though it had succeeded.

An indeterminate outcome must be reconciled before another History transition that depends on it.

A new command after Undo must not discard the redo branch before the new command has been authoritatively accepted and durably committed, subject to the applicable approved redo-branch policy.

This subsection preserves the applicable CH-POL-10 and approved redo-branch policies; it does not define engine-specific inverse algorithms or independently settle any open redo-branch decision.

8. Batch Semantics and Partial Outcomes

8.1 Single-Document Restore

Restoration of one document must be atomic at the document-operation level.

The system must assess the applicable conflicts and baseline validity before committing the restored candidate.

A failed or rejected single-document restore must not leave an undocumented partially restored document state.

The durable outcome for that document must be all-or-nothing in accordance with the applicable Persistence contract.

8.2 Multi-Document Restore Batch

A user-initiated restore involving multiple documents must be treated as one user-facing batch boundary for preflight, conflict assessment, progress reporting, and outcome presentation.

The approved default user-facing outcome for one user-initiated backup/legacy restore batch is all-or-nothing, as established by CH-POL-12. DAC-07's independent per-candidate partial-success policy governs multi-document import; it must not be transferred to backup/legacy restore. The G5-CH-08 audit summary groups import and restore together and describes independent per-document outcomes, but it does not record a separate owner-approved amendment to CH-POL-12. Per-document operation identities and independent reconciliation do not change the restore batch's all-or-nothing user-facing default. Any explicitly permitted partial restore outcome must be reported with the actual result for each affected document.

This statement does not independently redefine the precise meaning of all-or-nothing under CH-POL-12. The governing policy and applicable G5/Persistence contracts must establish whether it means preflight rejection before any commit, coordinated commit, a recoverable batch outcome, or another explicitly approved behavior.

The batch boundary must not be misrepresented as proof that a concrete global atomic transaction across all documents or independent stores has been designed or implemented.

The technical means of satisfying the approved batch outcome remains subject to the applicable G5 and Persistence contract.

Each document restoration within the batch must have its own independently identifiable durable operation and outcome so that its status can be reconciled accurately.

Each constituent document operation must retain its own applicable:

- Candidate ID.

- Operation ID.

- Core admission result and evidence.

- Persistence commit outcome.

- Request Result Delivery obligation, where applicable.

- History Publication obligation, where applicable.

- Final queryable and recoverable status.

A batch correlation identity may group these operations for user-facing reporting where the applicable contract requires it. It must not replace or be confused with the independent document-operation identities.

A partial outcome is permitted only where an applicable approved restore contract explicitly allows it.

In that case, the system must report the partial result explicitly, with the actual outcome for every affected document.

Partial completion must never be silent or presented as global success.

The system must not assume that per-document operation identities alone authorize partial-success semantics.

Completed document operations must not be committed again merely because another item in the batch failed or the batch workflow was interrupted.

The batch workflow must preserve sufficient progress and outcome information to support accurate recovery and resumption without duplicating completed operations.

Where the approved all-or-nothing user-facing outcome cannot be achieved after some constituent document operations have already committed, the system must not conceal the resulting condition or claim that a global rollback has occurred.

The applicable approved batch and recovery contract must determine the permitted resolution and reporting behavior. This document does not invent a compensating transaction or rollback protocol.

No silent partial restoration is permitted.

8.3 Import Distinction

Multi-document import must not be conflated with restoration of one document or with a multi-document restore batch.

Where the applicable Document Admission Contract defines independent per-candidate processing and partial-success accounting for import, those semantics must remain distinct from restore semantics.

Import and restore may share underlying admission or persistence obligations without thereby acquiring identical batch boundaries, identity rules, or outcome semantics.

The partial-success policy for import must not be transferred to restore merely because both workflows process multiple candidates.

8.4 Outcome Reporting

The system must report the actual durable outcome.

It must not represent a partially completed multi-document workflow as globally successful when some document operations did not commit.

Likewise, a failed or rejected candidate must not be represented as a durable document change.

The reported outcome must distinguish completed document operations from pending, retryable, rejected, conflicting, blocked, or indeterminate items.

Where an approved contract permits a partial batch result, the reported outcome must identify each committed, non-committed, rejected, blocked, retryable, or indeterminate item accurately.

A batch-level status must not overwrite or obscure the authoritative status of an individual document operation.

The batch's progress and outcome accounting must reconcile with the actual constituent operation results. A batch must not be reported as fully completed while any required item remains unresolved or has not achieved the approved outcome.

8.5 Atomicity Scope

The all-or-nothing requirement for an individual durable document operation must not be misinterpreted as an approved global transaction spanning multiple documents or independent stores.

The approved default user-facing all-or-nothing restore-batch outcome must likewise not be used to claim that a concrete cross-document transaction protocol or physical cross-store atomicity mechanism has already been approved.

Any broader technical atomicity guarantee or explicitly permitted partial restore outcome requires its applicable approved contract.

9. Verification Scenarios

The following scenarios define behavioral verification obligations. They do not, by themselves, establish that the relevant implementation or production evidence already exists.

Each scenario must be evaluated against the applicable approved contract.

Where a scenario depends on a deferred implementation decision, its expected result must remain a verification obligation rather than being treated as approval of that implementation decision.

Behavioral scenarios must be distinguished from architectural constraints that require static analysis, contract inspection, ownership review, or implementation evidence. A scenario listed here is not evidence that a test has been implemented, executed, or passed.

9.1 Baseline and Conflict Verification

- Restore against an unchanged valid baseline.

- Restore after a durable target revision change.

- Restore after a concurrent accepted change.

- Detect a conflict before committing the affected candidate.

- Require a new baseline after revision conflict.

- Reject silent rebasing of an old candidate.

- Verify that an unchanged baseline does not produce a false conflict.

- Verify that a baseline is tied to the correct target document identity and generation.

- Verify that baseline validity is checked against authoritative revision evidence.

- Verify that a Core-accepted but not durably committed candidate is considered when assessing a concurrent restore.

- Verify that a restore cannot silently bypass or overwrite a newer accepted candidate.

- Verify that an unresolved commit on the target document is reconciled before a conflicting restore decision depends on its outcome.

- Verify that an expected-base-revision mismatch invalidates the baseline rather than being treated as a warning.

- Verify that an old-generation receipt or operation context is rejected after deletion and recreation of the document record.

- Verify that a new-document creation candidate is rejected or conflicted if another operation creates the same target record before its authoritative commit boundary.

- Verify that the absence of a previous durable revision is represented explicitly rather than fabricated as a revision value.

- Verify that session termination alone does not invalidate or validate a baseline unless the applicable session-consistency rule has been formally approved.

- Verify that reopening a document does not make an invalidated candidate or stale receipt valid again.

9.2 Candidate and Admission Verification

- Candidate immutability after preparation.

- Candidate replacement requires a new Candidate ID.

- Core admission binds the exact candidate fingerprint.

- Core admission binds the expected base DocumentRevision or explicit no-base creation context.

- Core admission binds the correct document identity and generation.

- Core admission binds applicable schema, validator, and policy versions.

- Receipt integrity verification.

- Receipt consumption occurs only upon confirmed successful durable commit.

- Rejection of receipt reuse with a different candidate.

- Rejection of receipt reuse with a different baseline.

- Rejection of receipt reuse with a different document identity or generation.

- A candidate rejected by Core is not treated as accepted because engine-level validation succeeded.

- An asset-prepared candidate is not treated as Core-accepted solely because E6 verification succeeded.

- Core admission receipt includes decision identity, issuing authority, candidate/snapshot identity, validator-attestation references, decision timestamp, and applicable trace or correlation metadata, where required by the governing contract.

- The receipt binds the canonicalization identifier/version (exam-document-c14n-v1) together with the canonical candidate fingerprint, and Persistence verifies both against the exact canonical bytes/content at Commit.

- A producer cannot construct or alter a valid Core admission receipt through the supported application contracts.

- A new-document candidate does not invent a previous durable base revision.

- Persistence rejects an admission receipt whose applicable context no longer matches the authoritative commit context.

- A candidate whose admission context has been invalidated by revision conflict cannot be used as an accepted candidate for a later commit.

- A candidate accepted before a conflicting change is not treated as durably persisted merely because Core acceptance succeeded.

- The fingerprint and its verification follow the versioned canonicalization design approved by DAC without introducing an unapproved algorithm or version.

9.3 Operation Identity and Persistence Verification

- The first successful creation establishes a fresh generationId and DocumentRevision sequence 1.

- Each subsequent successful replacement advances the sequence by exactly one within the same generation.

- Delete/recreate establishes a fresh generationId and starts its sequence at 1.

- Concurrent creation cannot establish multiple records or generations for the same previously absent Document ID.

- Operation ID remains stable across eligible retries of the same logical document operation.

- Candidate ID remains stable when retrying the same immutable candidate under a still-valid context.

- A newly prepared or changed candidate requiring fresh Core admission begins a new logical document operation and receives a new Candidate ID and a new Operation ID.

- Operation IDs and Candidate IDs satisfy the applicable approved opacity and identifier-strength requirements.

- Request Result Delivery and History Publication use distinct delivery identities.

- Delivery identities remain stable across retries of their respective obligations.

- Delivery identities are not incorrectly subjected to an unsupported entropy requirement.

- Persistence commits the exact Core-admitted candidate.

- Persistence rejects a candidate whose fingerprint differs from the admitted fingerprint.

- Persistence rejects a stale expected base revision.

- Base-revision comparison and document write are protected by one atomic persistence boundary.

- Durable document state and its new DocumentRevision are committed together.

- Required durable asset-reference and asset-catalog state is committed consistently with the document state.

- Required durable delivery intents are preserved for a committed operation, where required by the applicable contracts.

- A missing operation record alone is not interpreted as proof of non-commit.

- NOT_COMMITTED is reported only when authoritative evidence establishes non-commit.

- COMMIT_INDETERMINATE triggers reconciliation rather than an immediate retry.

- A storage failure without sufficient evidence of non-commit remains COMMIT_INDETERMINATE.

- A definitively NOT_COMMITTED attempt does not leave its admission receipt consumed as though the commit succeeded.

- A valid retry after NOT_COMMITTED retains the same Operation ID, Candidate ID, and still-valid unconsumed receipt.

- A successful commit consumes the applicable receipt as part of the confirmed durable outcome.

- Reusing the same Operation ID with a different Candidate ID is rejected.

- A proven COMMITTED operation returns its original result and DocumentRevision after later document writes without repeating the mutation.

- A BLOCKED attempt resumes only with the unchanged candidate and identities while its admission context remains valid.

- A REJECTED attempt does not proceed to Persistence or reuse its attempt identities for a different candidate.

- A new candidate created after revision conflict cannot be committed under the previous Operation ID.

- The no-base creation condition is checked authoritatively at the persistence boundary.

- A concurrent creation prevents a stale no-base candidate from committing as though the target were still absent.

- An interrupted commit does not cause receipt consumption to be inferred from request initiation alone.

- The successful commit outcome preserves all required delivery intents without conflating their later delivery states.

- COMMIT_INDETERMINATE is represented as an unresolved reconciliation state rather than as a confirmed durable commit outcome.

- Reconciliation of an indeterminate attempt returns the original committed result if the commit succeeded, without repeating the mutation.

- Reconciliation of an indeterminate attempt establishes NOT_COMMITTED only when authoritative evidence proves that the commit did not occur.

- An operation-status record that is incomplete or lacks authoritative coverage does not establish non-commit.

9.4 Revision Conflict and No-Save Outcome Verification

- Revision conflict prevents the stale candidate from being committed.

- Revision conflict requires a new baseline.

- Revision conflict requires a new candidate.

- Revision conflict requires a new Candidate ID, a new Operation ID for a new logical document operation, and fresh Core admission evidence.

- The previous receipt cannot be reused against the new baseline.

- A higher-level user-request or batch correlation identity may remain associated with the workflow only where an applicable approved contract requires it.

- A separately initiated logical document operation receives its own Operation ID; a separate request-correlation identity is not mandatory unless an applicable approved contract requires it.

- Core rejection produces no durable document change.

- Revision conflict produces no durable document change.

- Final no-save outcomes use Request Result Delivery only.

- Final no-save outcomes do not create History Publication for an uncommitted document state.

- No-save outcome evidence remains recoverable after process interruption.

- The Request Result Delivery identity for a no-save outcome remains stable across retries.

- No-save delivery recovery does not depend on an assumed document-commit transaction.

- NOT_COMMITTED remains queryable and retryable while its retry conditions remain valid.

- Final outcome reporting does not occur while the commit remains indeterminate.

- A definitive non-commit determination requires sufficient authoritative evidence.

- A retry after a valid NOT_COMMITTED result does not silently change the original candidate or attempt identities.

- A retry after a revision conflict uses the newly prepared candidate, new attempt identities, and new admission evidence.

- No failed candidate is represented as a saved document state.

- BLOCKED is not represented as a final rejection or a durable no-save result.

- A final no-save outcome is not acknowledged while the commit outcome remains indeterminate.

- An old Operation ID cannot be reused with the new candidate created after revision conflict.

- A final no-save result creates a durable Request Result Delivery obligation.

- A no-save result is not considered delivered merely because it was generated or sent.

- Receiver acceptance of a no-save result is durable before its acknowledgement is issued.

- Sender acknowledgement is durably recorded before the no-save delivery obligation is completed.

- Repeated delivery of the same no-save result does not duplicate its authoritative or user-visible effect.

- Loss of a no-save delivery acknowledgement does not erase the durable result obligation.

- Recovery of a no-save result does not require or invent a document revision.

- A retryable NOT_COMMITTED result is not prematurely acknowledged as a final user-facing failure.

- The final no-save delivery identity remains distinct from any History Publication identity.

- A no-save delivery obligation remains recoverable even when no document commit or History Publication exists.

- A final no-save outcome is not produced from an unresolved commit outcome.

9.5 Asset Lifecycle Verification

- Required assets are durably staged and verified by E6 before candidate acceptance.

- Asset bytes are verified.

- Asset metadata is verified.

- Asset integrity is verified.

- Required asset references are resolved.

- Missing required assets reject or block admission according to the applicable contract.

- Required asset bytes satisfy the applicable durability and resolvability requirements before the document commit is confirmed.

- Durable asset-reference and asset-catalog state are committed consistently with the document state.

- Asset finalization occurs only after authoritative confirmation of the durable document outcome, as required by E6.

- Compensation occurs only after definitive non-commit and confirmation that no valid retry or dependency requires the assets.

- No cleanup occurs while commit outcome remains indeterminate.

- Cleanup preserves assets referenced by accepted documents.

- Cleanup preserves assets required by retained history states or other valid references.

- Retryable or unresolved operations prevent premature asset cleanup where they still depend on the assets.

- Recovery reconciles outstanding asset obligations using authoritative operation evidence.

- A committed document whose E6 finalization remains incomplete is not committed again merely to retry finalization.

- E6 finalization can be recovered using the applicable Operation ID and authoritative commit evidence.

- Independent-copy asset sharing or cloning follows E6's approved identity and lifecycle contract.

- A collision involving the same AssetId and different bytes cannot overwrite or silently replace the existing asset.

- Same-ID/same-content reuse is idempotent only where E6's approved registry policy permits it.

- An ambiguous AssetId-to-content mapping is not treated as proven equivalence.

- A required asset cannot become unavailable between successful E6 verification and the durable document commit.

- Persistence does not commit a document state whose required asset-reference or catalog state is inconsistent.

- Asset cleanup does not remove resources required by an unresolved delivery or retained state.

- Asset recovery distinguishes a definitively uncommitted operation from a committed operation with incomplete E6 finalization.

- The approved high-level order distinguishes pre-commit availability from post-commit finalization: E6 durably stages and verifies required bytes and promotes/registers them into resolvable managed storage before Core admission/document Commit; Persistence commits the accepted document and required durable document-to-asset reference/catalog state; after confirmed Commit, E6 finalizes the operation by its Operation ID. Physical staging/promotion, registry and cross-store recovery mechanisms remain open.

9.6 Command & History Verification

- History Publication does not publish a candidate that has not satisfied the applicable authoritative document-state requirements.

- Every successful durable document Commit covered by the approved CH policy creates both distinct durable obligations atomically: Request Result Delivery and History Publication; final no-save outcomes create Request Result Delivery only.

- History Publication uses the exact committed DocumentRevision and follows per-document DocumentRevision order.

- History Publication uses its stable delivery identity across retries.

- Repeated delivery is idempotent at the receiver.

- Receiver-side History acceptance and its effect are durable before acknowledgement.

- Sender-side acknowledgement is durably recorded before completion or cursor advancement.

- History transitions are accepted in per-document durable DocumentRevision order.

- While History Publication is pending in the originating live session, new mutations to the affected document remain suspended until ordered History acceptance and durable acknowledgement are complete.

- Restore remains suspended while the originating live-session History Publication barrier is active.

- Undo/Redo remains suspended while the originating live-session History Publication barrier is active.

- Reads remain available against the committed document state while the originating live-session History Publication barrier is active.

- After restart, outstanding durable obligations are reconciled before a new editable session is enabled; once reconciliation settles, the new session begins with an empty session-scoped Undo/Redo stack.

- A missing acknowledgement does not imply successful publication.

- A repeated acknowledgement does not advance History incorrectly.

- An acknowledgement for a later revision does not allow the cursor to skip an earlier unacknowledged revision.

- The History cursor represents the highest contiguous sequence of revisions whose required receiver acknowledgements have been durably recorded.

- A failed no-save operation does not create a History Publication for an uncommitted document state.

- Request Result Delivery and History Publication are recovered as separate obligations.

- A new session does not reuse the previous session's in-memory Undo/Redo stack as durable History.

- In the originating live session, normal mutations do not resume until the pending History Publication has been accepted in order and its acknowledgement has been durably recorded; after restart, outstanding obligations are reconciled before a new editable session begins.

- Delivery retry does not repeat the document Commit.

- An acknowledgement persisted before interruption but not yet reflected in the cursor is recovered idempotently without skipping a revision gap.

- A receiver that accepted a delivery but whose acknowledgement was lost safely handles replay of the same Delivery ID without duplicating the History effect.

- Undo/Redo cursor movement occurs only after the corresponding inverse/replay has achieved its required authoritative outcome and applicable History acceptance.

- A Request Result Delivery acknowledgement does not complete or advance History Publication.

- A History Publication acknowledgement does not complete Request Result Delivery.

- The sender does not mark a delivery complete before durably recording its receiver acknowledgement.

- Receiver acceptance without a returned acknowledgement is recovered without duplicate History effects.

- Sender acknowledgement persistence followed by interruption before cursor advancement is recovered without losing the acknowledgement.

- A later revision acknowledgement cannot advance the cursor over a missing earlier revision.

- After restart, no new editable session or dependent mutation is enabled until outstanding durable obligations have been reconciled.

- An indeterminate document commit is reconciled before a dependent History transition is treated as committed.

- The terminology of Core acceptance, durable document commitment, and History commitment is consistent across the governing contracts.

9.7 Restore and Batch Verification

- A single-document restore is assessed against its valid target baseline.

- Conflict assessment occurs before committing the restore.

- A single-document restore has an all-or-nothing durable outcome.

- A failed single-document restore does not leave an undocumented partial document state.

- A multi-document restore batch reports each document operation's actual outcome.

- The default user-facing multi-document restore outcome follows the approved all-or-nothing policy.

- The precise all-or-nothing semantics are consistent with CH-POL-12 and the applicable G5/Persistence contract.

- A partial restore outcome is allowed only where an approved restore contract explicitly permits it.

- Any permitted partial outcome is explicitly reported with per-document results.

- Partial success is not concealed by a global success result.

- Completed document operations are not committed again when another batch item fails or the workflow resumes.

- Multi-document import follows its separate admission and partial-success semantics.

- Independent import candidates are not incorrectly treated as one restore transaction.

- Actual durable outcomes are reported accurately.

- No global multi-document transaction is assumed without an approved contract.

- A failure in one document operation does not silently leave an undocumented partial outcome for that document.

- A completed restore advances the target document's durable revision.

- Historical revision numbers are not reused.

- The source document's identity is not substituted for the target document identity.

- Independent-copy destination identities follow their respective ownership contracts.

- Asset identity mapping follows E6's policy.

- Provenance does not replace authoritative identity or revision evidence.

- A resumed batch does not duplicate an already completed durable document operation.

- Per-document operation identities are not interpreted as independent authorization for partial-success batch semantics.

- Each constituent document operation has its own Candidate ID and Operation ID.

- A batch correlation identity does not replace the individual document-operation identities.

- A batch with an unresolved constituent operation is not reported as fully completed.

- Batch progress accounting reconciles with the actual outcomes of its constituent document operations.

- An interrupted batch resumes without repeating completed durable operations.

- The default all-or-nothing user-facing policy is not silently replaced by import-style partial-success behavior.

- Where an approved partial restore outcome applies, every affected document's result is explicitly reported.

- A batch failure after one or more constituent document operations have already committed does not cause the system to claim that those commits were rolled back without authoritative evidence.

- The system does not invent a compensating transaction to conceal a partially committed batch.

- A completed item remains independently queryable after another item fails.

- A batch-level status does not overwrite the authoritative outcome of an individual document operation.

- DAC-07 multi-document import partial-success rules are not transferred to backup/legacy restore; restore follows CH-POL-12's all-or-nothing user-facing default unless an applicable approved restore contract explicitly permits a partial outcome.
- The batch outcome is not described as globally atomic unless an approved contract and implementation evidence establish that guarantee.

9.8 Independent Copy and Relationship Verification

- Independent copy creates a new destination Document ID.

- Destination-owned identities are remapped according to their owning subsystem contracts.

- Source-owned identities are not incorrectly treated as destination-owned identities.

- Internal relationships remain valid after mapping.

- No dangling references remain.

- No duplicate destination-owned identities are introduced.

- Required assets remain resolvable.

- Asset sharing or cloning follows E6's approved policy.

- AssetId mapping is not assumed to require unconditional cloning or remapping.

- Provenance identifies the source document where applicable.

- Provenance identifies the applicable logical document operation by its Operation ID.

- Provenance retains the applicable origin or source kind and operation timestamp.

- Mapping and compatibility versions are retained.

- Grade and mark allocations remain associated with their owning Question or Part.

- Duplicate Question/document operations copy mark allocations as initial assessment-design values; import into an existing document preserves marks only when source-owner mapping is unambiguous and otherwise preserves source values for review without guessing. The mark value itself is not a separate identity; the approved default is a typed integer mark owned by its Question or Part, with no separate Grade Record entity/ID by default (any later E7/owner-approved separate entity must have its own identity and exactly one Question-or-Part owner). For Recover as an Independent Copy in a same-Document-ID conflict, grade/mark value handling remains open where DIR leaves that specific path unresolved.

- A failed identity or relationship resolution rejects the operation unless an approved alternative explicitly permits otherwise.

- A same-Document-ID conflict is resolved only by an explicit choice between Replace Existing and Recover as an Independent Copy; silent overwrite, silent merge, and creation of a second record with the same Document ID are prohibited.

- Page placements and visual fragments are not substituted for semantic Question or Part identity.

- A copy does not accidentally preserve source-owned identities as destination-owned identities where the applicable contract requires remapping.

- A destination copy does not inherit the source document's authoritative DocumentRevision or generation as its own.

- The identity mapping is complete before the destination candidate is committed.

- Asset sharing or cloning does not create invalid cross-document ownership aliases.

- A selected Replace Existing outcome preserves the destination Document ID according to the approved DIR identity contract; the detailed operation mechanism remains subject to its applicable contract.

- Recover as an Independent Copy creates a new destination Document ID and does not overwrite or merge into the existing same-ID record.

9.9 PDF, Print, and Preview Snapshot Verification

- PDF and Print consume one exact, stable snapshot eligible under the applicable output contract.

- Output generation does not mix data from different candidate or document revisions.

- Layout, projections, and resources are derived from the same exact snapshot used by the output.

- Export/print uses the latest stable Core-accepted in-memory candidate, including unsaved edits, as its source snapshot; this does not imply that the candidate has been durably committed.

- Such an accepted but unsaved candidate is not misrepresented as durably saved.

- An unaccepted candidate is not treated as an accepted output snapshot.

- A revision change during output generation does not cause mixed-snapshot output.

- Required assets and resources correspond to the same snapshot.

- Output generation does not implicitly save the candidate or create a History transition.

- Output generation during COMMIT_INDETERMINATE does not assume either commit success or non-commit without authoritative reconciliation.

- Output verification preserves the distinction between accepted state and durable persistence state.

- A candidate invalidated by revision conflict is not used as a valid accepted output snapshot.

- Where applicable, preview output follows the same stable-snapshot and admission requirements.

- A later accepted or durable change does not alter an output generation already bound to a different stable snapshot.

- Output generation does not treat Core acceptance as proof of durable document commitment.

- An output operation does not create an implicit Request Result Delivery or History Publication obligation for a document mutation that did not occur.

9.10 Recovery and Failure Verification

The expected recovery outcome for the first two pre-commit restart scenarios remains an explicit open contract decision. The governing sources do not establish whether a prepared candidate (before admission) or a Core-admitted candidate and receipt (before durable commit) must be discarded, resumed, or re-admitted after process restart. Do not infer that in-memory candidate or receipt state survives restart, that a receipt remains valid after restart, or that restart alone proves COMMIT_INDETERMINATE. The recovery contract must define the applicable disposition and authoritative commit-status check before the implementation can claim a deterministic outcome.

- Restart after candidate preparation but before admission.

- Restart after Core admission but before durable commit.

- Restart after durable commit but before Request Result Delivery.

- Restart after durable commit but before History Publication acknowledgement.

- Recovery distinguishes definitive non-commit from indeterminate commit.

- Recovery does not infer non-commit solely from a missing record.

- Recovery preserves stable delivery identities.

- Recovery does not duplicate durable document revisions.

- Recovery does not publish History for a non-committed document state.

- Restart after durable commit but before E6 finalization.

- Recovery finalizes or reconciles the outstanding E6 obligation without repeating the document commit.

- Restart during compensation after definitive non-commit.

- Recovery does not clean up assets still required by a valid retry or retained reference.

- Recovery handles duplicate or delayed delivery acknowledgements idempotently.

- Recovery preserves the highest-contiguous-acknowledged History cursor ordering and never skips an earlier unacknowledged revision.

- Recovery reconciles outstanding History Publication and other durable delivery obligations before establishing a new editable session; the new session begins with an empty session-scoped Undo/Redo stack.

- Recovery of a multi-document restore batch does not recommit completed document operations.

- Restore is not allowed to proceed on an unresolved COMMIT_INDETERMINATE operation affecting the same target document without first reconciling the relevant outcome.

- Recovery after acknowledgement persistence but before cursor advancement reconstructs the correct contiguous cursor without duplicating the receiver effect.

- Recovery after deletion and recreation rejects receipts and operation contexts from the previous document generation.

- Repeated recovery interruptions converge without duplicate Commit, lost delivery obligations, cursor regression, or false success.

- Recovery after receiver acceptance but before sender acknowledgement persistence safely replays the same delivery obligation.

- Recovery after sender acknowledgement persistence but before delivery completion marking does not repeat the receiver effect.

- Recovery of a final no-save outcome does not require a successful document commit.

- Recovery preserves the stable Request Result Delivery identity of a final no-save result.

- Recovery does not acknowledge a final no-save result while its related commit outcome remains indeterminate.

- Recovery distinguishes a retryable NOT_COMMITTED attempt from a final no-save outcome.

- Recovery of a no-save delivery obligation remains possible when no document revision or History Publication exists.

- Recovery does not confuse the Request Result Delivery acknowledgement with the History Publication acknowledgement.

- Recovery after a committed document with incomplete asset finalization does not repeat the document commit.

- Recovery after an interruption during a multi-document batch preserves the actual result of each constituent document operation.

- Repeated batch recovery does not silently convert the approved all-or-nothing user-facing outcome into partial-success reporting.

- Recovery of a creation operation does not accept an old no-base context after another operation has created the target record.

- Recovery preserves the distinction between an accepted in-memory candidate and a durably committed revision.

- Recovery does not treat COMMIT_INDETERMINATE as a confirmed durable outcome.

- Recovery does not classify an operation as NOT_COMMITTED without authoritative evidence.

- Recovery of an indeterminate operation returns the original committed result if the original commit succeeded.

- Recovery of an indeterminate operation does not duplicate a successful document commit.

- Recovery of a confirmed non-commit preserves retry eligibility only while the original candidate and admission context remain valid.

9.11 Concurrent Execution Verification

- Two restore operations prepared against the same baseline cannot both commit as though neither changed the target.

- A restore competing with a concurrent edit cannot bypass the authoritative baseline and persistence checks.

- A restore competing with another restore cannot produce an invalid or silently overwritten durable state.

- An asynchronous interleaving within one isolate between baseline assessment and commit cannot bypass the atomic persistence boundary.

- Where independent isolates or execution contexts are used, concurrent operations across those contexts cannot bypass authoritative consistency checks.

- A context-local in-memory guard is not treated as sufficient protection against operations executing independently in other contexts.

- A newer accepted candidate or unresolved operation cannot be bypassed by an older restore candidate.

- Concurrent operations cannot cause an older candidate to commit after its baseline has been invalidated by a newer accepted or committed state.

- A concurrent creation cannot allow two candidates to commit against the same previously absent target record.

- A concurrent deletion and recreation cannot cause an old-generation receipt to be accepted against the new generation.

- Concurrent delivery retries cannot apply the same History effect more than once.

- Concurrent acknowledgements cannot advance the History cursor beyond the highest contiguous sequence whose required receiver acknowledgements have been durably recorded.

- Concurrent Request Result Delivery and History Publication recovery cannot cause one obligation to be mistaken for the other.

- Concurrent asset finalization and compensation cannot remove an asset required by a committed or retryable operation.

- A concurrent document mutation cannot change the snapshot being consumed by an in-progress output operation.

- A commit attempt cannot rely solely on an earlier baseline check if the authoritative state changes before the commit boundary.

- Concurrent retries of the same Operation ID cannot produce duplicate durable mutations.

- Concurrent use of the same Operation ID with different candidates is rejected.

- Concurrent recovery cannot consume the same admission receipt for conflicting candidates.

- Concurrent creation and restore operations cannot bypass the authoritative no-base condition.

9.12 Architectural Boundary Verification

- Every production document-writing path passes through the applicable Document Core admission boundary.

- A raw-save or alternate producer path cannot commit a document state without valid Core-issued admission evidence.

- Persistence rejects a producer assertion that substitutes for the required Core admission receipt.

- Engine-level validation alone cannot establish complete-candidate acceptance.

- E6 asset verification alone cannot establish complete-candidate acceptance.

- Application-level coordination does not assume ownership of Core admission decisions.

- Application-level coordination does not assume ownership of E6 asset identity or lifecycle semantics.

- Command & History coordinates operation and History lifecycle without taking ownership of engine-specific domain semantics.

- Persistence owns the applicable durable commit mechanisms without taking ownership of Core admission policy.

- E6 owns asset identity and lifecycle semantics without independently accepting the complete document candidate.

- The responsible engines retain ownership of the correctness of their respective domain data.

- No scenario or implementation evidence is represented as proof of production conformance unless the applicable verification has actually been performed and recorded.

- The distinction between Core acceptance, durable document commitment, History Publication, and delivery acknowledgement is maintained in the applicable contracts and implementation.

- An implementation does not treat COMMIT_INDETERMINATE as a confirmed durable commit or confirmed non-commit.

- The actual ownership and recovery boundaries for asset promotion, durable catalog state, and finalization are consistent with the approved E6 and Persistence contracts.

- The all-or-nothing semantics for multi-document restore are consistent with the approved CH-POL-12 and G5/Persistence contracts.

10. Architectural Status and Approval Boundaries

This document consolidates behavioral requirements and verification scenarios for restore conflicts and concurrent changes.

It does not independently:

- Approve a concrete Persistence transaction protocol.

- Establish a distributed or cross-store atomicity mechanism.

- Finalize Core receipt schemas or interfaces beyond the requirements already approved by DAC.

- Select or approve a canonicalization algorithm, fingerprint algorithm, or version not already approved by DAC.

- Finalize operation-ledger storage or reconciliation implementation.

- Approve the physical E6 staging/promotion, compensation, finalization, or crash-recovery mechanisms. The approved high-level lifecycle order is binding: E6 durably stages and verifies required bytes and promotes/registers them into resolvable managed storage before Core admission/document Commit; Persistence commits the accepted document plus required durable document-to-asset reference/catalog state; E6 finalizes the operation only after confirmed Commit. This distinguishes pre-commit promotion/registration from post-commit finalization without selecting their physical mechanisms.

- Reopen or redefine the approved same-Document-ID conflict outcomes. The permitted outcomes are already settled as an explicit choice between Replace Existing and Recover as an Independent Copy; no universal default is established.

- Reopen the approved duplicate Question/document and import-into-existing-document mark rules. Those rules are settled by DIR; only the mark-value handling for Recover as an Independent Copy in a same-Document-ID conflict remains open where DIR leaves it unresolved.

- Approve import, restore, copy, or identity-remapping implementation details beyond established contracts.

- Establish implementation completion or production conformance.

- Authorize work that remains deferred or not started in V4.9.2 or the comprehensive audit register.

- Reopen or redefine the approved Command & History trigger for History Publication, per-document DocumentRevision ordering, contiguous acknowledged cursor, originating-live-session mutation/Undo/Redo barrier, or restart/new-session History behavior. These behavioral policies are settled; their technical mechanisms and executable proof remain open.

- Establish a concrete storage mechanism for independently recoverable no-save Request Result Delivery obligations.

- Establish the pre-commit restart recovery disposition for a prepared candidate or Core admission receipt: discard, resume, or re-admit. This remains open until an owner-approved recovery contract defines it.

- Approve or imply a global cross-document transaction or compensating rollback mechanism for multi-document restore batches. The approved user-facing all-or-nothing default remains binding; any broader technical atomicity or compensation guarantee requires a separate approved contract and evidence.

The requirements concerning durable asset-reference and catalog state define the required persistence outcome; they do not authorize a physical cross-store transaction design.

The requirements concerning accepted but unsaved candidates define the necessary consistency behavior; they do not independently establish a new durable revision model or a specific synchronization primitive.

The requirements concerning multi-document restore implement the approved CH-POL-12 default user-facing all-or-nothing outcome; any permitted partial outcome must be explicitly reported with per-document results. They do not approve global atomicity across the batch or a compensating rollback mechanism.

The requirements concerning final no-save outcomes establish the need for durable, independently recoverable Request Result Delivery obligations. They do not prescribe the physical storage location or implementation mechanism for those obligations.

The requirements concerning operation identity preserve the distinction between a higher-level user-initiated workflow or batch, each logical document operation, its immutable candidate, and its independent delivery obligations. A higher-level request or batch correlation identity remains optional unless required by an applicable approved contract. These requirements do not establish additional mandatory identity types beyond those required by the governing contracts.

The requirements concerning COMMIT_INDETERMINATE establish a reconciliation obligation. They do not create a third confirmed durable document outcome or authorize retry before the original operation's outcome has been established.

The requirements concerning asset availability and lifecycle establish the necessary integrity and recovery outcomes and the approved high-level ordering of pre-commit durable availability/promotion and post-commit finalization. They do not independently select the concrete mechanisms for staging, promotion, finalization, compensation, or cross-store recovery.

The requirements concerning History Publication and mutation coordination implement the behavioral policies already approved by the applicable CH contracts: the successful durable Commit trigger, per-document DocumentRevision ordering, contiguous acknowledged cursor, originating-live-session mutation/Undo/Redo barrier, and restart reconciliation followed by a new empty session History stack. Their concrete mechanisms and executable proof remain open. The separate pre-commit restart disposition for prepared or admitted in-memory candidate state remains an explicit open decision as stated above.

Open technical obligations must remain open until their applicable contracts, implementation decisions, and verification evidence have been reviewed and approved through the governing architectural process.

11. Additional Architectural Boundary Requirement — Data Access Contracts

Data access must use the appropriate inward-defined contracts. Application workflows and protected operations must use their required Application-facing contracts. A ViewModel may invoke a read-only Repository contract directly only for a simple query that satisfies the narrow exception defined in §2.2 and the ownership and consumption controls in §2.5.4. Feature code must never access Infrastructure implementations or database details directly.


12. Additional Architectural Boundary Requirement — E2 Text Measurement Implementation Boundary

E2 retains architectural ownership of text shaping policy, text measurement semantics, layout constraints, and the meaning of the resulting text-layout data.

E2's canonical text models, domain rules, and inward-facing contracts must remain independent of Flutter-specific types and APIs.

Flutter-dependent text measurement mechanisms, including TextPainter, may be used as replaceable technical implementations behind an E2-owned text-layout contract. Their concrete adapters must reside outside the Domain layer, with Infrastructure providing the technical implementation and the Composition Root responsible for dependency construction and wiring.

No Flutter-specific types, objects, or lifecycle requirements may leak into E2's canonical text model or inward-facing contracts. The adapter must translate framework-specific inputs and outputs into the technology-neutral types and declared measurement units required by E2, and must manage the lifecycle and disposal of framework-owned resources internally.

The use of Flutter's text-layout implementation does not transfer text-domain ownership to Infrastructure, nor does it establish PDF shaping or output fidelity. PDF & Print must continue to consume the canonical text semantics through its own output implementation and remain subject to the approved Flutter/PDF comparison requirements.

13. Additional Architectural Boundary Requirement — Legacy Document Compatibility and Versioned Migration

Legacy document compatibility and migration must preserve the meaning, identity, and integrity of existing user data. Compatibility must not rely on silent reinterpretation, unverified defaults, or destructive conversion.

Version-domain separation

Each version identifier must belong to one explicitly defined version domain and have a clearly assigned authority and compatibility meaning. These domains may include:

- Database schema version.
- Canonical document schema version.
- Engine-owned or typed-payload schema version.
- Backup or import container format version.
- Canonicalization or serialization-contract version, where applicable.

A version identifier from one domain must not be treated as the version identifier of another domain. A database migration does not, by itself, constitute a document-schema migration, and a document-schema migration does not, by itself, constitute a database migration.

Supported legacy versions and compatibility

The supported historical document versions and their compatibility requirements must be explicitly identified using verified source evidence and representative historical data.

No historical version may be declared supported, and no migration path may be approved for it, until authentic, provenance-backed historical samples for each applicable source form have been inventoried, and the responsible domain and payload owners have provided the applicable compatibility declarations.

For each supported legacy version, the applicable compatibility or migration path must be defined before that version is treated as safely convertible to the canonical document representation.

The absence of a known migration path must not be interpreted as permission to load, rewrite, or normalize the document using current-schema assumptions.

Compatibility handling must distinguish, as applicable, between:

- A supported document that can be read without migration.
- A supported document that requires an explicit versioned migration.
- A document containing unsupported or unrecognized data requiring a defined compatibility decision.
- An unsupported historical version for which safe conversion has not been established.
- An unknown future version that must not be interpreted as an older supported version.

Migration ownership and semantic preservation

Persistence owns the technical detection and execution of database-schema migrations and the technical handling of the outer backup-container format, including its version detection and version-specific technical processing, within its established ownership. It must not determine document-schema compatibility or interpret or migrate engine-owned payload semantics.

Document Core owns the document-envelope compatibility boundary, including the definition of document-schema compatibility requirements and the governance of document-level migration rules and adapter responsibilities. The exact historical document-version support boundary must be explicitly approved by the project owner, based on verified historical evidence and the applicable compatibility declarations from the responsible domain and payload owners. Document Core retains sole authority over final document-level integrity evaluation and acceptance of the resulting candidate document state. This responsibility does not prescribe a physical document representation or a specific migration mechanism.

Each responsible engine retains ownership of the semantic interpretation, compatibility declarations, and migration rules for its own domain data and payloads. Where an engine-owned payload requires migration, that engine owns the corresponding semantic adapter and conversion rules. Persistence must not independently invent or redefine engine-owned semantics when transforming legacy data.

Successful decoding, technical extraction, or migration does not, by itself, constitute document acceptance.

Application-level workflows must use the required application contracts and preserve these ownership boundaries. No migration mechanism may create a competing document-acceptance authority.

Non-destructive migration and source preservation

A migration must preserve the original source data until the resulting representation has passed the applicable validation and acceptance requirements and the required recovery safeguards are established.

Legacy values, identities, relationships, and domain meaning must not be discarded, reassigned, or silently normalized merely to fit a newer representation.

Where a legacy representation is ambiguous, incomplete, or cannot be mapped without changing its meaning, the ambiguity must be surfaced for an explicit compatibility decision. The system must not fabricate a canonical value or silently select an interpretation.

Unknown fields, unsupported payload types, and unrecognized version information must follow an explicitly defined compatibility policy. Their preservation, quarantine, rejection, or other handling must not be inferred from permissive deserialization behavior.

Migration correctness and repeatability

Every approved migration path must be versioned and traceable, identify its source and target versions, and make its outcome verifiable.

Repeated opening, saving, or execution of an already completed migration must not duplicate data, shift positional associations, alter stable identities, or produce unintended semantic changes.

Migration must occur only when an actual schema or data-compatibility change requires it. Merely opening a legacy document must not trigger an unnecessary or destructive rewrite.

The previous valid source representation must remain recoverable until the migration outcome has satisfied the applicable integrity, acceptance, and recovery requirements.

Verification requirements

Compatibility and migration acceptance must be demonstrated using representative fixtures from each supported historical version and the relevant domain-specific legacy representations.

Verification must cover, as applicable:

- Reading and reopening supported legacy documents.
- Preservation of document, page, question, and asset identities and relationships.
- Preservation of legacy values and domain meaning.
- Correct conversion into the approved canonical representation.
- Repeated migration and open/save idempotency.
- Explicit handling of ambiguous, malformed, unsupported, and unknown-version data.
- Preservation of the original source when conversion or validation fails.
- Document Core acceptance of the resulting candidate before it becomes canonical.

The existence of a migration rule or adapter does not establish implementation compliance. Compliance requires source-level evidence and executed verification against the applicable compatibility and integrity requirements.

14. Additional Architectural Boundary Requirement — Corrupted Document Integrity and Recovery Policy

1. Purpose and Scope

Document corruption and recovery must be handled in a manner that protects the original source, preserves recoverable user data, and prevents incomplete, inconsistent, or unverified content from becoming an accepted canonical document.

Recovery must not rely on guessed values, fabricated relationships, silent data omission, or unverified reconstruction. All recovered document candidates remain subject to the same applicable integrity and acceptance requirements that govern other document states.

2. Distinguishing Partial and Complete Corruption

Corruption must be classified according to its actual effect on the document's structure, data, relationships, and ability to undergo reliable validation.

- Partial corruption: Damage confined to identifiable portions of the document, where unaffected portions may remain independently readable or recoverable. Partial corruption may still prevent acceptance of the original document as a whole.
- Complete corruption: Damage that compromises the document's essential structure, identity, or relationships to the extent that its overall integrity cannot be reliably established, even if individual data components remain recoverable.

The classification must be evidence-based. The fact that some content remains readable does not establish that the document is sufficiently intact to be accepted.

Complete corruption of the original document does not, by itself, establish that every individual data component is unrecoverable. Recoverable components may still be extracted or reconstructed where their integrity and meaning can be independently established, but they remain subject to the applicable candidate acceptance requirements.

Partial corruption must not automatically result in rejection of every recoverable piece of data, nor may it justify accepting the document while unresolved inconsistencies remain.

3. Missing Data and Contradictory Data

Integrity evaluation must distinguish between missing data and contradictory data.

- Missing data means that an expected value, component, payload, or relationship is absent or cannot be retrieved. Its absence must not be silently interpreted as a valid default or as evidence that the data was intentionally omitted.
- Contradictory data means that available values, identities, references, relationships, or structural declarations conflict with one another or violate applicable domain invariants.

The determination that data is missing must be based on the applicable versioned schema and the responsible owner's declared applicability and required-data rules. The absence of an optional or non-applicable field must not, by itself, be classified as corruption.

Missing data may be recoverable where its correct value or representation can be established from an authoritative, verifiable source under an explicit owner-defined rule.

Contradictory data must not be resolved by silently choosing one value, overwriting another, or inventing a reconciliation. Resolution requires an explicit rule owned by the responsible domain authority and must remain subject to document-level validation.

Where the available evidence cannot establish a reliable interpretation, the affected data must remain unresolved and must not be treated as valid.

4. Safe Repair Without Guesswork

Repair is permissible only when the correction is deterministic, evidence-based, and supported by an explicit rule from the owner responsible for the affected data.

A repair must not:

- Invent missing values, identities, or relationships.
- Repurpose an existing identity for a different entity. Any authorized identity remapping required when materializing a new standalone recovered document must follow the applicable owner-defined identity and reference-mapping rules while preserving source provenance.
- Silently discard contradictory values or unresolved content.
- Infer domain meaning from incomplete or ambiguous information without an authoritative rule.
- Conceal the fact that the source was damaged or that a repair was applied.

The responsible engine or system must retain ownership of the semantic rules used to repair its data. Persistence may perform technical recovery operations within its ownership but must not independently redefine or repair engine-owned semantics.

If safe repair cannot be established, the affected data must remain unresolved and the recovery process must report that limitation.

5. Partial Document Recovery and Its Boundaries

Partial recovery may be attempted when identifiable portions of the original document can be retrieved or reconstructed without compromising their established meaning, identities, or relationships.

A partially recovered result must be treated as a separate candidate derived from the damaged source, not as an automatically accepted replacement for the original document.

The recovery process must:

- Identify the content successfully recovered and the content that remains missing, damaged, or unresolved.
- Preserve the identities and relationships of recovered entities wherever their validity can be established.
- Avoid fabricating replacement content or silently omitting unresolved relationships.
- Retain sufficient provenance to distinguish the original source from the recovered candidate and identify the recovery operation.
- Subject the resulting candidate to the applicable engine validations and Document Core's final document-level integrity and acceptance evaluation.

Partial recovery does not authorize acceptance of an internally inconsistent candidate. If the recovered result cannot satisfy the applicable document integrity and acceptance requirements, it must remain unaccepted.

Where a recovered subset is proposed as a new standalone document, it must be evaluated as a distinct candidate under the same applicable acceptance authority. Its derivation from a damaged source does not grant it automatic validity.

Where a recovered subset is materialized as a new standalone document, it must follow the applicable new-document identity and reference-mapping rules. Document Core retains ownership of the new document's document and page identities and canonical graph integrity. Each responsible engine retains ownership of its domain-specific identities and semantic reference mapping, including E6 asset identities and E7 question identities.

Its provenance must identify the damaged source and recovery operation without creating identity conflicts or implying that the new document is the original accepted document.

6. Conditions Requiring Rejection

A document candidate must be rejected when its integrity cannot be established under the applicable requirements.

Rejection is required, as applicable, when:

- Essential document structure is missing or irrecoverably damaged.
- Internal identities or relationships remain contradictory or invalid.
- Required domain validations cannot be completed or produce unresolved mandatory failures.
- Reconstruction would require guessing, fabricating values, or silently changing document meaning.
- The candidate remains incomplete in an integrity-critical aspect, or internally inconsistent under the applicable document and domain integrity requirements.
- Its integrity cannot be reliably established from the available source evidence.

Document Core retains sole authority to accept or reject the resulting candidate. Neither successful technical recovery nor the recovery of a readable subset overrides this authority.

Rejection of a candidate must not be misrepresented as proof that every part of the original source is unrecoverable. Recoverable data and the original source must remain protected wherever technically possible.

7. Original Source Preservation and Failure Records

The original damaged source must be preserved throughout diagnosis and recovery to the extent technically possible.

Recovery attempts must not overwrite, delete, or irreversibly modify the original source before the resulting candidate has passed the applicable validation and acceptance requirements and the required recovery safeguards have been established.

The recovery process must retain sufficient records to identify, as applicable:

- The original source and its available identity or revision information.
- The detected integrity failures and their affected document components.
- The evidence supporting the corruption classification.
- The repair or recovery actions attempted and their outcomes.
- The data successfully recovered and the data that remains missing or unresolved.
- The validation results and rejection reasons.
- The identity and provenance of any resulting recovery candidate.

Failure records must not be treated as proof of successful recovery or document acceptance. Their retention and technical storage must follow the applicable Persistence ownership and recovery requirements.

If recovery fails, the original source and the available failure evidence must remain protected. The system must report the outcome without claiming that the document was repaired, restored, or accepted.

Preservation requirements during diagnosis and recovery do not establish an indefinite retention or permanent non-deletion policy. Any subsequent retention, archival, or purge decision must follow the separately approved project-level retention policy. Until that policy is established, this section does not independently authorize permanent retention or deletion.

8. Ownership and Acceptance Boundaries

The established architectural ownership boundaries remain in force throughout corruption detection and recovery:

- Persistence: Owns technical detection and recovery of storage-level failures, durable retrieval and storage, and protection of persisted source data and recovery records. It does not own engine-domain semantics or final document acceptance.
- E1–E7: Each engine retains ownership of validating the integrity and semantic validity of its respective domain data and payloads. Any domain-specific repair must follow rules defined by the responsible owner.
- E6 — Assets: Owns asset identity, asset-byte integrity, reference validity, and asset lifecycle integrity. Missing or corrupted assets must be detected and reported without substituting a different asset identity.
- Page Flow: Retains ownership of page distribution, continuation, overflow, and pagination. Where recovery affects page distribution or continuation relationships, Page Flow must recompute its derived pagination results using a stable, Document Core-accepted source and the relevant engine-owned inputs, and verify the applicable Page Flow-owned distribution and continuation invariants. These checks do not constitute engine-domain validation or document-level integrity acceptance. Such derived results must not be treated as canonical document changes or as evidence of document acceptance. Any explicit user action that adopts a resulting page-placement or geometry decision as a canonical document change must follow the applicable Command & History workflow, E1-owned geometry semantics, Document Core acceptance boundary, and Persistence durability requirements. Page Flow does not acquire ownership of engine-specific content semantics or document-level acceptance.
- Command & History: Preserves the applicable operation and history consistency. A failed, rejected, or unconfirmed recovery must not be recorded as a successful accepted document change.
- Application Layer: Orchestrates the applicable recovery workflow through the required contracts without acquiring technical recovery ownership or document-acceptance authority.
- Document Core: Coordinates the required validations, evaluates document-wide integrity, and retains the sole authority to accept or reject every reconstructed candidate, including candidates produced through partial recovery. It also retains ownership of document and page identities and canonical graph integrity when a recovered subset is materialized as a new standalone document.

No component may bypass or weaken these ownership and acceptance boundaries because a recovery operation has successfully completed a technical step.

9. Verification Requirements

Recovery and corruption-handling compliance must be demonstrated through representative scenarios covering, as applicable:

- Partial corruption and complete corruption.
- Missing data and contradictory data.
- Deterministic repair supported by authoritative evidence.
- Ambiguous data for which safe repair cannot be established.
- Partial recovery with both recoverable and unrecoverable content.
- Rejection of incomplete or internally inconsistent candidates.
- Preservation of original source data and failure records during diagnosis and recovery.
- Preservation of identities and relationships during recovery.
- Failed and interrupted recovery operations.
- Document Core acceptance and rejection of reconstructed candidates.
- Verification that no unaccepted candidate becomes canonical.
- Preservation of derived page distribution and continuation results where recovery affects Page Flow responsibilities.
- Creation of standalone recovered documents without identity conflicts or loss of source provenance.
- Compliance with the separately approved retention, archival, and purge policy once established.

Passing a technical storage-integrity check or successfully recovering readable data does not, by itself, establish document-level integrity or acceptance.

The existence of a repair or recovery mechanism does not establish implementation compliance. Compliance requires source-level evidence and executed verification against the applicable integrity, ownership, recovery, and acceptance requirements.

