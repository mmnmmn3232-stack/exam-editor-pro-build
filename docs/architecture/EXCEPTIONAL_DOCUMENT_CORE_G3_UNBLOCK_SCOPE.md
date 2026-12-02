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

**Status at creation:** AUTHORIZED SCOPE — EXECUTION NOT YET PROVEN; Core OPEN; G3 PHASE HOLD.
