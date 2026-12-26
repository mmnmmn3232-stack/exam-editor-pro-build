# IG-08 — Batch 1 Engineering Decisions

## 1. Decision record

| Field | Value |
|---|---|
| Scope | Behavioral contract decisions only |
| Authority | Explicit owner delegation for engineering-only decisions |
| Planning baseline | V1.1 — Owner Approved Planning Baseline |
| Branch | `docs/wave-0-contracts-ig08` |
| Decision batch | IG08-B01, IG08-B02, IG08-B03, SG3-Q1, SG3-Q2, SG3-Q3, SG3-Q4 |
| State | Engineering decisions recorded; test evidence and gate approval pending |

This record settles only the behavioral rules stated below. It does not define classes, API signatures, schemas, storage technology, or implementation details. It does not freeze API/schema/storage, authorize code or tests, close IG-01…IG-07, or pass IG-08. The register remains authoritative for row status and sign-off.

## 2. IG08-B01 — Candidate and Admission Receipt

1. **Document Core alone** issues one immutable `Admission Receipt` for each candidate.
2. The receipt binds exactly:
   `(documentId, baseRevision, operationId, candidateDigest, verdict: ACCEPTED|REJECTED, perEngineValidationRefs)`.
3. Any mutation to the candidate invalidates the receipt. A changed candidate requires a newly validated candidate and a newly issued receipt.
4. A missing, stale, duplicated-with-a-different-digest, or `REJECTED` receipt is rejected by every downstream commit/admission consumer.
5. A `REJECTED` verdict produces no canonical-state change and no durable Commit.

## 3. IG08-B02 — Revision/CAS and Commit Linearization

1. **Persistence** owns a monotonically increasing `revision` per document, advanced only for durably accepted states.
2. Every Commit requires both:
   - strict CAS: `expectedBaseRevision == currentDurableRevision`;
   - an idempotency key `operationId` bound to `candidateDigest`.
3. **Linearization rule:** a change is durably committed only when the durable record carrying `(documentId, newRevision, operationId, candidateDigest)` is observable.
4. Reuse of the same `operationId` with the same `candidateDigest` returns the same recorded outcome. Reuse of that `operationId` with a different `candidateDigest` is an explicit conflict; silent replacement is prohibited.
5. Ambiguity, timeout, or interruption at Commit yields `COMMIT_INDETERMINATE`. Until documented reconciliation with **Persistence**:
   - no blind retry;
   - no assumed rollback;
   - no History publication;
   - no success notification.

## 4. SG3-Q2 — Crash Before/After Core Acceptance and Before Commit

1. A stop before Core acceptance has no durable effect. Recovery reads the latest durable `revision`.
2. A stop after Core accepted a candidate in memory but before durable Commit is not durable success.
3. On restart, reconciliation uses `operationId` against **Persistence only**, to determine one of:
   - `COMMITTED`;
   - `NOT_COMMITTED`;
   - `COMMIT_INDETERMINATE`.
4. No other participant may infer the durable outcome from in-memory acceptance, a missing response, or process state.

## 5. SG3-Q3 — Commit, Request Result Delivery and History Publication

1. Durable Commit occurs first.
2. **Request Result** and **History Publication** are then delivered independently and durably. Each has a stable `deliveryId` bound to `(operationId, newRevision)`.
3. The `effect-before-ack` rule is mandatory:
   - the receiver deduplicates by `deliveryId`;
   - applies its durable effect;
   - then sends the acknowledgement (`ack`).
4. The sender advances its `contiguous cursor` only after durable, sequential acknowledgements with no gaps.
5. Interruption after Commit or loss of an `ack` does not undo or invalidate the Commit. Delivery is retried idempotently after restart.
6. The live History session remains blocked behind a reconciliation barrier until all pending operations are resolved.

## 6. SG3-Q1 — PDF Output During Indeterminate Commit or Pending History

1. **While `COMMIT_INDETERMINATE`: fail-closed.** Reading or exporting an uncertain state as the “latest state” is prohibited.
2. Only if the user explicitly chooses it, reading/exporting the last confirmed durable `revision` is permitted, with clear disclosure that it is the previous confirmed revision. Silent fallback is prohibited.
3. If durable Commit is confirmed and only History publication is delayed, **PDF Output** may read the confirmed durable snapshot.
4. PDF Output must not cause an implicit Save or any implicit History transition.

## 7. IG08-B03 and SG3-Q4 — Asset Staging, Non-Atomic Stores, Finalization and Compensation

### 7.1 Governing invariant

No global atomic transaction between the database (DB) and filesystem is assumed.

### 7.2 Mandatory lifecycle

1. **Stage & Verify**
   - Persistence writes the bytes into isolated staging.
   - Persistence verifies digest, read-back, type and size.
   - E6 issues or verifies an `AssetId` independent of the physical path.
   - No canonical reference is established at this stage.
2. **DB Commit**
   - Core accepts a candidate carrying the `AssetId` and digest.
   - Persistence commits the document `revision` with logical asset state `REFERENCED_PENDING_FINALIZE`.
3. **Idempotent Finalize**
   - The staged asset is moved/promoted or otherwise established as the final asset.
   - Its digest is verified.
   - It is marked `FINALIZED`.
   - Re-execution after interruption is safe and idempotent.

### 7.3 Failure and recovery rules

- **Staged bytes with no committed DB reference:** delete them only after a reconciliation check proves that no pending or indeterminate operation carries that `AssetId`.
- **Committed DB reference with missing or corrupt bytes:** silent deletion or omission is prohibited. Mark the asset `MISSING_OR_CORRUPT` and surface an explicit error when displayed or exported.
- **`COMMIT_INDETERMINATE`:** retain staged bytes and pending metadata together until reconciliation is complete.
- **Deletion/purge:** permitted only after proving the asset is unreachable across all documents, backups, pending restores and in-flight operations. Absence of a reference in one document is insufficient.

## 8. Required evidence before gate disposition

The decisions above are recorded, but they are not self-proving. Before these rows can be considered for gate approval, the evidence package must cover at minimum:

- immutable receipt binding, candidate mutation invalidation, stale/missing/rejected receipt rejection, and no canonical/durable effect for rejection;
- strict revision CAS, operation/digest idempotency, conflicting operation reuse, and observable durable-record linearization;
- interruption and restart cases yielding each of `COMMITTED`, `NOT_COMMITTED`, and `COMMIT_INDETERMINATE`, including proof of no blind retry or premature success/History;
- independent Request Result and History delivery, effect-before-ack, duplicate/lost acknowledgement, contiguous cursor and live-session barrier;
- PDF behavior for indeterminate Commit and confirmed Commit with pending History;
- DB/filesystem partial-failure matrix, staged-asset retention, safe cleanup, idempotent finalization, missing/corrupt reporting and cross-document/backup/restore/in-flight reachability.

Evidence is **pending**; no test execution is claimed here. Accountable owners must review the evidence and provide the required gate sign-off.

## 9. Preserved boundaries

- Rows IG08-B04…B07 and SG3-Q5…Q7 remain outside this batch and OPEN.
- IG-01…IG-07 remain separate OPEN gates.
- IG-08 remains **OPEN — not passed** until the full reconciliation and gate evidence are accepted.
- CH-L1 remains **PHASE HOLD** until Core-L1 is technically closed and separate authorization is granted.
- All owner decisions MS-040/046/068/069/071/072/073 remain open.
- The LEG-WP-001 / V0.3 §6.2 and Dynamic Grade Grid / V0.3 line 640 conflicts remain open.
- Phase 4, including MS-062/064/065, remains open.
- No implementation, test execution, CI, build/APK, PR, merge, or API/schema/storage freeze is authorized by this record.

**Batch 1 result:** seven behavioral decisions recorded; test/gate evidence pending. **IG-08: OPEN — not passed.**
