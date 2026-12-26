# Wave 0 — Workstream 3 Independent Contracts

## 1. Purpose and authority

This document records bounded behavioral contracts and exit evidence for the six independent Workstream 3 paths. It is a Wave 0 planning artifact only: it authorizes no source change, implementation, test execution, CI run, build/APK, API/schema/storage freeze, branch integration, or product decision. V1.1 remains the planning authority and V5 the architectural ownership authority.

The six paths are independent of the IG-08 critical-path gate. Their preparation does not pass IG-08, lift CH-L1 `PHASE HOLD`, or resolve any owner-pending decision. A gate result must be evidence-based and explicitly recorded; no path is deemed passed by this document.

## 2. E3 Gate — Mathematics & Matrix feasibility

**Boundary.** E3 owns mathematical-expression semantics and structures, matrix structure/dimensions, mathematical validation and transformation, and the structured outputs needed for rendering. It does not acquire UI symbol-picker ownership, document persistence, or canonical image-capture ownership. Rendering alone is not an acceptable retained representation.

**Representative corpus plan.** Prepare a small, owner-reviewed corpus that covers:
- structured mathematical expressions with representative operators, grouping, fractions, powers, roots and nested forms;
- matrix models with varied row/column dimensions, cell content, and valid/invalid dimensional cases;
- mathematical validation and transformation cases, including accepted and rejected inputs;
- edit → serialize → restore → render round-trips, checking editable structure and preserved mathematical meaning;
- mixed Arabic/English surrounding text and layout-context cases where they affect insertion or presentation, without making E3 the owner of general text shaping.

The corpus is a feasibility sample, not a commitment to a Computer Algebra System (CAS), unrestricted symbolic computation, or an expanded product feature set.

**Bounded technical questions.** The gate must establish whether the selected structured representation can preserve editable meaning; whether matrix dimensions and cell contents remain valid through edits and round-trips; whether validation/transformation behavior is feasible within the approved scope; whether rendering can be integrated without becoming the sole representation; and what platform, dependency, performance, or integration constraints remain. No library, renderer, algorithm, API, schema, or numeric threshold is selected here.

**Isolated PoC protocol.** If separately authorized for execution, conduct the experiment only on `poc/e3-gate`, isolated from production and integration branches. Freeze the corpus and evaluation questions before the experiment; record dependency/toolchain versions, inputs, outputs, reproducible steps, observed limitations and evidence for each case. Do not merge PoC code into production or treat exploratory code as an implementation decision.

**Exit classification.**
- **Pass:** all predeclared mandatory corpus cases have reproducible evidence; editable structures, matrix invariants, validation behavior and serialization/restoration meet the owner-approved criteria; limitations and dependencies are documented; the accountable owner explicitly accepts the evidence as sufficient to consider a separately scoped E3 Full proposal.
- **Fail:** evidence demonstrates that a mandatory approved-scope invariant cannot be met within the evaluated approach, or a material blocker makes the approved scope infeasible; record the failing cases and evidence rather than silently reducing scope.
- **Blocked:** the corpus, acceptance criteria, required expertise, dependencies, or reproducible environment are unavailable or not approved, so a valid conclusion cannot be drawn.

A Pass is a feasibility-gate result only. It is not authorization to start E3 Full. **No decision to transition to E3 Full is made now.** CAS remains outside implied scope.

## 3. E5 Gate — Chemistry feasibility

**Approved boundary.** Use only the approved component boundary **C1–C4** and release-one function boundary **F1–F4**. C1–C4 describe the component architecture; F1–F4 describe the approved release-one functional scope. Keep the capability/traceability inventory separate from executable component ownership. Do not expand the gate into additional components or functions by inference.

`MS-064` remains deferred: neither JSME nor WebView is mandatory for Release One. `L3-A` remains outside the commitment absent a separate owner decision.

**Systematic corpus plan.** Build a traceable corpus matrix with each case mapped to the applicable approved C1–C4 component(s) and F1–F4 function(s), without inventing a new mapping or redefining those identifiers. Cover:
- chemical formula structures and notation, including subscripts, charges and meaningful notation preservation;
- reactants, products, coefficients and complete equation structures;
- valid and invalid structures and the applicable validation rules;
- balancing-validation cases only where required by the supported F1–F4 scope;
- edit, serialize, restore and render round-trips, verifying that the structured formula/equation representation retains its meaning;
- representative boundary and malformed-input cases, with explicit expected outcomes derived from the approved scope.

**Bounded technical questions.** Establish whether the approved structured formula/equation model, notation handling, validation, rendering and save/restore path are feasible; identify renderer/dependency constraints and unsupported cases; and determine whether the F1–F4 scope can be delivered without relying on a mandatory JSME/WebView choice. No renderer, library, API, schema, storage design or additional chemistry feature is selected here.

**Isolated PoC protocol.** If separately authorized, run only on `poc/e5-gate`, isolated from production and integration branches. Approve and version the corpus and expected outcomes before execution; record toolchain/dependency versions, reproducible inputs and outputs, notation/validation results, round-trip evidence and limitations. Do not merge exploratory PoC code into production.

**Exit classification.**
- **Pass:** the approved C1–C4 / F1–F4 crosswalk is complete; all mandatory corpus cases have reproducible evidence; structure, notation, validation and save/restore behavior meet owner-approved criteria; dependencies and limitations are documented; and the accountable owner accepts the evidence for a separately scoped implementation proposal.
- **Fail:** evidence shows a mandatory approved-scope requirement cannot be met within the evaluated approach; document the specific failing cases and implications.
- **Blocked:** corpus mapping, expected outcomes, acceptance criteria, expertise, dependencies or a reproducible environment are not available or approved.

A Pass does not authorize scope expansion or implementation by itself. `MS-064`, JSME/WebView optionality and the exclusion of `L3-A` remain as stated.

## 4. UI-WP-001 — UI-first ownership contract

**Scope.** The UI-first path covers the central application theme system, the Settings page, bottom navigation and ownership/placement of application settings. The three theme modes remain independent:
- **Automatic:** follows the device/system appearance.
- **Dark:** forces the application dark appearance.
- **Light:** forces the application light appearance.

Settings must remain a main application destination within the bottom-navigation structure. It must not duplicate controls owned by paper format, question management or the editor. Navigation and settings behavior are application-shell responsibilities, not Document Core or engine semantics.

**Strict isolation.** Application theme selection may change application chrome and application-owned surfaces only. It must not change or recalculate paper dimensions, margins, page coordinate systems, protected school-template geometry or content, question/document content, Page Flow decisions, PDF bytes/rendering, or print output. Theme changes must not create document mutations, revisions, or History operations. Paper/template appearance and output remain governed by their own owners and explicit document/template settings.

**Exit evidence.** Verify the three modes independently against system appearance; verify Settings and bottom-navigation reachability and navigation behavior; verify there are no duplicated settings controls; and demonstrate that changing application theme does not alter paper geometry, protected-template state, document content, pagination, PDF output or print output. Any exception requires an explicit owner decision rather than an implicit theme side effect.

## 5. INF-REL-WP-001 — first public APK release gate

**Purpose and independence.** This is the mandatory security and operational gate before the first public APK. It is independent of `GOV-WP-002`, Phase 3 entry/paid-launch governance and `INF-LIC-WP-001`. Passing it does not imply Phase 3 entry, paid-launch readiness or license-system completion.

**Behavioral contract.** The release path must establish:
1. integrity of release policy and authorization to publish the intended artifact;
2. consistent release/package identity and verifiable artifact hash and signing identity;
3. continuity of the signing key across eligible updates, with controlled custody and recovery arrangements;
4. delivery of the official Android installer hand-off to the device, with Android's required user consent; no silent installation assumption;
5. post-install verification that the installed package/version/signature corresponds to the intended release;
6. explicit handling of download, verification, installation and update failures;
7. preservation and recoverability of existing exam data through install/update/failure recovery, with no destructive fallback.

**Exit evidence.** A reproducible release-policy and artifact-integrity record; signing identity and continuity evidence; documented key custody/recovery readiness; real-device Android user-consent installer evidence; post-install identity/version verification; and failure/recovery evidence demonstrating exam-data preservation. A successful CI run, artifact upload/download or checksum alone is not proof of Android installation, update or recovery behavior. Hosting, signing-key availability and specialized release/security capability remain subject to the resource attestation in the charter.

## 6. TPL-WP-001 — protected template and page settings

**Ownership boundary.** TPL owns the protected school-template rules and the page/template settings explicitly assigned to it. E1 owns page/canvas geometry and coordinate behavior; Page Flow owns visual page distribution, overflow and continuation; PDF & Print owns output/print rendering and hand-off. TPL coordinates with these owners but does not absorb their semantics.

Protected-template identity, fixed regions and approved page settings must remain distinct from the application theme. Theme changes cannot move, resize, recolor as a document mutation, replace, or otherwise alter protected template geometry or document content. Page-setting changes must use E1-owned geometry and be reflected consistently through Page Flow and PDF/Print without a parallel or conflicting geometry authority.

**Local unresolved decisions.** `MS-046` remains open only for its stated decision about the exact editable header fields and template-owner consent; it does not block unrelated protected-template/page-setting work. `MS-073` remains open for its two stated decisions—grade-entry location and blank-template preservation—and must not be broadened to unrelated template, PDF, exam or UI behavior. No editable-field list or grade-entry policy is decided here.

**Exit evidence.** Demonstrate protected-region and template identity preservation; consistent page geometry across E1, Page Flow and PDF/Print; application-theme isolation; and explicit enforcement of only owner-approved editable regions. Record `MS-046` and `MS-073` as still open until their respective owner decisions are made.

## 7. INF-LIC ↔ Persistence — bounded early separation contract (W2/W3)

**Ownership.** Persistence owns the durability, integrity, backup and restoration of exam data. INF-LIC owns entitlement state and the `Trial / Base / Pro` entitlement distinction. Entitlement checks may govern access to licensed capabilities; they must not become authority over exam-data existence or integrity.

**Required separation behavior.**
- Expiry or downgrade must never delete, corrupt, rewrite, orphan or make exam data unrecoverable.
- On Trial expiry, the entitlement transition is to **read-only** access to existing exam data; it is not a data-deletion or destructive-lock operation.
- On Pro expiry, entitlement falls back to **Base**; the transition must not remove or corrupt exam data.
- Persistence must continue to preserve and restore exam data independently of License Center availability, entitlement expiry or commercial/admin workflows.

**Bounded proof and timing.** In W2/W3, prove the separation through a narrowly scoped entitlement-state transition and data-integrity check across existing data, restart and restore. This is an early bounded proof, not the License Center implementation and not a complete licensing/security acceptance. It must not wait for the full License Center planned for W5.

**Non-decisions.** This contract does not decide Offline Grace duration or any other `MS-068` policy; `MS-069` remains open and is not resolved by the bounded proof. No license schema, storage schema, clock policy, revocation mechanism or commercial rule is frozen here.

**Exit evidence.** Show that Trial expiry produces read-only access without data loss; Pro expiry produces Base entitlement without data loss; exam data remains durable and restorable across entitlement transitions and restart; and Persistence has no destructive dependency on INF-LIC or License Center availability.

## 8. Single-owner branch strategy

For a single owner operating from a phone, the approved future implementation strategy is one separate integration branch (for example, `dev/phase-2-v5`) only when implementation is explicitly authorized, plus a short-lived branch for each small, bounded slice. A slice branch is integrated only after its required CI checks are green and the change is reviewed against its stated scope. Keep `poc/e3-gate` and `poc/e5-gate` isolated as experiment branches; their exploratory work is not merged into production by default. Do not create long-lived branches for every engine. This records the branch strategy only and creates or changes no branch.

---

**Wave 0 status:** documentation only. No PoC has been run and no tests have been executed by this document. **IG-08: OPEN — not passed.** CH-L1 remains `PHASE HOLD`; all owner decisions and V0.3 / Phase 4 conflicts remain open.
