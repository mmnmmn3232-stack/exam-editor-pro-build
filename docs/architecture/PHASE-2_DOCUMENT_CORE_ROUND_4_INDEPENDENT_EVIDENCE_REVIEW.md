# Document Core — Round 4 Independent Evidence and Acceptance Review

**Record:** Round 4 / external evidence sufficiency and authority  
**Date:** 2026-11-30  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Branch:** `phase-2-engine-map`  
**Baseline:** Round 3 evidence matrix and the current owner-approved governance records  
**Disposition:** Documentation/review only. No implementation or verification execution authorized or performed.

## 1. Review question

Can Document Core independently produce all evidence required to close its gates, and who is authorized to attest, technically accept, integrate, and finally approve each evidence item?

**Answer: No.** Core can prove its own invariants, orchestration, candidate binding and final admission decision. It cannot attest to the correctness of E1–E7 domain rules, E6 asset lifecycle, Persistence durability, Page Flow fragmentation, Command & History lifecycle, or PDF/Print fidelity. Those proofs must originate with their accountable owners and be bound to the exact contract, source revision, candidate and execution context.

An owner attestation is necessary where domain authority is external; it is not a substitute for source evidence or an executed test where the closure criterion requires those.

## 2. Evidence authority model

| Evidence layer | What it establishes | Producer / accountable authority | Who may accept it | What it cannot establish |
|---|---|---|---|---|
| **A. Approved policy / contract** | Agreed meaning, ownership, applicability, version and expected behavior | Project owner for project policy; each system owner for its domain contract within approved boundaries | Project owner for project-level decisions; relevant owner for its domain contract | That production code implements the contract or that behavior passed |
| **B. Source trace** | The implementation and call path exist at a specific commit; identifies bypasses and ownership hand-offs | Implementing system owner; reviewed by Core for integration path | Relevant system owner for source correctness; Core for its complete admission path; project owner for integrated closure package | Runtime behavior, race safety, persistence durability, or test success |
| **C. Authored test / fixture** | An executable assertion and its test data are present | Test/code owner | Relevant system owner may accept test adequacy | A passing result; authentic historical compatibility unless fixture provenance supports it |
| **D. Executed automated evidence** | A specific command/workflow completed with a result on an exact revision/environment | CI/test owner and system owner | Relevant system owner for domain result; Core for admission integration; project owner for closure | Device interaction, print fidelity or untested failure modes |
| **E. Manual/platform evidence** | A defined workflow was performed on the stated platform/device/output target | Owner of the affected system and the person executing the procedure | Relevant domain owner; project owner for required acceptance | Other platforms, versions or workflows not actually checked |
| **F. Integrated closure acceptance** | All required evidence is complete, mutually consistent and within approved scope | Core assembles its gate package; each external owner signs its own slice | Project owner alone accepts final Document Core closure | Permission to begin a later system unless separately authorized by the roadmap/owner |

### Mandatory provenance tuple

Every execution result used for closure must record, as applicable:
- Evidence ID and criterion/gate.
- Exact repository, branch and commit SHA.
- Contract/policy/version and validator version.
- Test/workflow/manual procedure and exact command or run URL.
- Environment, platform, device or output target actually used.
- Candidate/document identity and revision/fingerprint where relevant.
- Result, logs/artifacts, timestamp and accountable owner.
- Scope limitations, exclusions, flaky/retried/indeterminate outcomes and linked defects.

A screenshot, green badge, source file, test name, owner statement or CI run URL without this binding is not sufficient by itself.

## 3. Owner-by-owner evidence independence matrix

| Owner | Evidence that must originate with that owner | Core may do | Core must not claim |
|---|---|---|---|
| **Document Core** | Core invariant catalogue; canonical envelope/version rules; applicability plan; candidate snapshot/fingerprint binding; deterministic ACCEPTED/REJECTED/BLOCKED; receipt issuance; complete producer route enforcement; graph/reference checks; own positive/negative and stale/mutated-candidate evidence. | Coordinate validators, check reports refer to same candidate/context, integrate graph and final result. | That domain rules passed merely because a payload parsed or a validator was skipped. |
| **E1 — Page & Canvas** | Page-space/coordinate and placement contract; supported page-bound placement validation; transform/interaction invariants; source and executed evidence for applicable placement rules. | Check page IDs, placement references and document graph consistency under the approved boundary. | Coordinate correctness, gesture correctness or placement semantics. |
| **E2 — Text** | Typed text payload/schema/version contract; text validator identity/version; structural/semantic validation; RTL, shaping, IME/caret and PDF comparison evidence where required by E2 acceptance. | Check typed envelope presence/version and bind E2 attestation to the candidate. | Text meaning, shaping, editor interaction or PDF fidelity. |
| **E3 — Mathematics & Matrix** | Typed math/matrix schema/version; parser/model constraints; validator and failure behavior; math/matrix round-trip and rendering evidence in approved scope. | Check payload registration/version and attestation binding. | Mathematical correctness, TeX semantics or matrix invariants. |
| **E4 — Geometry** | Typed geometry schema/version; coordinate/angle/measurement contract; geometric validity and numerical edge-case evidence. | Check references and structural envelope. | Geometric predicates, measurement correctness or coordinate interpretation. |
| **E5 — Chemistry** | Typed chemistry payload contract; structural validation; versioned warning/severity policy; teacher-intent preservation and advisory-warning behavior. | Apply the approved global admission policy to E5's structured report. | Scientific interpretation or changing advisory warnings into silent rejection/acceptance contrary to policy. |
| **E6 — Assets** | AssetId issuance and collision behavior; normalized owner-to-asset references; bytes/integrity; stage/verify/promote; missing-file behavior; restore compensation, retention/deletion and interruption recovery. | Validate document references against E6-issued identities and include E6 report in admission. | Asset identity, registry correctness, byte integrity or cross-store recovery. |
| **E7 — Exam & Question** | Question/Part/Content Block identity and hierarchy; semantic order; grade ownership/policy; content-block and asset-reference intent; copy/import/delete semantics; typed model validation and cross-page identity continuity. | Validate document graph, uniqueness and placement/fragment references. | Question semantics, grading meaning, numbering or content ordering policy. |
| **Persistence** | Database schema/migrations; revision generation/sequence; atomic receipt verification + compare-and-swap; commit/read-back; concurrency, transaction rollback, indeterminate commit and recovery. | Supply exact admitted candidate and expected base revision; verify reported commit result against admission record. | Durable commit, database migration or recovery correctness. |
| **Page Flow** | Semantic-owner-to-page-fragment mapping; reflow/re-pagination; stable Question/Part identity through fragment regeneration; overflow and multi-page continuity. | Validate fragment references resolve to semantic owners and Pages. | Pagination correctness or fragment lifecycle. |
| **Command & History** | Command dispatch/commit/cancel; undo/redo; accepted-snapshot sequencing and re-admission after mutation; history provenance. | Define the admission boundary for candidate states and validate candidate identity. | Undo/redo correctness or command orchestration. |
| **PDF & Print** | Accepted-state consumption; E6 asset resolution; semantic layout/render/export; PDF extraction/selectability and print fidelity at required targets. | Ensure downstream input is an accepted canonical document. | Output fidelity, font embedding or physical printer behavior. |
| **Project owner** | Explicit scope/waiver decisions and final integrated closure acceptance. | Present complete traceable evidence and unresolved exclusions. | Delegate final project closure to a subsystem owner or infer approval from encouragement to continue. |

## 4. Critical separation: who produces, integrates and accepts?

1. **Domain owner produces and attests** evidence for its own semantics, validator, resource or lifecycle.
2. **Core checks integration**: the report belongs to the exact candidate, schema, policy and validator version; all mandatory applicable reports exist; no required validator was omitted; Core-owned invariants pass; then Core alone issues the final admission decision.
3. **Persistence independently checks commit preconditions** and proves the exact admitted candidate was committed under the expected revision inside a concurrency-safe transaction.
4. **Project owner accepts Document Core closure** only after every applicable gate and external dependency has evidence accepted by the responsible owner and integrated into the closure package.

Core cannot mark an E1/E6/E7 evidence item “passed” solely by receiving a Boolean. The owner report must identify the validator/contract version, candidate fingerprint, outcome, structured findings and provenance. Core may reject an incomplete or mismatched report, but does not reinterpret the domain result.

## 5. Crosswalk to C-L2-A…E

| Gate | Core evidence required | External evidence required | Gate cannot close until |
|---|---|---|---|
| **C-L2-A — Admission** | Envelope/schema policy; Core invariants; applicability completeness; exact snapshot/fingerprint and receipt; positive, negative, stale and mutation-after-admission outcomes. | Applicable E1–E7 owner reports; Persistence proof that rejected/BLOCKED/mismatched candidates cannot commit. | Core and validator integration are implemented and revision-bound evidence demonstrates correct final outcomes. |
| **C-L2-B — Identity/relations** | Document/Page identity and order; graph uniqueness; reference integrity; candidate graph validation. | E1 placement/page-space; E6 AssetId/reference; E7 Question/Part/Block/Grade semantics; Page Flow fragment continuity; E2–E5 payload references where applicable. | Each owner supplies its own identity/reference contract and proof; Core proves the integrated graph. |
| **C-L2-C — Serialization/evolution** | Document envelope, canonical serialization, schema-version dispatch and non-destructive unknown-version behavior. | Persistence DB schema/transaction/migration; E2–E7 typed payload evolution; E6 resource/metadata serialization; exact round-trip/migration evidence. | Document schema and DB schema are independently evidenced, with no version-layer substitution. |
| **C-L2-D — Legacy preservation** | Core-owned field/relationship mapping, explicit supported inputs, preservation of ambiguous values and bounded compatibility statement. | Authentic source samples and provenance from Persistence; E6 asset reconstruction; E7 and other domain owners' payload interpretation; migration/restore outcomes. | Authentic corpus or owner-approved narrower support statement plus complete preservation evidence exists. |
| **C-L2-E — Final acceptance** | Complete write-route inventory; producer→Core→Persistence path; no bypass; admission outcomes for every in-scope operation. | Producer semantics; E6 staging/recovery; E7 semantic operations; Page Flow; Command & History; Persistence commit/recovery. | All in-scope paths are traced and no direct raw-save bypass can create accepted state. |

## 6. Reconciliation findings — document authority and terminology

### 6.1 Historical PENDING text versus later owner approval

The Owner Decision Brief §12.2/§12.4 contains an earlier snapshot that says C-L2-A…E are PENDING and requests owner disposition. The same file later records the explicit owner decision in §13 and governance synchronization in §14: **APPROVED — SCOPE BOUNDARY ONLY**, all five gates OPEN. The later explicit decision controls. The older text is historical and must be labelled superseded to prevent accidental reversal of the approved scope.

The Evidence Traceability Register's opening paragraph similarly describes the five gates as proposed pending approval, while later sections record the approval and Round 3 synchronization. The opening text must be labelled as historical/superseded; the current status is approved scope only, not closed evidence.

### 6.2 DAC naming collision — decision package versus evidence case IDs

The repository uses similar labels for two distinct things:
- **DAC-DC-001 v0.1**: the detailed Document Admission Contract design baseline, including owner-approved design choices and still-open technical decisions.
- **DAC-01…DAC-32**: admission evidence/test-case identifiers.
- **DAC-03…DAC-07** in earlier conversation: the owner-approved design recommendation package. This shorthand must not be conflated with similarly numbered test cases or OPEN-DAC-03…OPEN-DAC-07 unresolved technical decisions inside the detailed contract.

Required convention: use the full prefix `DAC-DC-001 §...` for design decisions; `DAC-CASE-01…32` for test/evidence cases; and `OPEN-DAC-0x` for unresolved technical decisions. This is a documentation disambiguation, not a change to the approved design.

### 6.3 E6/E7 approval does not equal implementation evidence

The Seven-Engine register records E6 specification-level approval and E7 product-level decisions, while the current production-source audit records path-based assets and the absence of the approved typed Question/Part/Grade model. These are not contradictory: approval settles policy and ownership; production implementation and execution evidence remain open. Each closure record must state which layer it refers to.

### 6.4 Authored and executed evidence

Existing model round-trip tests, synthetic fixtures, E5 bounded PoC CI, and other source/test records must remain individually scoped. An executed E5 PoC proves only its stated steps at its exact commit; it does not establish full E5 closure, current production integration, Core admission, device acceptance, or other engine evidence. No evidence is promoted across owner or capability boundaries.

## 7. Evidence insufficiency / blocker register

| ID | Gap | Required source | Blocking effect |
|---|---|---|---|
| R4-01 | E1–E5 complete versioned validator contracts and candidate-bound owner reports not evidenced as an integrated set | E1–E5 owners | Blocks applicable C-L2-A/B/C/E claims |
| R4-02 | E6 production AssetId/reference/lifecycle and restore-compensation evidence absent | E6 owner | Blocks asset-related C-L2-B/D/E and DAC-31 |
| R4-03 | E7 production semantic Question/Part/Block/Grade model and validation evidence absent | E7 owner | Blocks C-L2-B/C/E and DIR-01…16 execution proof |
| R4-04 | Persistence receipt-gated atomic commit, revision CAS, read-back and recovery evidence absent | Persistence owner | Blocks C-L2-A/C/D/E |
| R4-05 | Page Flow fragment continuity and semantic-owner mapping evidence absent | Page Flow owner | Blocks C-L2-B/E and DIR-05 |
| R4-06 | Command & History lifecycle hand-off evidence absent | Command & History owner | Blocks integrated lifecycle/undo evidence; does not transfer history ownership to Core |
| R4-07 | PDF & Print accepted-state consumption and semantic output evidence absent | PDF & Print owner | Blocks any claim of downstream output acceptance; not by itself a substitute for Core admission |
| R4-08 | Authentic historical DB/document/backup samples and provenance absent | Persistence + project owner; E6/domain owners for their slices | C-L2-D remains NOT VERIFIED; REQ-DATA-005 remains APPROVED + VERIFY |
| R4-09 | Some operation routes/scope (duplicate, clone, append/import-as-new, whole-document delete) not fully reconciled across the repository and release scope | Product/project owner + relevant producers | C-L2-E route completeness cannot be claimed until scope and route inventory are resolved |
| R4-10 | Legacy owner-decision snapshots remain textually stale in early sections | Governance records | Risk of reopening already-approved scope or misreporting current authority |

## 8. What can close now, and what cannot

### Can close as documentation/governance classification
- C-L2-A…E scope decomposition: **already approved by owner, scope only**.
- Conceptual ownership split for Document/Page vs Question/Part vs Asset vs fragment: **approved**.
- DIR-DC-001 eight conceptual recommendations: **approved design baseline**.
- DAC-DC-001 v0.1: **approved engineering design baseline**, with OPEN-DAC-03…07 still unresolved as recorded in the admission contract/evidence register.
- Evidence provenance rules and owner-accountability map: can be accepted as the Round 4 governance method once synchronized in the controlling records.

### Cannot close by documentation alone
- Any C-L2-A…E technical evidence gate.
- L1 or L2.
- Authentic historical compatibility verification.
- Production implementation, CI/test/device/print acceptance.
- External owner attestations or integrated commit/recovery proof.
- Document Core as a whole.

## 9. Round 4 conclusion and next boundary

**Conclusion:** the evidence model is sound only when each owner supplies proof within its authority, Core proves the admission integration, Persistence proves the commit boundary, and the project owner accepts the integrated closure package. No single subsystem can self-certify the whole Document Core.

**Current status remains:** Document Core OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. C-L2-A…E APPROVED — SCOPE BOUNDARY ONLY, all OPEN. DIR-01…DIR-16 remain proof obligations. DAC-DC-001 remains a design baseline, not implementation evidence.

**No transition to Command & History.** No code, schema, tests, CI, build, APK, migration, database mutation, backup/restore, runtime/device or PDF/print verification was performed or authorized.

Next permitted work: synchronize the superseded PENDING text and naming convention in the controlling governance records, then continue with an owner-evidence request register. Do not begin implementation or execute verification without separate explicit project-owner authorization.
