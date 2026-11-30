# Document Core — Round 6 Adversarial Audit of Owner Evidence Requests

**Record:** Round 6 / adversarial request-register audit and freeze  
**Date:** 2026-11-30  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Branch:** `phase-2-engine-map`  
**Audited artifact:** `PHASE-2_DOCUMENT_CORE_ROUND_5_OWNER_EVIDENCE_REQUEST_REGISTER.md`  
**Audit basis:** Current Seven-Engine Functional Audit Register; Round 4 Independent Evidence and Acceptance Review; DIR-DC-001 v0.1; DAC-DC-001 v0.1; owner-approved E5/E6/E7 and project lifecycle decisions.  
**Disposition:** Round 5 requests are corrected and frozen as a documentation artifact: 12 are READY — PREPARED and OER-CH-01 is READY WITH PHASE HOLD — PREPARED. All remain NOT ISSUED. No external messages/issues were sent or created. No code, schema, tests, CI, build, migration, DB operation, backup/restore, runtime/device, PDF or print verification was performed or authorized.

## 1. Review question and method

Does each Round 5 request ask the right owner for evidence within that owner's approved responsibility, preserve the current product/design decisions, distinguish open design questions from approved requirements, and avoid authorizing a later workstream?

The audit was adversarial: compare the request wording against the controlling ownership graph and current decisions, then challenge every phrase that could transfer an ID issuer, validation authority, output acceptance, lifecycle decision or implementation permission to the wrong system.

This review does not reopen approved design decisions or create new technical requirements. Where the existing record leaves a technical decision open, the request must ask for a bounded decision/evidence proposal and preserve the OPEN state rather than imply the decision is already settled.

## 2. Material findings and corrections applied

### R6-01 — BLOCKED is not a third final admission decision

**Finding:** The initial Round 5 summary grouped ACCEPTED, REJECTED and BLOCKED as three final admission decisions. DAC-DC-001 §7.2 explicitly distinguishes the two final domain outcomes from BLOCKED, which is an operational evaluation state when required validation/context is unavailable, incomplete or errored.

**Correction:** Round 5 now states that Core alone issues the final ACCEPTED or REJECTED admission decision. BLOCKED has no receipt and cannot be persisted as accepted. The Core request separately asks for deterministic handling of ACCEPTED, REJECTED and BLOCKED without conflating their meanings.

**Authority retained:** Document Core remains the sole final admission authority; Persistence remains independently responsible for commit verification.

### R6-02 — Core Page identity/order versus E1/Page Flow placement identity

**Finding:** The initial E1 request could be read as assigning Page identity/order to E1. DIR-DC-001 §4 and §5 assign Document/Page identity and Page order to Core. Fragment/Placement identifiers remain under E1/Page Flow.

**Correction:** E1 is now asked to consume Core-issued Page IDs and Core-owned explicit Page order, while defining its own page-space/placement behavior and identifying the E1/Page Flow issuer for placement/fragment identifiers. E1's candidate-bound report is limited to its own page-space, visual and interaction rules; Core checks graph references.

**Authority retained:** Core owns Page identity/order; E1 owns page-space and visual interaction; Page Flow owns pagination/reflow and page-bound fragment mapping.

### R6-03 — E7 Content Block identity/order versus E2 TextBlock/TextRun payload structure

**Finding:** The initial E2 request's phrase “TextBlock/TextRun identity/order” risked confusing E2's approved TextBlock/TextRun architectural direction with E7's approved ownership of document-scoped Content Block IDs, membership and question-level order.

**Correction:** E2 is now asked to define TextBlock/TextRun payload structure and clarify any text-internal identifiers only if required by its own contract. It must preserve E7-issued Content Block IDs, membership and semantic order as opaque references and must not issue/reorder E7 Content Block identities.

**Authority retained:** E7 owns Question/Part/Content Block identity, hierarchy, semantic order and grade meaning. E2–E5 own their typed payload meaning; E6 owns asset identity and normalized asset-reference records.

### R6-04 — Output acceptance remains with PDF & Print

**Finding:** Some engine requests could be read as requiring E2/E3/E4/E5/Page Flow to certify PDF embedding, extraction, final layout or print fidelity.

**Correction:** Requests now distinguish each engine's semantic source, measurement, renderer or hand-off evidence from final output acceptance. E2 supplies text-source/shaping/measurement and font-resolution evidence; E3 mathematical correctness and renderer hand-off; E4 geometry/vector hand-off; E5 expected chemical semantics/reference evidence; Page Flow pagination/fragment continuity. PDF & Print alone supplies final PDF/print fidelity, including font embedding/extraction and physical print evidence.

**Authority retained:** PDF & Print is the downstream output owner; the engines remain authoritative for their own semantics.

### R6-05 — E5 current release-one scope and shared feedback service

**Finding:** E5 has a controlling owner-approved C1–C4 architecture and F1–F4 release-one scope. F5 feedback/reporting was reassigned to a shared application service. Historical E5 specifications are superseded and must not re-enter the active request scope.

**Correction:** OER-E5 explicitly requests the current C1–C4/F1–F4 specifications and excludes superseded history. It now identifies F5 as shared-service responsibility, not an E5 release-one gate. Curriculum evidence must identify the actual track (Aden/Sana'a where applicable), edition, grade and school year; no general coverage claim may exceed the evidenced corpus.

**Authority retained:** E5 owns chemistry semantics and validation for approved release-one functions; shared feedback service owns F5.

### R6-06 — E6 specification closure does not close production evidence; OPEN-DAC-05 remains open

**Finding:** E6's functional/specification audit is closed at specification level only. Production asset lifecycle evidence remains open. DAC-DC-001 OPEN-DAC-05 proposes E6-owned staging and promotion/compensation coordinated with document commit, but the concrete staging/promotion/compensation design remains unresolved.

**Correction:** OER-E6 explicitly records specification-only closure and asks for production source/integrity/restore evidence. It asks E6 to map the owner-approved lifecycle and separately document options/dependencies for OPEN-DAC-05. It no longer implies a concrete stage/verify/promote protocol or API is approved.

**Authority retained:** E6 owns AssetId, asset registry, bytes, normalized asset references and asset lifecycle. Persistence owns database transactions/revisions/recovery. Filesystem and database operations are not presumed to be one atomic transaction.

### R6-07 — Owner-approved saved-project deletion lifecycle must not be reopened

**Finding:** The initial request listed whole-document deletion among unresolved product routes. The Seven-Engine Register §§10.1.6–10.1.8 records explicit owner-approved lifecycle decisions: move a deleted saved project to Deleted; retain for 30 days with restore; automatically permanently delete after expiry; allow explicit irreversible user-directed permanent deletion from Deleted; and retain exported PDFs independently until the user deletes them.

**Correction:** Whole-document deletion was removed from the unresolved scope-decision list. OER-PO-01 now preserves the approved lifecycle as binding and limits unresolved route decisions to whole-document duplicate, clone, append and import-as-new (plus any newly discovered routes). Detailed expiry UX and project-exclusive asset/export cleanup remain specification work, not a reopening of the approved lifecycle.

**Authority retained:** The project owner has already approved the deletion/retention behavior. E6 and PDF & Print retain their respective asset and exported-output responsibilities.

### R6-08 — Command & History request must not start the next workstream

**Finding:** Command & History is a shared system and its hand-off evidence is relevant to integrated lifecycle review, but the approved phase boundary prohibits transition to that workstream before formal Document Core closure.

**Correction:** OER-CH-01 is explicitly limited to an inventory of existing contracts, source traces and existing authored/executed evidence for the hand-off required by currently in-scope producer routes. It does not authorize authoring/running new tests, implementation, full undo/redo acceptance or transition into Command & History. Missing required hand-off evidence must remain a blocker; it cannot be invented or filled by assumption.

**Sequencing safeguard:** If the required Command & History hand-off evidence is absent and cannot be established from existing evidence without entering the prohibited workstream, C-L2-E remains open. The project owner must resolve any proposed sequencing/waiver question explicitly; this audit does not resolve it by itself.

### R6-09 — Persistence design decisions versus implementation proof

**Finding:** DAC-DC-001 resolves OPEN-DAC-01 and OPEN-DAC-02 at design level, while schema/implementation/evidence remain pending. OPEN-DAC-03…07 remain open. The request must not describe the design baseline as implemented.

**Correction:** OER-PER-01 asks for the current schema/migration inventory, exact revision CAS behavior, receipt-gated commit, transaction/recovery, read-back and authentic historical corpus. It requests executed proof only when separately authorized and keeps document schema version distinct from SQLite schema version and typed engine payload versions.

**Authority retained:** Persistence owns durable storage, transactions, revision/concurrency control, read-back and recovery. Core owns admission; Persistence does not reinterpret it.

### R6-10 — Shared systems are not additional engines

**Finding:** The audit map defines exactly seven current engines E1–E7 and five shared systems: Document Core, Command & History, Persistence, Page Flow and PDF & Print. Page Flow is a cross-engine capability, not E8.

**Correction:** The Round 5 register preserves that classification in its governing boundaries, owner requests and cross-owner routing. It does not create new engine identities or move domain ownership.

### R6-11 — Project-owner authority and waiver boundaries

**Finding:** Technical owners may attest to their own domain evidence but cannot waive another owner's obligation or close the project gate. Project-owner authority does not make a missing source trace or executed result exist.

**Correction:** The common response envelope and OER-PO-01 preserve the distinction between owner attestation, technical evidence, Core integration and project-level final acceptance. Any waiver must identify exact criterion, scope, rationale, residual risk, compensating control, owner and revisit/expiry condition.

## 3. Request-by-request audit disposition

| Request | Audit disposition | Boundary check |
|---|---|---|
| OER-DC-01 | READY — PREPARED | Core invariants, applicability, candidate binding and sole admission authority; BLOCKED semantics corrected |
| OER-E1 | READY — PREPARED | Core Page IDs/order; E1 page-space/interaction; E1/Page Flow placement/fragment IDs |
| OER-E2 | READY — PREPARED | E2 text source and TextBlock/TextRun payload; E7 Content Block identity/order preserved |
| OER-E3 | READY — PREPARED | Mathematical/matrix semantics, AST, offline and renderer hand-off; PDF acceptance excluded |
| OER-E4 | READY — PREPARED | Semantic dynamic 2D geometry; E1 interaction and PDF output boundaries preserved |
| OER-E5 | READY — PREPARED | Current C1–C4/F1–F4 only; F5 shared service; curriculum provenance required |
| OER-E6 | READY — PREPARED | Asset identity/bytes/lifecycle; specification closure distinguished from implementation; OPEN-DAC-05 preserved |
| OER-E7 | READY — PREPARED | Question/Part/Content Block identity, order, marks and mixed content |
| OER-PER-01 | READY — PREPARED | Receipt-gated commit, revision CAS, transaction/read-back/recovery and historical data |
| OER-PF-01 | READY — PREPARED | Fragment/reflow/semantic continuity; PDF output acceptance excluded |
| OER-CH-01 | READY WITH PHASE HOLD — PREPARED | Existing hand-off evidence only; no new CH workstream, implementation or test execution |
| OER-PDF-01 | READY — PREPARED | Accepted-state consumption and final PDF/print output owner |
| OER-PO-01 | READY — PREPARED | Scope/waiver/final closure authority; approved project deletion lifecycle preserved |

All thirteen requests remain PREPARED — NOT ISSUED. No recipient names or due dates are invented.

## 4. Crosswalk integrity against C-L2-A…E

| Gate | Evidence ownership preserved by the requests | Current state |
|---|---|---|
| C-L2-A — Admission | Core owns envelope, applicability, candidate binding and final result; applicable E1–E7 owners supply domain validation; Persistence proves rejected/BLOCKED/mismatched candidates cannot commit | OPEN |
| C-L2-B — Identity/relations | Core owns Document/Page identity and graph integrity; E1/Page Flow own placements/fragments; E6 AssetId/references; E7 Question/Part/Block/Grade; E2–E5 own payload semantics | OPEN |
| C-L2-C — Serialization/evolution | Core owns document envelope/version dispatch; Persistence DB schema/transactions/migrations; E2–E7 payload evolution; E6 resource/metadata serialization | OPEN |
| C-L2-D — Legacy preservation | Core mapping and bounded compatibility; Persistence supplies authentic source samples/provenance; E6 reconstructs assets; E7 and domain owners interpret their payloads | OPEN |
| C-L2-E — Final acceptance | Core traces every in-scope producer route; producers supply semantics; E6 restore boundary; E7 operations; Page Flow; Command & History hand-off; Persistence commit/recovery | OPEN |

The requests do not close any gate. Owner response, Core integration and project-owner acceptance remain separate steps.

## 5. Frozen response and review protocol

The common evidence response envelope remains mandatory:
- Request/Evidence ID and accountable system/owner.
- Contract/policy/validator/resource version and approval state.
- Repository, branch/ref, exact commit and source paths.
- Exact candidate identity/revision/fingerprint or exact fixture identity.
- Test/procedure, command/workflow/run, environment and platform/device/target.
- Actual result, logs/artifacts/checksums, limitations, retries/flaky behavior and defects.
- Owner attestation limited to the owner's responsibility.
- Core integration disposition and project-owner acceptance where required.

Evidence classes remain distinct: approved contract, source trace, authored test, executed automated evidence, manual/platform evidence and integrated acceptance. A green badge, source link, test filename, screenshot or owner statement cannot be promoted into evidence of a stronger class.

## 6. Final Round 6 disposition

**Round 6 adversarial audit: COMPLETE.** The Round 5 request register is corrected, cross-checked against the current ownership and approval records, and frozen as the request-preparation baseline.

**Administrative state:** 12 requests are READY — PREPARED; OER-CH-01 is READY WITH PHASE HOLD — PREPARED; all 13 are NOT ISSUED. This is not approval to send the requests. No external dispatch or issue creation occurred.

**Technical state unchanged:**
- Document Core: OPEN.
- L1: NOT MET.
- L2: NOT MET.
- L3: NOT ASSESSABLE AS APPROVED SCOPE.
- C-L2-A…E: APPROVED — SCOPE BOUNDARY ONLY; all OPEN.
- DIR-01…DIR-16: proof obligations remain OPEN.
- OPEN-DAC-03…07: remain OPEN.
- E6 functional/specification audit: CLOSED at specification level only; production lifecycle evidence remains open.
- E7 audit: OPEN.
- No transition to Command & History before formal Document Core closure and explicit project-owner acceptance.

No code, schema/API, tests, CI, build, APK, migration, database mutation, backup/restore operation, runtime/device validation, PDF or print verification was performed or authorized.

## 7. Next and final sequence

- **Round 7:** evidence intake and adjudication of actual owner responses. If evidence has not been supplied, record NOT RECEIVED; do not manufacture closure.
- **Round 8:** final integrated Document Core closure assessment and recommendation to the project owner. If any required evidence or sequencing decision remains unresolved, recommend NOT CLOSED and state the blockers.
- Round 8 is the final round in this Document Core closure sequence. No Round 9 is implied. Any later work requires a separate project-owner decision and scope.

