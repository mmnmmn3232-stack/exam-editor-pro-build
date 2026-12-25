# Supplementary Features & Requirements Inventory

## Document control

- Repository: `mmnmmn3232-stack/exam-editor-pro-build`
- Working branch: `docs/roadmap-preparation-package`
- Stage: D — Supplementary Features & Requirements discovery and indexing
- Prepared: 2026-12-26
- Status: **Submitted for Stage D closure-gate review — awaiting Project Owner approval**
- Purpose: Preserve supplementary requirements, source provenance, refinements, unresolved values, unavailable references and supersession rules discovered during Stage D. This is an input to Stage E, not the Master Scope Register and not an implementation plan.

## 1. Scope and evidence rules

1. This inventory consolidates the previously indexed sources and the approved D-01/D-02 findings. Existing source paths, refs, identifiers and blob SHAs are reused; long source documents are not copied wholesale.
2. A source audit/reconciliation report is evidence of what it inspected and concluded. It does **not** automatically turn every statement or proposal in that report into an owner-approved requirement.
3. Distinguish approved requirements/constraints from proposed or unresolved values, inaccessible evidence, and superseded instructions.
4. Existing cumulative inventory identifiers remain authoritative. D-01/D-02 labels are local trace labels for this document only; they do not create official INV/SRC identifiers.
5. This document does not establish implementation, conformance, runtime behavior, teacher acceptance, or release readiness.

## 2. Previously indexed source families — provenance reuse

The following families were already represented in the source register, the Phase C extraction, or the cumulative decision/feature inventory. This section records the coverage and controlling distinctions without reproducing their contents.

| Source family | Previously indexed references / provenance | Stage D disposition |
|---|---|---|
| Teacher feature requests (three features) | `INV-NEW-091`; source lineage `SRC-OLD-016`, `SRC-OLD-017`, `SRC-OLD-019` | Reuse existing records. No new teacher-feature identity was justified by D-01/D-02. |
| YouTube Source 01 | `INV-NEW-092`; Round-37 reconciliation | All eight packages are already represented. No ninth package or new feature ID. |
| YouTube Sources 02 and 03 | `INV-NEW-093`–`INV-NEW-096`; related coverage includes `INV-OLD-088`, `INV-OLD-089`, `INV-OLD-090`, `INV-OLD-116`, `INV-OLD-117`, and `INV-NEW-098` | Existing records remain canonical. D-01 supplies acceptance-detail refinements, not additional feature IDs. |
| Exam template layout requirements | `SRC-OLD-026` and `SRC-NEW-059`; `docs/requirements/EXAM_TEMPLATE_LAYOUT_REQUIREMENTS.md`, blob `bc9132ecf46e84b4d7aa4efbd0fcf32caf4a4fad` | Owner confirmed already indexed. No content re-read in D-02. Protected template constraints remain in force. |
| Functional requirements specification v1.2 | `REQUIREMENTS_SPEC_v1.2.md`, `SRC-OLD-058`, blob prefix `f2111fc2…` | Controlling functional-specification version identified by the owner. Reuse its existing source record; do not conflate it with v1.1. |
| Historical functional requirements specification v1.1 | `docs/requirements/REQUIREMENTS_SPEC.md`, `SRC-OLD-025` / `SRC-NEW-058`, blob `20bf11a6977187366d823523805e35c9335df4b4` | Historical v1.1 only. It is not a substitute for the controlling v1.2 source. |
| License Center product, entitlement and security | `INV-OLD-118`, `INV-OLD-119`, `INV-OLD-120`, `INV-NEW-100`; Build ADR-001 blob `817ab461be92e8b482a1b6fb7a8f2949d0b42fda` | Existing records cover Trial/Base/Pro, centralized entitlements, device policy, security, data protection, dashboard and zero-cost pilot target. D-02 adds detail to acceptance criteria only. |
| Remote release control and update | `INV-OLD-121`, `INV-OLD-122`, `INV-NEW-134`; Build ADR-002 blob `b8d868a56cbd2f3522d616d2153672daef4ae245` | Separate from License Center. The minimum remote release/update gate remains a Phase 2 prerequisite before the first public APK. |
| Known work issues and decision records | Previously indexed Issue #22 and #26 references; OER Issues #4–#16 and G3 #17–#20 were reviewed as issue/source records, not automatic teacher-feature approvals. | Reuse existing issue and decision provenance. Do not promote issue text or attachments to approved scope without an explicit decision and traceable disposition. |

### 2.1 Previously reviewed reconciliation reports

- Round 35: `docs/architecture/audits/ROUND-35_LEGACY_PHASE_SUPERSESSION_AND_ADR_RECONCILIATION.md`, blob `495c88ff6ec599a464bda84e0292a001ddbce9ff`.
- Round 36: `docs/architecture/audits/ROUND-36_VIDEO_SOURCE_02_03_FEATURE_COVERAGE_RECONCILIATION.md`, blob `72970366fee9e6147cd32a02ecc9f99b29dd9bc5`.
- Round 37: `docs/architecture/audits/ROUND-37_SOURCE01_AND_GRADE_ROADMAP_SUPERSESSION.md`, blob `55caa79f6bafb2d8161fff4b873e032a904a38e3`.
- Round 45: `docs/architecture/audits/ROUND-45_PHASE_GATE_AND_MONETIZATION_ADR_RECONCILIATION.md`, blob `8d2bed5ae366dba92d63676f0cbe80b4b715adf1`.

The reports are reconciliation evidence, not independent authorization to implement.

## 3. D-01 — Source 02/03 and Source 01 / Grade Grid reconciliation

D-01 was limited to Round 36 and Round 37. The owner approved all findings below. D36/D37 labels are document-local trace labels, not new cumulative inventory IDs.

| Trace ID | Item / refinement | Source and location | Nature | Previously covered? | Planning impact |
|---|---|---|---|---|---|
| D36-01 | Table column value mode must distinguish text from numeric. Numeric aggregation semantics remain undefined until explicitly decided. | Round 36, §2 and §4; Source 02 coverage crosswalk | Approved distinction; aggregation unresolved | Partial — existing table/column records, especially `INV-NEW-093` | Preserve the type distinction; do not specify numeric aggregation behavior by assumption. |
| D36-02 | Table panel affordances: title, help, back, number panel, add, confirm and cancel. | Round 36, §2; refinement mapping to `INV-NEW-093` / `INV-NEW-095` | Acceptance-detail refinement | Partial | Include these affordances when deriving acceptance criteria for the existing table workflow. |
| D36-03 | Preview tabs must distinguish first-page preview, second-page preview and final-sheet preview. | Round 36, §2; existing Source 03 coverage | Acceptance-detail refinement | Partial — `INV-NEW-093` / `INV-NEW-095` | Make preview states explicit in the existing workflow's acceptance criteria. |
| D36-04 | Relative insertion must cover above/below/right/left; distinguish creating an independent question from adding an element to an existing question. | Round 36, §2 and §4; `INV-NEW-096` | Requirement refinement | Partial | Preserve the two distinct operations and directional insertion semantics; do not collapse them into one action. |
| D36-05 | Opening exported PDF in an external app (Drive is an example) and sharing (WhatsApp is an example) are acceptance examples, not mandatory vendor dependencies. | Round 36, §2; `INV-NEW-096` | Requirement clarification / implementation boundary | Partial | Require platform-compatible open/share behavior without mandating named third-party applications. |
| D36-06 | Background selection includes predefined backgrounds and a white/blank background. | Round 36, §2; `INV-NEW-096` / `INV-NEW-098` | Acceptance-detail refinement | Partial | Carry both predefined and blank/white choices into existing background requirements. |
| D36-07 | Global page settings enumerate header, question box, seat number, frame, decorations, background decoration and light ruling, with application across all pages. | Round 36, §2; `INV-NEW-096` / `INV-NEW-098` | Requirement refinement | Partial | Preserve the all-pages propagation behavior and the explicit settings list. |
| D36-08 | Tapping the header to edit its text, font family and size is a constrained candidate; it does not authorize changing template geometry, font/color/placement/typography generally. | Round 36, §2–4; `INV-NEW-096` / `INV-NEW-098` | Candidate / constrained, owner-controlled | Partial; exact editable fields require controlling reference and owner confirmation | Do not treat this as broad template editing. Preserve the protected-template boundary pending precise confirmation. |
| D37-01 | Old Grade Grid instructions to replace Q14/Q21 with totals are superseded by the owner-approved 12-item matrix. | Round 37, §4; Grade Grid reconciliation | Supersession | Already represented in `INV-NEW-129` / `INV-NEW-133` | Explicitly exclude the old Q14/Q21 replacement rule from future scope derivation. |
| D37-02 | Physical template has six normal question rows. A seventh is theoretical Page Flow maximum only and is exceptional/manual in the upper writing area; no real question is hidden, removed or displaced to show totals. | Round 37, §4; owner-approved Grade Grid matrix | Approved constraint | Already represented in Grade Grid records | Preserve six-row physical capacity; do not invent a seventh printed row. |
| D37-03 | Multi-page local subtotal may use the next unused question slot only if one exists; whole-exam `الدرجة الكلية` belongs in the aggregate cell. | Round 37, §4; `INV-NEW-133` | Approved placement rule | Already represented | Carry forward the owner-approved placement; never displace an actual question. |
| D37-04 | Whether a three-page / 21-question global cap prohibits a fourth page remains unresolved. | Round 37, §5; `INV-NEW-152` | Unresolved limit | Yes — recorded as unresolved | Do not infer a fourth-page prohibition from tests or the three-page example. |
| D37-05 | Grade-entry UI location and the protected blank-handwriting-template conflict remain separate unresolved matters. | Round 37, §5; `INV-NEW-131` / `INV-NEW-132` | Unresolved conflicts | Yes — recorded | Keep both conflicts visible and separately owned; no silent template or UI decision. |

### 3.1 Grade Grid supersession rule

The old one-page/seven-slot and multi-page Q14/Q21 replacement instructions are superseded. The owner-approved 12-item matrix controls. Future scope extraction must not revive the old instructions, must not create a seventh printed question row, and must not hide, remove or displace a real question to make room for a subtotal or total.

## 4. D-02 — ADR and phase-gate reconciliation

D-02 read Round 35, Round 45 and the two exact Build ADR blobs. The owner approved the findings. The labels below are local trace labels only.

| Trace ID | Item / requirement | Source and location | Nature | Previously covered? | Planning impact |
|---|---|---|---|---|---|
| D02-01 | Activation codes require cryptographically secure generation with at least 128 bits of entropy; store only a secure hash/HMAC; rate-limit redemption; redeem atomically to prevent concurrent double-use. | Build ADR-001 §5, lines 92–105; Round 35 §3.2 | Approved security constraints | Partial — `INV-OLD-119` includes atomic redemption/replay protection | Add explicit security acceptance criteria to the existing License Center work package. |
| D02-02 | Signed certificates require a key identifier for signing-key rotation; per-installation device keys use Android Keystore; bind certificates to device public-key identity where policy requires. | Build ADR-001 §5, lines 96–101 | Approved security constraints | Partial — `INV-OLD-119` covers Ed25519 and Android Keystore | Detail certificate/key lifecycle and device-binding acceptance; do not assume IMEI/Android ID is sufficient. |
| D02-03 | Maintain immutable/auditable records for issuance, redemption, payment confirmation, device transfer, Pro activation/expiry, suspension and revocation. Device binding raises casual-sharing cost but is not absolute protection on compromised/rooted devices. | Build ADR-001 §5, lines 102–105 | Approved operational/security constraint | Partial — `INV-OLD-119` records audit/RBAC generally | Enumerate audit events and avoid claiming absolute anti-sharing protection. |
| D02-04 | Admin dashboard minimum functions include issuing Trial/Base codes, changing Base price, granting/renewing/expiring Pro, managing device limits/transfers, reviewing customers/redemptions, suspension/revocation, roles/permissions and operational/sales summaries. | Build ADR-001 §7, lines 119–132 | Approved product requirements | Partial — `INV-OLD-118` / `INV-NEW-100` record the dashboard at package level | Detail dashboard scope within the existing Phase 3 License Center package. |
| D02-05 | Offline grace of 30 days is a proposed initial value, not a final operational setting. Offline revocation cannot be immediate; time rollback checks are limited and do not claim perfect clock-tamper prevention. | Build ADR-001 §6, lines 107–117 | Proposed value plus approved limitations | Partial — `INV-OLD-119` records offline verification/grace | Keep duration unresolved until policy approval; retain offline and time-integrity limitations. |
| D02-06 | Remote policy response must carry the managed release/minimum-version policy and associated release metadata; stale or invalid responses require bounded handling. | Build ADR-002 §3, lines 30–45; Round 45 §4–6 | Approved release-control refinement | Partial — `INV-NEW-134` | Detail the remote policy contract and its failure behavior under the existing Phase 2 gate. |
| D02-07 | Update UX distinguishes mandatory from optional update; supports in-app download/progress, cancellation/retry/error handling, SHA-256/package/signature checks, official Android installer handoff and post-install version verification. | Build ADR-002 §§3–4, lines 30–56 | Approved release/update requirements | Partial — `INV-OLD-121` / `INV-NEW-134` | Derive explicit update acceptance cases; no silent install or OS-consent bypass. |
| D02-08 | Preserve package identity and signing continuity; manage versionCode/versionName; protect signing-key backup/recovery; make installation handoff safe and preserve app/data on failed installation, with controlled recovery/rollback. | Build ADR-002 §§4, 6–7, lines 47–110 | Approved release/continuity constraints | Partial — `INV-OLD-121` / `INV-NEW-134` | Add continuity and recovery acceptance criteria to Release Control. |
| D02-09 | Update service needs authenticated/owner-controlled policy changes, auditability, protected owner accounts, configuration/secret recovery and controlled release history/rollback. | Build ADR-002 §7, lines 84–110 | Approved operational/security requirements | Partial — `INV-NEW-134` | Detail operational controls for the existing remote update service. |
| D02-10 | Admin dashboard must be responsive and Arabic RTL-first. | Build ADR-001 §7, line 121 | Approved product requirement | Partial — general mobile-first Arabic RTL dashboard already recorded in `INV-OLD-118` / `INV-NEW-100` | Preserve explicit responsive and RTL-first acceptance. |
| D02-11 | Exam data is independent of license state. Trial expiry moves the app to read-only without deleting/corrupting exams and retains read/export/recovery access; Pro expiry returns the customer to Base. Supabase service-role credentials and signing secrets must never be exposed in browser, APK or repository. | Build ADR-001 §5, line 103 and §6, lines 114–117; `INV-OLD-118/119` | Approved data-protection and secret-handling constraints | Partial — core outcomes recorded; secret-exposure rule and exact separation need explicit acceptance | Preserve exam-data independence, read/export/recovery, Base fallback and strict secret isolation. |

## 5. Classification of outcomes

### 5.1 Approved requirements and constraints

- Existing teacher features and Source 01/02/03 capabilities remain governed by their existing canonical inventory records.
- Source 02/03 acceptance refinements in D36-01–D36-07 are carried into the relevant existing records; D36-08 remains constrained and requires precise owner/reference confirmation before being treated as editable-template scope.
- Grade Grid owner-approved 12-item matrix controls over superseded Q14/Q21 instructions. Six normal physical rows remain the template constraint.
- License Center remains a Phase 3 work package with centralized entitlements, admin-issued Trial, permanent Base, optional monthly/annual Pro, device management, security, audit and data protection.
- Remote Release & Update Gate remains a separate Phase 2 hard prerequisite before the first public APK.
- Phase 3 entry requires Phase 2 closure and explicit Project Owner opening. Paid activation has its own separate commercial-readiness gate and explicit owner authorization.
- Trial expiry does not delete exam data; it changes access to read-only while retaining the approved recovery/export access. Pro expiry returns to Base.
- The initial infrastructure stack is a zero-cost pilot target, not a guarantee of permanent free production availability; verify live quotas before provisioning and do not incur charges without authorization.

### 5.2 Unresolved values, proposals and owner decisions

| Item | Current status | Required handling |
|---|---|---|
| Offline grace = 30 days | Proposed initial value, not final | Do not hard-code or treat as approved final duration. |
| Header editing (D36-08) | Constrained candidate; exact editable fields/reference not fully settled | Keep protected-template boundary; require exact source and owner decision before expanding scope. |
| Numeric column aggregation (D36-01) | Semantics undefined | Do not assume sum/average/other aggregation. |
| Fourth page / global 21-question cap (D37-04) | Unresolved | Do not infer a fourth-page prohibition from a three-page test or example. |
| Grade-entry UI location and blank handwriting template (D37-05) | Separate unresolved conflicts | Preserve as separate owner decisions; do not silently resolve. |
| Detailed security/API/schema implementation | Acceptance/design details remain to be specified and gated | This inventory does not freeze APIs, schemas, algorithms or implementation. |
| Free-tier hosting quotas and availability | Time-sensitive operational facts | Revalidate at provisioning; zero-cost target is not a guarantee. |

### 5.3 Unavailable or unresolved sources

- Original YouTube video URLs and/or exact original source identities not present in the indexed records remain unavailable/unresolved. Preserve the recorded references and locations; no external link pursuit was authorized or performed in Stage D.
- External attachments and issue attachments not opened during the approved batches remain uninspected. Their contents must not be inferred from issue titles or surrounding discussion.
- Any source with unclear ownership, missing exact identity or inaccessible content remains explicitly unresolved; it is not treated as absent, approved or covered by assumption.

### 5.4 Conflicts and supersessions

| Conflict / superseded instruction | Controlling disposition | Planning safeguard |
|---|---|---|
| Phase 2.5 references | Phase 2.5 is abolished. | Do not revive a Phase 2.5 checkpoint or workstream. |
| Standalone Monetization-Ready Architecture checkpoint as a Phase 3 entry gate | Superseded; no such independent Phase 3 entry checkpoint is required. | Phase 3 entry is governed by Phase 2 closure and explicit owner opening. |
| Paid-launch readiness conflated with Phase 3 entry | Separate gates. | Commercial readiness controls paid activation, not Phase 3 entry. |
| Old Grade Grid Q14/Q21 total replacement rules | Superseded by owner-approved 12-item matrix. | Never hide, remove or displace real questions; do not invent a seventh printed row. |
| One-page seven-slot interpretation | Physical template capacity is six normal rows; seventh is theoretical Page Flow maximum only and exceptional/manual. | Keep physical template and theoretical Page Flow capacity distinct. |
| License Center conflated with remote release/update | Separate responsibilities and gates. | License Center is Phase 3; minimum remote release/update gate is Phase 2 prerequisite to public APK. |
| Historical requirements v1.1 conflated with v1.2 | v1.2 is controlling; v1.1 remains historical. | Preserve separate source IDs and exact provenance. |

## 6. Phase-gate and delivery boundaries

- Phase A: approved for continuation with the documented environment exception (no local Git working copy / no literal local `git fetch`).
- Phase B: approved by the Project Owner on 2026-12-24.
- Phase C: closed by the Project Owner on 2026-12-26 as **Pass with documented exceptions**, accepting Round 149 and Extraction §36. Its exceptions remain recorded; Round 058 and Round 144 remain closed.
- Phase D: source indexing and approved D-01/D-02 analysis complete; this document is submitted for the D closure-gate review. D is **not declared closed** before the owner approves its gate.
- Phase E (Master Scope Register) has **not** started.
- No Work Package decomposition (F), dependency network (G), prioritization/readiness/capacity (H), phase constraints (I), final readiness review (J), roadmap construction, final phase allocation, Phase 4 approval or implementation is authorized by this document.
- No code, tests, CI, build, APK, device operation, merge, base-branch mutation, cumulative inventory mutation, V5 change, methodology change or Run #1967 modification occurred as part of D closeout.

## 7. Stage D gate assessment submitted for owner review

**Assessment: Ready for closure-gate review — awaiting Project Owner approval.**

Evidence supporting submission:
1. The approved source index and D-01/D-02 batches were completed within their authorized source boundaries.
2. The owner confirmed the two additional requirements documents were already indexed, distinguishing historical v1.1 from controlling v1.2.
3. The owner approved D-01 and D-02 results and explicitly confirmed no further source batch is required.
4. Findings have been consolidated into the independent Stage D inventory with source provenance, coverage status, unresolved values, inaccessible evidence and supersession controls.
5. No unapproved implementation or phase transition has been inferred.

Documented exceptions and limits:
- Original YouTube URLs/source identities and uninspected external/issue attachments remain unavailable or unresolved.
- Some candidate values and decisions remain open as listed in §5.2.
- Existing source indexes and cumulative inventory are reused; Stage D did not conduct a fresh exhaustive semantic audit of every historical repository artifact, attachment or external source.
- The prior Stage A local-fetch environment exception and the Stage C documented exceptions remain in their original records and are not erased by this gate.

**Owner decision required:** Approve or reject Stage D closure with the documented exceptions. Only after explicit approval may Stage E — Master Scope Register — begin.
