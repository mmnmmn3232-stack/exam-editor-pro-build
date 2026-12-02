# Exceptional Document Core Scope — G3 Unblock

**Date:** 2026-12-02  
**Repository:** mmnmmn3232-stack/exam-editor-pro-build  
**Branch:** exception/document-core-g3-unblock-2026-12-02  
**Base commit:** 36471f6a8fdd8cca6a8673e2e4c761a9016f1cdd  
**Authority:** Project-owner authorization in the conversation dated 2026-12-02 to open a limited exceptional scope addressing the Document Core blocker that keeps Command & History G3 on PHASE HOLD.

## 1. Purpose

Resolve only the Document Core prerequisite that prevents G3 from proceeding. This is not a new general Core audit, a redesign, or permission to change the seven-engine architecture. Existing approved Core, engine, Persistence, and Command & History ownership decisions remain controlling.

## 2. Verified starting position

The controlling Round 8 assessment says Document Core is OPEN; L1 and L2 are NOT MET; C-L2-A through C-L2-E remain open; thirteen owner evidence requests are PREPARED but NOT ISSUED; and Command & History is on PHASE HOLD pending formal Core technical closure and owner acceptance.

The G3 source audit separately confirms that production currently lacks the integrated Core admission boundary, exact-candidate receipt/commit verification, and common producer-route enforcement. The editor, new-document creation, Legacy Import, and Backup Restore paths still reach raw Persistence save operations; PDF import later inherits the editor route.

These are implementation/evidence gaps, not unresolved owner design decisions. Approved decisions must not be reopened.

## 3. Narrow work boundary

In scope, in this order:

1. Reconcile the approved Core admission principle and DAC proposal into one implementation-ready, technology-neutral acceptance boundary without inventing new semantics.
2. Identify the smallest production implementation slice that can establish exact-candidate admission and receipt-gated Persistence hand-off, including immutable candidate identity, revision/fingerprint binding, deterministic ACCEPTED/REJECTED/BLOCKED outcomes, and commit-time exact-candidate verification.
3. Include the minimum producer ingress set already evidenced: create, editor save, Legacy Import, and Backup Restore; include PDF import through its editor-save route. No bypass may be hidden by routing only one producer.
4. Identify the required Core-owned identity/graph and canonical serialization checks, and explicitly separate E1–E7, E6 assets, Persistence durability, and Command & History ownership.
5. Define the smallest executable positive/negative test set and the exact CI evidence needed to assess the Core gate.

## 4. Explicit exclusions

- No changes to the protected reference run or its source commit.
- No changes to the default/main branch.
- No Command & History production implementation or changes to its five G3 blockers under this exception.
- No redesign or reduction of E1–E7 or the five shared systems.
- No new product requirements, schema/API freeze, migration, or persisted-data format change by assumption.
- No claims of closure based only on documents, source declarations, authored tests, or a green unrelated CI run.
- No L3 maturity work, physical device, PDF/print, or broad historical compatibility certification unless a Core L1/L2 acceptance criterion explicitly requires it.

## 5. Hard exit criteria

The exception is complete only when the controlling Core closure criteria are actually evidenced: applicable owner-bound inputs are reconciled; production Core admission and exact-candidate Persistence gating exist; every in-scope producer route is enforced; Core identity/graph and canonical serialization obligations are covered; required positive/negative and failure/concurrency tests execute successfully on the exact branch commit; and the project owner can make an evidence-based Core closure decision.

Until then:
- Document Core remains OPEN.
- The Command & History PHASE HOLD remains in force.
- G3 remains NOT MET.
- No G3 blocker is promoted to closed.

## 6. Time-box and stop rule

The initial execution window is the project owner's requested 30-minute decision window. Within it, do only the bounded source/contract reconciliation and identify an executable smallest slice. If the evidence demonstrates that the full Core closure criteria cannot be met in that window, record the exact remaining technical proof and stop; do not manufacture closure or silently expand the deadline.

## 7. First execution decision

The fastest valid route is not to waive Core or to bypass it in Command & History. It is to establish the smallest shared Core admission/receipt boundary first, then prove that all known producer routes converge on it and that Persistence commits only the exact admitted candidate. Owner-specific validation and external lifecycle obligations remain with their approved owners; missing owner attestations remain explicit blockers rather than being fabricated.

## 8. Bounded contract reconciliation — completed 2026-12-02

The existing DAC proposal was inspected. It already contains the following approved design baseline; this exception does not reopen or alter it:

- **Canonical candidate:** construct an isolated candidate snapshot after explicit schema/compatibility interpretation and before lossy defaults; canonical UTF-8 bytes use the approved canonicalization identifier and SHA-256 fingerprint. Producer-supplied hashes are not trusted.
- **Revision/CAS:** Persistence owns a fresh generation identifier and monotonic sequence. The expected base revision is bound to admission and checked atomically with the database write. Schema version, persistence revision and canonicalization version remain distinct.
- **Admission receipt:** Core issues an opaque, exact-candidate-bound capability containing candidate/document identity, schema and canonicalization context, fingerprint, expected revision, validator manifest and attestations, operation identity and nonce. Persistence verifies and consumes it once at the commit boundary; retry/reconciliation follows the approved operation identity.
- **Validator applicability:** Core derives the trusted, versioned E1–E7 applicability manifest from the candidate. Missing, unknown, mismatched or unavailable required validation is BLOCKED, never silently treated as N/A/PASS.
- **Assets:** E6 stages/verifies/promotes assets and owns reference-safe compensation/recovery; Core checks candidate references; Persistence owns the document transaction. No fictional cross-store atomicity is assumed.
- **Outcomes:** ACCEPTED and REJECTED are final admission decisions; BLOCKED is an operational inability to complete evaluation and produces no admission receipt.

OPEN-DAC-01/02 are resolved at design level only; DAC-03…07 design resolutions were owner-approved. None is implementation proof or authorizes bypassing owner validators, Persistence guarantees or E6 lifecycle responsibilities.

### Remaining blockers that cannot be collapsed into one Core-only code change

1. **Owner-bound inputs:** thirteen OER requests remain PREPARED — NOT ISSUED. The versioned applicability manifest cannot be considered production-complete by inventing E1–E7 validator contracts or supported payload/version declarations.
2. **Integrated Core/Persistence implementation:** no production admission/receipt/commit-verifier path is present in the inspected app. A document-only change cannot supply the exact-candidate transaction guarantee.
3. **Producer convergence:** create, editor, Legacy Import and Backup Restore must all submit through the same admission boundary; PDF import inherits editor save. Existing raw-save entry points must no longer be an accepted-state bypass.
4. **Cross-owner identity and asset evidence:** E1/E6/E7 identity inputs, E6 asset registry/staging/recovery and authentic legacy compatibility evidence remain separate owner-bound proof obligations.
5. **Executable evidence:** authored requirements or a green baseline are insufficient. Exact-commit tests must cover receipt/candidate mismatch, mutation after admission, replay, stale revision, concurrent writers, route bypass, graph/reference failures and recovery.

### Fastest valid execution order

A. Issue/obtain the already-prepared owner-bound evidence inputs and freeze only the applicability declarations required by the supported candidate scope.  
B. Implement the minimum Core candidate snapshot/canonical fingerprint/admission result/receipt boundary together with Persistence's atomic revision-and-receipt verifier.  
C. Route every known producer through that boundary; make raw accepted-state persistence inaccessible to producer code.  
D. Execute the focused positive/negative/concurrency/recovery suite on this exact branch and attach logs/artifacts.  
E. Reassess C-L2-A…E against the Round 8 closure conditions; only then can the project owner decide Core closure and release the G3 PHASE HOLD.

**30-minute finding:** the contract reconciliation is complete, but the technical closure cannot truthfully be completed within this window from the available repository evidence. The blockers above require owner-bound inputs, production implementation across Core/Persistence/producers, and executed acceptance evidence. The scope remains open and bounded; no implementation or Core/G3 closure is claimed.

## 9. Status

**AUTHORIZED SCOPE — CONTRACT RECONCILIATION COMPLETE; TECHNICAL EXECUTION NOT YET PROVEN.**  
Document Core remains OPEN; L1/L2 NOT MET; Command & History remains PHASE HOLD; G3 remains NOT MET.
