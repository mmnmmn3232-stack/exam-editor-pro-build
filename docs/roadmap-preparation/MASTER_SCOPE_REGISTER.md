# NOON — Master Scope Register
## Stage E approved output — Stage F traceability updated

**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Branch:** `docs/roadmap-preparation-package`  
**Stage:** E closed — Master Scope Register; Stage F coverage linkage  
**Status:** E CLOSED — Pass with documented exceptions; F register linked (Round 155).  
**Register version:** Round 153 scope baseline; WP coverage linkage Round 155 (2026-12-26).

## 1. Authority and merge boundary

This register merges only the following approved outputs:

| Input | Path | Blob SHA |
|---|---|---|
| Phase B — Architecture & Functional Reference Analysis | `docs/roadmap-preparation/ARCHITECTURE_FUNCTIONAL_REFERENCE_ANALYSIS.md` | `d9048508fa974769e773b4b4be48e59be73729a0` |
| Phase C — Existing Phase Scope Extraction, §36 | `docs/roadmap-preparation/EXISTING_PHASE_SCOPE_EXTRACTION.md` | `4633a95bf8c775e485587553ebd3da7a804ab305` |
| Phase D — Supplementary Features & Requirements Inventory | `docs/roadmap-preparation/SUPPLEMENTARY_FEATURES_REQUIREMENTS_INVENTORY.md` | `224144d263b1e5315bed076085cb47b456601228` |

The methodology `NOON_ROADMAP_PREPARATION.md` remains immutable (blob `8d60c13f260fc53ca032660fd59e968f7aa42bbc`). No new code inspection, source queue, external-source investigation or implementation audit was performed. References are preserved as provenance, not promoted into new approvals.

## 2. Four independent classifications

Each row independently records:

- **Nature:** `Fact` | `Requirement` | `Decision` | `Proposal` | `Evidence`.
- **Review:** `Pending Review` | `Accepted` | `Rejected` | `Superseded`.
- **E execution:** `Not Started` | `Ready` | `Blocked` | `In Progress` | `Completed`.
- **Disposition:** `Candidate for Work Package` | `Covered by Work Package` | `Deferred` | `Out of Scope` | `Duplicate` | `Superseded` | `Pending Decision`.

The Stage F Work Package Register is now created. Exactly the 63 former `Candidate for Work Package` rows carry `Covered by Work Package` and one explicit WP-ID each. All 3 `Deferred`, 12 `Duplicate`, 4 `Superseded` and 6 `Pending Decision` rows retain their prior dispositions and have no WP-ID.

### 2.1 C execution-state relationship — not equivalence

C's five evidence states remain distinct: `Not Implemented`, `Partially Implemented`, `Implemented but Unverified`, `Completed and Sufficiently Verified`, and `Requires Correction or Completion`. They are not synonyms for E's workflow statuses. This interpretation aid is not an automatic mapping:

| C state | Possible E handling | Rule |
|---|---|---|
| Not Implemented | Not Started | Only if execution has not begun. |
| Partially Implemented | In Progress | If work is demonstrably underway; otherwise Blocked if a prerequisite prevents progress. |
| Implemented but Unverified | Blocked or In Progress | Keep verification gaps explicit; never Completed. |
| Completed and Sufficiently Verified | Completed | Only for the exact bounded item and evidence scope. |
| Requires Correction or Completion | Blocked or In Progress | Blocked if a prerequisite is unmet; In Progress if corrective work is underway. |

## 3. Consolidated master register

### 3.1 Architecture — seven engines, five shared systems and Phase 2 foundations

| ID | Requirement / item | Architectural owner | Source / location | Nature | Review | E execution | Disposition | WP-ID | Preliminary association (not a WP) | Rationale / required decision |
|---|---|---|---|---|---|---|---|---|---|
| MS-001 | E1 — Page & Canvas: page space, coordinates, transforms, selection, interaction and drawing. | E1 | V5 §4.1; B §2.1; C §36.1 P3-E1 | Requirement | Accepted | In Progress | Covered by Work Package | E1-WP-001 | Document Core; Page Flow; PDF & Print | Approved scope; production integration and acceptance remain incomplete. |
| MS-002 | E2 — Text: canonical text model, TextBlock/TextRun, shaping, BiDi, Arabic/English, measurement and precise layout. | E2 | V5 §4.2; B §§2.1,4.2; C §36.1 P3-E2 | Requirement | Accepted | In Progress | Covered by Work Package | E2-WP-001 | E1; Page Flow; PDF & Print | Specification accepted; implementation, parity, integration and PDF evidence remain open. |
| MS-003 | E3 — Mathematics & Matrix: typed mathematical source, parsing, validation and structured representation. | E3 | V5 §4.3; B §§2.1,4.2; C §36.1 P3-E3 | Requirement | Accepted | Blocked | Covered by Work Package | E3-WP-001 | E1; Core; Command & History; Persistence | Technology/parser/renderer gate remains open; CAS deferred and WebView not mandatory. |
| MS-004 | E4 — Geometry: geometric objects, relations, constraints, validation and E1 coordinate integration. | E4 | V5 §4.4; B §§2.1,4.2; C §36.1 P3-E4 | Requirement | Accepted | In Progress | Covered by Work Package | E4-WP-001 | E1; Core; Page Flow; PDF & Print | Dynamic geometry engine not proven complete; 3D editing is not a current commitment. |
| MS-005 | E5 — Chemistry: formulae, equations, reactants/products, coefficients, symbols and scientific validation. | E5 | V5 §4.5; B §§2.1,4.2; C §36.1 P3-E5; D §2 | Requirement | Accepted | Blocked | Covered by Work Package | E5-WP-001 | E2; Core; Persistence; PDF & Print | Release One scope C1–C4/F1–F4 accepted; curriculum, technology and renderer gates remain open. |
| MS-006 | E6 — Assets: AssetId, metadata, references, integrity, lifecycle, import, deletion and recovery. | E6 | V5 §4.6; B §§2.1,3.4; C §36.1 P3-E6 | Requirement | Accepted | In Progress | Covered by Work Package | E6-WP-001 | Persistence; Core; PDF & Print | Ownership contracts accepted; production lifecycle, migration, storage, restore and device/print evidence remain open. |
| MS-007 | E7 — Exam & Question: exam/question/part/group identity, ordering, grades and semantic relationships. | E7 | V5 §4.7; B §§2.1,4.2; C §36.1 P3-E7 | Requirement | Accepted | In Progress | Covered by Work Package | E7-WP-001 | E1; E2; Core; Page Flow | Partial behaviors exist; complete typed model, migration, integration and acceptance not established. |
| MS-008 | Document Core: document source of truth, identity, immutable snapshots, candidate validation and accept/reject authority. | Document Core | V5 §5.1; B §§2.2,3.1; C §36.1 P3-S1 | Requirement | Accepted | Blocked | Covered by Work Package | SYS-DC-WP-001 | All engines; Command & History; Persistence | Core is sole authority for accepting the complete document; no-bypass and final evidence remain open. |
| MS-009 | Command & History: command lifecycle, reversible changes, Undo/Redo, cancellation, restoration and history publication. | Command & History | V5 §5.2; B §§2.2,3.1–3.2; C §36.1 P3-S2 | Requirement | Accepted | Blocked | Covered by Work Package | SYS-CH-WP-001 | Core; Persistence | Production PHASE HOLD; obligations IG-01–IG-08 remain open. |
| MS-010 | Persistence: durable storage of accepted candidates, Revision/CAS, transactions, backup, restore and crash recovery. | Persistence | V5 §5.3; B §§2.2,3.4; C §36.1 P3-S3 | Requirement | Accepted | In Progress | Covered by Work Package | SYS-PER-WP-001 | Core; Command & History; E6 | Production atomicity, asset integrity and complete recovery not proven; retention/deletion policy needs decision. |
| MS-011 | Page Flow: measurement, content extent composition, pagination, continuation, overflow and reflow. | Page Flow | V5 §5.4; B §§2.2,3.3; C §36.1 P3-S4 | Requirement | Accepted | In Progress | Covered by Work Package | SYS-PF-WP-001 | E1; E2; E7 | L1 partial/L2 unmet; PF-CF-01–09 open and PF-E6 conditional. |
| MS-012 | PDF & Print: PDF selection/parsing/page extraction, output composition, PDF handling, printing and handoff. | PDF & Print | V5 §5.5; B §§2.2,3.3; C §36.1 P3-S5; Round 030 | Requirement | Accepted | In Progress | Covered by Work Package | SYS-PDF-WP-001 | E1; E2; E6; Page Flow; Core | L1 partial/L2 unmet; snapshot/resource consistency, renderer and physical-print acceptance remain open. |
| MS-013 | Phase 2 E1 minimum: bounded page space, coordinates, viewport/camera, drawing, selection, hit-test, pointer routing, move/resize/bounds, Core and persistence. | E1 | C §36.2 E1 minimum real Page & Canvas | Requirement | Accepted | Blocked | Covered by Work Package | E1-WP-001 | E1; Core; Persistence; PDF & Print | Run #34 does not prove production integration, Android/PDF acceptance or E1→E2 approval. |
| MS-014 | E3 Phase 2 technology/feasibility gate: typed source, parser/renderer, operations, validation, offline use, PoC and feasibility evidence. | E3 | C §36.2 E3 gate; B §4.2; MS-061 | Requirement | Accepted | Blocked | Covered by Work Package | E3-WP-001 | E3; E1; Core; Persistence; PDF & Print | Primary gate record; MS-061 duplicate retains detailed provenance; corpus, round-trip, Android, PDF, performance and licensing evidence incomplete. |
| MS-015 | E5 Phase 2 technology/curriculum gate: C1–C4/F1–F4, typed source, scientific/curriculum evidence, renderer feasibility and bounded PoC. | E5 | C §36.2 E5 gate; Round 090; D Round 37; MS-063 | Requirement | Accepted | Blocked | Covered by Work Package | E5-WP-001 | E5; E2; Core; Persistence; PDF & Print | Primary gate record; MS-063 duplicate retains provenance; curriculum and renderer evidence open. |
| MS-016 | Future Compatibility: stable IDs, versioned payloads, non-destructive migration, source/layout separation, bounded extensions, managed assets and deterministic output. | Cross-system; Core/E6 by domain | C §36.2 Future Compatibility; B §4.2 | Requirement | Accepted | In Progress | Covered by Work Package | SYS-DC-WP-001 | Core; E6; Persistence; E1–E7 | Foundation matrix exists; traceability, technical contracts and owner review incomplete. |
| MS-017 | Phase 2 exit gate: boundaries/contracts, recovery, technology, data, renderer, performance, legacy parity and owner acceptance evidence. | Architecture / Cross-system | C §36.2 Phase 2 exit gates; B §§2–4 | Decision | Accepted | Blocked | Covered by Work Package | GOV-WP-001 | All engines; shared systems; technology gates | Phase 2 remains open; audit completion, PoC or green CI alone cannot satisfy exit. |
| MS-018 | Legacy Checkpoint Level 1: architectural impact review of legacy functions and required adaptation, without claiming full parity. | Cross-feature / Engine owners | C §36.2 Legacy Checkpoint L1; MS-043 | Requirement | Accepted | In Progress | Covered by Work Package | LEG-WP-001 | E1–E7 and shared systems | Primary L1 record; MS-043 duplicate pointer. Review does not prove every adaptation is implemented. |

### 3.2 Teacher-facing features — Teacher Features, YouTube 01/02/03, Test/Exam, Grade Grid, Legacy Parity, Template

| ID | Requirement / item | Architectural owner | Source / location | Nature | Review | E execution | Disposition | WP-ID | Preliminary association (not a WP) | Rationale / required decision |
|---|---|---|---|---|---|---|---|---|---|
| MS-019 | Teacher feature: edit an image inside a question while preserving asset identity, references and integrity. | E6, with E7/E1 | C §§36.2–36.3; INV-NEW-091; D §2 | Requirement | Accepted | Not Started | Covered by Work Package | TCH-WP-001 | E1; E6; E7; Persistence | Defined teacher capability; no accepted production implementation established. |
| MS-020 | Teacher feature: move or swap a complete question while preserving identity, relationships and ordering. | E7 | C §§36.2–36.3; INV-NEW-091 | Requirement | Accepted | Not Started | Covered by Work Package | TCH-WP-001 | E7; Command & History; Page Flow | Handle question as a semantic unit, not unrelated visual elements. |
| MS-021 | Teacher feature: enlarge a selected text span inside a question without bypassing E2 ownership. | E2, with E7 | C §§36.2–36.3; INV-NEW-091 | Requirement | Accepted | Not Started | Covered by Work Package | TCH-WP-001 | E2; E7; E1; Page Flow | Behavior, integration and production acceptance not established. |
| MS-022 | YouTube Source 01: Question Builder — construct question content and elements. | E7 | C §36.3; D §2; INV-NEW-092; Round 37 §4 | Requirement | Accepted | Not Started | Covered by Work Package | E7-WP-001 | E7; E1; E2; Core | One of eight Source 01 packages; integrated implementation not proven. |
| MS-023 | YouTube Source 01: RTL Math — enter/edit mathematical content with Arabic direction support. | E3, with E2 | C §36.3; INV-NEW-092; Round 37 §4 | Requirement | Accepted | Blocked | Covered by Work Package | E3-WP-001 | E3; E2; Core; PDF & Print | Depends on E3 technology gate and Arabic text compatibility. |
| MS-024 | YouTube Source 01: Matrix — create and edit mathematical matrices. | E3 | C §36.3; INV-NEW-092; Round 37 §4 | Requirement | Accepted | Blocked | Covered by Work Package | E3-WP-001 | E3; E1; Core; Persistence | Depends on E3 typed model, validation and rendering. |
| MS-025 | YouTube Source 01: Chemistry — insert and edit chemical formulae and equations. | E5 | C §36.3; INV-NEW-092; Round 37 §4; D §2 | Requirement | Accepted | Blocked | Covered by Work Package | E5-WP-001 | E5; E2; Core; PDF & Print | Release One C1–C4/F1–F4; curriculum and renderer gates remain open. |
| MS-026 | YouTube Source 01: Geometry — create and edit geometric figures and relationships. | E4, with E1 | C §36.3; INV-NEW-092; Round 37 §4 | Requirement | Accepted | In Progress | Covered by Work Package | E4-WP-001 | E4; E1; Core; Page Flow | Separate semantic geometry from generic workspace transforms. |
| MS-027 | YouTube Source 01: Multi-Version Exams — create variants preserving identity, differences and relationships. | E7 with shared systems | C §36.3; INV-NEW-092; Round 37 §4 | Requirement | Accepted | Not Started | Covered by Work Package | E7-WP-001 | E7; Core; Persistence; Command & History | Package present in Source 01; implementation and integration not established. |
| MS-028 | YouTube Source 01: Header & Layout — header and paper layout within protected-template boundaries. | E1 / Presentation, with PDF & Print | C §36.3; INV-NEW-092; Round 37 §4; D36-08 | Requirement | Accepted | In Progress | Covered by Work Package | TPL-WP-001 | E1; PDF & Print; design system | Accepted package; header editing constrained, no general template redesign. |
| MS-029 | YouTube Source 01: A4 PDF Export & Print — produce A4 output and print path. | PDF & Print | C §36.3; INV-NEW-092; Round 37 §4 | Requirement | Accepted | In Progress | Covered by Work Package | SYS-PDF-WP-001 | PDF & Print; E1; E2; E6; Page Flow | Output fidelity and physical-print acceptance remain open. |
| MS-030 | YouTube Source 02: table editing with rows, columns and cells, distinguishing text-value and numeric-value modes. | E7, with E1/E2 | INV-NEW-093–095; Round 36 §§2,4; D36-01 | Requirement | Accepted | Not Started | Covered by Work Package | E7-WP-003 | E7; E1; E2; Page Flow | Table capability required; numeric aggregation semantics remain separately unresolved. |
| MS-031 | Table panel controls: title, help, back, number pad, add, confirm and cancel. | E7 / Editor Presentation | Round 36 §2; D36-02 | Requirement | Accepted | Not Started | Covered by Work Package | E7-WP-003 | E7; editor UI | Acceptance detail for table workflow, not an independent duplicate feature. |
| MS-032 | Table previews: first-page tab, second-page tab and final-paper preview. | E7; Page Flow; PDF & Print | Round 36 §2; D36-03 | Requirement | Accepted | Not Started | Covered by Work Package | E7-WP-003 | E7; Page Flow; PDF & Print | Preview states distinct; final-paper preview not inferred from a single-page preview. |
| MS-033 | YouTube Source 02: matching-question creation and linking items with structured relation editing. | E7 | INV-NEW-093–095; Round 36 §2; D-01 | Requirement | Accepted | Not Started | Covered by Work Package | E7-WP-001 | E7; E1; Core | Separate functional package from data tables, despite shared source family. |
| MS-034 | YouTube Source 03: general editor controls and insertion of a new question or element into an existing question. | E7, with E1 | INV-NEW-096; Round 36 §2; D36-04 | Requirement | Accepted | Not Started | Covered by Work Package | E7-WP-001 | E7; E1; Command & History | Keep standalone-question creation distinct from adding an element to an existing question. |
| MS-035 | Directional insertion: insert above, below, left or right. | E1, with E7 | Round 36 §2; D36-04 | Requirement | Accepted | Not Started | Covered by Work Package | E7-WP-001 | E1; E7; Page Flow | Four directions remain explicit, not collapsed into generic insertion. |
| MS-036 | Open exported PDF externally and share it; Drive/WhatsApp are examples, not mandated dependencies. | PDF & Print | INV-NEW-096; Round 36 §2; D36-05 | Requirement | Accepted | Not Started | Covered by Work Package | SYS-PDF-WP-001 | PDF & Print; Android integration | Platform-compatible open/share behavior, no vendor lock-in. |
| MS-037 | Ready-made backgrounds with explicit white/blank background option. | E1 / Presentation, with PDF & Print | INV-NEW-096/098; Round 36 §2; D36-06 | Requirement | Accepted | Not Started | Covered by Work Package | TPL-WP-001 | E1; PDF & Print; design system | Both ready-made and blank/white choices are required. |
| MS-038 | Global page settings: header, question box, seat number, frame, decorations, background decoration and light ruling across all pages. | E1 / Presentation, with Page Flow/PDF | INV-NEW-096/098; Round 36 §2; D36-07 | Requirement | Accepted | Not Started | Covered by Work Package | TPL-WP-001 | E1; Page Flow; PDF & Print | Apply across every page, not only the first page. |
| MS-039 | Test/Exam creation: type, grade, filtered subject, period, unique name and editable project independent of PDF. | Exam Management; E7 | C §36.3; INV-NEW-097; Run #1967 | Requirement | Accepted | In Progress | Covered by Work Package | E7-WP-002 | Exam Management; E7; Persistence | Core behavior visible in Run #1967; 30-day deleted-item retention, permanent deletion and independent PDF retention not proven. |
| MS-040 | Resolve grade-catalog conflict between exam-creation selector and broader grade catalog. | Exam Management / Project Owner | C §36.3; INV-NEW-097; MS-083 | Proposal | Pending Review | Blocked | Pending Decision | — | Exam Management; curriculum settings | Primary pending owner decision; MS-083 duplicate pointer. Define authoritative catalog and final grade range. |
| MS-041 | Grade Grid: grades tied to logical question identity, dynamic numbering, cross-page distribution, aggregation, persistence/migration and protected template geometry. | E7, with Page Flow/PDF | C §36.3; INV-NEW-129/133/152; D37-02/03 | Requirement | Accepted | In Progress | Covered by Work Package | E7-WP-002 | E7; Page Flow; Persistence; PDF & Print | Partial Run #1967 behavior; full 12-item matrix integration and physical-print acceptance not proven. |
| MS-042 | Legacy Checkpoint L2: functional parity and teacher acceptance across workflows, persistence, assets, numbering, PDF, printing and device. | Cross-feature / Engine owners | C §36.3 Legacy Checkpoint L2; INV-NEW-090 | Requirement | Accepted | Not Started | Covered by Work Package | LEG-WP-001 | E1–E7; five shared systems; teacher features | Distinct from technical L2 maturity; full parity matrix and teacher acceptance not established. |
| MS-043 | Legacy Checkpoint L1 architectural impact review record. | Cross-feature / Engine owners | C §36.2 L1; MS-018 | Evidence | Accepted | In Progress | Duplicate | — | MS-018 | Duplicate of MS-018; retain source pointer, do not count a second L1 scope item. |
| MS-044 | Protected school template: preserve geometry, element positions and visual identity; no broad customization without explicit decision. | E1 / Presentation, with PDF & Print | V5 §§2,4.1; C §36; D §§3,5 | Decision | Accepted | Ready | Covered by Work Package | TPL-WP-001 | E1; design system; PDF & Print | Controlling constraint on header editing and personalization. |
| MS-045 | Global header/page-setting detail already represented in central template-settings scope. | E1 / Presentation | INV-NEW-096/098; Round 36 §2; D36-07; MS-038 | Requirement | Accepted | Not Started | Duplicate | — | MS-038 | Duplicate of MS-038; retain provenance; disposition aligned with duplicate register. |
| MS-046 | Constrained header editing: text, font family and size only, subject to exact reference and template-owner approval. | E1 / Presentation | Round 36 §§2–4; D36-08; INV-NEW-096/098; MS-070 | Proposal | Pending Review | Blocked | Pending Decision | — | E1; design system; PDF & Print | Primary pending decision; MS-070 duplicate pointer. Exact reference/fields required; no general geometry, color, placement or typography changes. |

### 3.3 Operations, security, release and commercial model

| ID | Requirement / item | Architectural owner | Source / location | Nature | Review | E execution | Disposition | WP-ID | Preliminary association (not a WP) | Rationale / required decision |
|---|---|---|---|---|---|---|---|---|---|
| MS-047 | Remote Release & Update Gate: remote policy, minimum version, update mode, APK download/integrity, Android handoff and recovery. | Infrastructure / Release Control | C §36.2; INV-NEW-134; ADR-002; D02-06–09 | Requirement | Accepted | Blocked | Covered by Work Package | INF-REL-WP-001 | Infrastructure; Android; persistence as needed | Mandatory Phase 2 gate before first public APK; complete service/workflow not proven. |
| MS-048 | Release-policy contract: latest/minimum version, update mode, notes, APK URL/hash and stale/invalid response handling. | Infrastructure / Release Control | Build ADR-002 §3 lines 30–45; Round 45 §§4–6; D02-06 | Requirement | Accepted | Not Started | Covered by Work Package | INF-REL-WP-001 | Remote Release & Update Gate | Required response contract; no final API/schema asserted here. |
| MS-049 | Update UX: mandatory/optional update, in-app download, progress, cancel/retry/errors, Android installer handoff and post-install verification. | Infrastructure / Release Control | Build ADR-002 §§3–4 lines 30–56; D02-07 | Requirement | Accepted | Not Started | Covered by Work Package | INF-REL-WP-001 | Remote Release & Update Gate; Android | No silent installation or bypass of Android user consent. |
| MS-050 | Release integrity/continuity: SHA-256, package/signature identity, applicationId, versionCode/versionName, signing-key backup, recovery and rollback. | Infrastructure / Release Control | Build ADR-002 §§4,6–7; D02-08 | Requirement | Accepted | Not Started | Covered by Work Package | INF-REL-WP-001 | Remote Release & Update Gate; key security | Signing continuity and data preservation after failed install are acceptance requirements. |
| MS-051 | Update-service security: authorized policy changes, protected owner accounts, auditability, config/secret recovery, release history/rollback. | Infrastructure / Release Control | Build ADR-002 §7 lines 84–110; D02-09 | Requirement | Accepted | Not Started | Covered by Work Package | INF-REL-WP-001 | Remote Release & Update Gate; Security | Operational/security requirements, not merely an update screen. |
| MS-052 | License Center: Trial/Base/Pro, codes, customers, devices, activation, renewal, expiry, suspension, revocation and recovery. | Infrastructure / License & Entitlement | C §36.3; INV-OLD-118–120; INV-NEW-100; ADR-001 | Requirement | Accepted | Not Started | Covered by Work Package | INF-LIC-WP-001 | License & Entitlement; Admin Dashboard; Persistence | Phase 3 scope; production licensing service/API/admin console not established. |
| MS-053 | Responsive Arabic RTL-first admin dashboard for code issuance, Base pricing, Pro, devices, customers, roles and reports. | Infrastructure / Admin Dashboard | Build ADR-001 §7 lines 119–132 (esp. 121); D02-04/10 | Requirement | Accepted | Not Started | Covered by Work Package | INF-LIC-WP-001 | License Center; responsive layout; design system | Belongs to License Center; no second admin system. |
| MS-054 | Activation codes: CSPRNG ≥128 bits, Hash/HMAC storage, rate limiting and atomic redemption. | Infrastructure / License Security | Build ADR-001 §5 lines 92–105; D02-01 | Requirement | Accepted | Not Started | Covered by Work Package | INF-LIC-WP-001 | License Center; Security | Security acceptance requirements for code lifecycle. |
| MS-055 | Device-key/certificate identity, Android Keystore, signing Key ID/rotation and certificate binding to device public key. | Infrastructure / License Security | Build ADR-001 §5 lines 96–101; D02-02 | Requirement | Accepted | Not Started | Covered by Work Package | INF-LIC-WP-001 | License Center; Security | Define key/certificate lifecycle; IMEI/Android ID alone is insufficient. |
| MS-056 | Audit issuance, redemption, payment, device transfer, Pro activation/expiry, suspension and revocation; document device-binding limits. | Infrastructure / License Security | Build ADR-001 §5 lines 102–105; D02-03 | Requirement | Accepted | Not Started | Covered by Work Package | INF-LIC-WP-001 | License Center; Security; Audit | Device binding deters casual sharing but is not absolute against compromised devices. |
| MS-057 | Exam data independent of license: Trial expiry becomes read-only without deletion; Pro expiry falls back to Base. | Persistence / License & Entitlement | Build ADR-001 §§5–6 lines 103,114–117; D02-11; MS-084 | Requirement | Accepted | Not Started | Covered by Work Package | SYS-PER-WP-001 | Persistence; License Center; export/recovery | Primary requirement; MS-084 duplicate provenance. Expiry must not destroy exam data. |
| MS-058 | Never expose Supabase service-role credentials or signing secrets in browser, client APK or repository. | Infrastructure / Security | Build ADR-001 §5 line 103; D02-11 | Requirement | Accepted | Not Started | Covered by Work Package | INF-LIC-WP-001 | Security; License Center; Remote Release & Update | Secrets require server-side/protected isolation; UI hiding is insufficient. |
| MS-059 | Trial/Base/Pro model, permanent Base and monthly/yearly Pro options under approved licensing policy. | Infrastructure / License & Entitlement | Build ADR-001; INV-OLD-118–120; INV-NEW-100; C §36.3 | Decision | Accepted | Ready | Covered by Work Package | INF-LIC-WP-001 | License Center | Product direction accepted; commercial/admin implementation not established. |
| MS-060 | Free-tier infrastructure is initial pilot target, not permanent-free promise; recheck quotas/cost before hosting. | Infrastructure / Operations | D §5.1; ADR-001 | Fact | Accepted | Ready | Covered by Work Package | INF-LIC-WP-001 | License Center; Remote Release & Update Gate | Quotas/pricing change; no permanent guarantee. |

### 3.4 Gates, technical decisions, constraints, supersessions and evidence

| ID | Requirement / item | Architectural owner | Source / location | Nature | Review | E execution | Disposition | WP-ID | Preliminary association (not a WP) | Rationale / required decision |
|---|---|---|---|---|---|---|---|---|---|
| MS-061 | E3 technology gate detailed record: parser/renderer, corpus, offline, round-trip, Android, PDF, performance and licensing evidence. | E3 | C §36.2 E3 gate; B §4.2; MS-014 | Requirement | Accepted | Blocked | Duplicate | — | MS-014 | Duplicate of MS-014; retain detail/source pointer; one E3 gate counted. |
| MS-062 | CAS for E3 deferred; do not require CAS before demonstrated need and feasibility. | E3 | B §§2.1,4.2; C §36.1 P3-E3 | Decision | Accepted | Ready | Deferred | — | E3 | Deferred; do not reintroduce as release prerequisite without new owner decision. |
| MS-063 | E5 technology/curriculum gate detail: scientific/curriculum evidence, renderer feasibility, typed source and bounded PoC. | E5 | C §36.1 P3-E5; §36.2 gate; D Round 37; MS-015 | Requirement | Accepted | Blocked | Duplicate | — | MS-015 | Duplicate of MS-015; retain provenance; one E5 gate counted. |
| MS-064 | JSME not mandatory for Release One; WebView not mandatory for chemistry engine. | E5 | C §36.1 P3-E5; §36.2 gate; Round 37 §5 | Decision | Accepted | Ready | Deferred | — | E5 | Optional/deferred technology choices, not mandatory dependencies. |
| MS-065 | 3D operation is not part of current Geometry commitment; future compatibility does not imply a 3D editor. | E4 | B §§2.1,4.2; C §36.1 P3-E4 | Decision | Accepted | Ready | Deferred | — | E4 | Do not expand Geometry to 3D without separate scope decision. |
| MS-066 | PDF import ownership: selection/parsing/page extraction/rasterization are PDF & Print; E6 owns generated page-image asset lifecycle. | PDF & Print, with E6 | C §36.4 item 1; Round 030; Functional Register §§9.2.3,9.3.1,9.3.4 | Decision | Accepted | Ready | Duplicate | — | MS-012; MS-006 | Duplicate ownership clarification; retain Round 030 provenance and responsibility split. |
| MS-067 | Long-question pagination: move whole question if remainder insufficient; split only if taller than full printable page, at paragraph/line boundaries, preserving identity/order/content. | Page Flow, with E7/E2 | C §36.3; §36.4 item 2; Round 041; Functional Register CF-06 | Requirement | Accepted | Blocked | Covered by Work Package | SYS-PF-WP-001 | Page Flow; E7; E2; PDF & Print | Accepted requirement; Round 041 does not prove implementation. |
| MS-068 | Offline Grace duration of 30 days. | Infrastructure / License & Entitlement | Build ADR-001 §6 lines 107–117; D02-05 | Proposal | Pending Review | Blocked | Pending Decision | — | License Center | Thirty days is initial proposal, not final policy; owner must approve or replace it. |
| MS-069 | Offline limits: revocation not immediate on disconnected devices; clock tampering cannot be prevented absolutely. | Infrastructure / License & Entitlement | Build ADR-001 §6; D02-05; MS-068 | Fact | Accepted | Ready | Duplicate | — | MS-068 | Duplicate supporting constraint for Offline Grace decision; retain rationale, no second disposition item. |
| MS-070 | Header-edit candidate: text/font family/size only, exact reference and template-owner approval. | E1 / Presentation | Round 36 §§2–4; D36-08; INV-NEW-096/098; MS-046 | Proposal | Pending Review | Blocked | Duplicate | — | MS-046 | Duplicate of MS-046; retain D36-08 provenance and limitations. |
| MS-071 | Define numeric aggregation semantics for table columns. | E7 | D36-01; Round 36 §§2,4; INV-NEW-093 | Proposal | Pending Review | Blocked | Pending Decision | — | MS-030 | Owner must define sum, average or another operation before acceptance. |
| MS-072 | Decide whether fourth page is prohibited and whether global 21-question cap applies. | E7; Page Flow | D37-04; Round 37 §5; INV-NEW-152 | Proposal | Pending Review | Blocked | Pending Decision | — | MS-041; MS-011 | Three-page/21-question examples do not prove fourth page prohibition; explicit decision required. |
| MS-073 | Resolve grade-entry UI location and blank handwriting-template conflict as two separate questions. | E7, with E1/PDF & Print | D37-05; Round 37 §5; INV-NEW-131/132 | Proposal | Pending Review | Blocked | Pending Decision | — | MS-041; MS-044 | Owner must separately decide UI input location and blank-template protection. |
| MS-074 | Phase 3 opens only after Phase 2 closure and explicit Project Owner authorization. | Project Owner / Architecture | C §36.3 Phase 3 gate; D §5.1 | Decision | Accepted | Blocked | Covered by Work Package | GOV-WP-002 | Phase gates | Governance gate, not authorization to begin Phase 3 now. |
| MS-075 | Paid-launch readiness is separate from opening Phase 3. | Project Owner / Infrastructure | Round 35; Round 45; D §5.4 | Decision | Accepted | Ready | Covered by Work Package | GOV-WP-002 | License Center; Commercial Operations | Payment readiness is not Phase 3 entry; Phase 3 opening is not paid-launch approval. |
| MS-076 | Phase 2.5 abolished; do not revive checkpoints/packages as independent project phase. | Project Owner / Architecture | Round 35; Round 45; D §5.4 | Decision | Superseded | Completed | Superseded | — | Phase gates | Abolished; preserve historical references only. |
| MS-077 | Standalone Monetization-Ready Architecture is not Phase 3 entry gate. | Project Owner / Architecture | Round 45; D §5.4 | Decision | Superseded | Completed | Superseded | — | Phase gates; License Center | Commercial readiness governs paid activation, not Phase 3 entry. |
| MS-078 | Legacy Grade Grid instructions replacing Q14/Q21 with total/aggregate row. | E7 / Grade Grid | Round 37 §4; D37-01; INV-NEW-129/133 | Decision | Superseded | Completed | Superseded | — | MS-079; MS-080 | Replaced by owner-approved 12-item matrix; old substitution logic is not controlling. |
| MS-079 | Controlling Grade Grid: six normal question rows; seventh is theoretical Page Flow capacity/exceptional manual only; never displace a real question for totals. | E7, with E1/Page Flow | Round 37 §4; D37-02; owner-approved 12-item matrix | Decision | Accepted | In Progress | Covered by Work Package | E7-WP-002 | MS-041; MS-044 | Current controlling rule replacing old Q14/Q21 instructions. |
| MS-080 | Multi-page local subtotal only in next unused question slot if one exists; whole-exam total in aggregate cell. | E7 | Round 37 §4; D37-03; INV-NEW-133 | Decision | Accepted | Ready | Covered by Work Package | E7-WP-002 | MS-041 | Approved placement; cannot displace a real question. |
| MS-081 | Historical functional requirements specification v1.1. | Cross-feature / Requirements Governance | REQUIREMENTS_SPEC.md; SRC-OLD-025/SRC-NEW-058; blob 20bf11a6977187366d823523805e35c9335df4b4 | Evidence | Superseded | Completed | Superseded | — | MS-082 | Historical traceability only; not controlling. |
| MS-082 | Functional requirements specification v1.2 is controlling reference. | Cross-feature / Requirements Governance | REQUIREMENTS_SPEC_v1.2.md; SRC-OLD-058; blob prefix f2111fc2… | Requirement | Accepted | Ready | Covered by Work Package | GOV-WP-001 | Engines/features as applicable | Controlling version; do not merge with or replace by v1.1. |
| MS-083 | Grade-catalog conflict detail: exam selector versus broader grade catalog. | Exam Management / Project Owner | C §36.3; INV-NEW-097; MS-040 | Proposal | Pending Review | Blocked | Duplicate | — | MS-040 | Duplicate of MS-040; retain source pointer; one owner decision remains. |
| MS-084 | Exam data independent of license state, including Trial read-only and Pro-to-Base fallback. | Persistence / License & Entitlement | Build ADR-001 §6; D02-11; MS-057 | Requirement | Accepted | Not Started | Duplicate | — | MS-057 | Duplicate of MS-057; retain D02-11 detail and provenance. |
| MS-085 | Run #34: successful CI for bounded E1 minimum-core only; no proof of merge, production, device or PDF acceptance. | E1 / Evidence Governance | C §36.2; §36.4 item 3; Round 017 | Evidence | Accepted | Completed | Duplicate | — | MS-013 | Evidence pointer merged into MS-013; CI success does not prove device/PDF acceptance. |
| MS-086 | Run #1967: frozen baseline at Commit 217a9cb4169d6d64522e8ecfdbcd16417408a039; only recorded behaviors are evidenced. | Cross-feature / Evidence Governance | C §36.4 item 4; Round 149 | Evidence | Accepted | Completed | Duplicate | — | MS-039; MS-041; MS-042 | Evidence pointer only; no Phase 3 or untested device/PDF/print completion claim. |
| MS-087 | Shared-system architectural ownership audit completion is an audit artifact, not implementation of the systems. | Architecture / Cross-system | B §§2.2,7; C §36.2; Functional Register §18 | Evidence | Accepted | Completed | Duplicate | — | MS-008–MS-012 | Attach audit evidence to five system records; do not upgrade implementation status. |
| MS-088 | Central Theme System: three independent theme modes and centralized theme ownership; preserve Settings ownership boundaries, primary bottom navigation and visibility while Settings is open, with Complaints/Feedback between Home and Settings. Settings must not duplicate Paper Formatting, Question Management or Editor controls; future engine/system settings may be clearly non-operative placeholders. Reconcile One UI 8 inspiration with NOON identity and protected exam-document/PDF/print surfaces. UI-first sequencing remains separate from engine/system roadmap; no phase reallocation or code authorization. | Central Theme System / Application UI; Project Owner for sequencing | C §20.1–20.7; Rounds 023/035/048 context; Central Theme plan blob f22d36f8fa55da938ebc12154ae558eb11572916 | Requirement | Accepted | In Progress | Covered by Work Package | UI-WP-001 | Central Theme; Settings; bottom navigation; UX/accessibility audit | Independent UI-first stream; internal phases differ from project phases; engines/systems remain paused until its gate; implementation requires separate approval. |

## 4. Duplicate consolidation

The six requested pairs are normalized with the first ID as primary and the second retained as a `Duplicate` row:

| Primary | Duplicate | Consolidation |
|---|---|---|
| MS-014 | MS-061 | E3 technology/feasibility gate; MS-061 retains detailed source provenance. |
| MS-015 | MS-063 | E5 technology/curriculum gate; MS-063 retains detailed source provenance. |
| MS-018 | MS-043 | Legacy Checkpoint L1; MS-043 retains its evidence pointer. |
| MS-040 | MS-083 | Grade-catalog conflict; one owner decision remains under MS-040. |
| MS-046 | MS-070 | Constrained header editing; D36-08 provenance retained. |
| MS-057 | MS-084 | Exam-data independence from licensing; D02-11 detail retained. |

Additional duplicate rows:
- MS-045 → MS-038: global header/page settings.
- MS-069 → MS-068: offline verification constraints supporting the one Offline Grace decision.
- MS-066 → MS-012 and MS-006: Round 030 PDF-import ownership split.
- MS-085 → MS-013: bounded Run #34 evidence.
- MS-086 → MS-039 / MS-041 / MS-042 as applicable: frozen Run #1967 evidence only.
- MS-087 → MS-008–MS-012: shared-system audit evidence, not implementation.

Duplicate pointers retain provenance and detail but do not create extra unique scope records.

## 5. Supersessions

| ID | Superseded subject | Controlling interpretation |
|---|---|---|
| MS-076 | Phase 2.5 | Abolished; historical references only. |
| MS-077 | Standalone Monetization-Ready gate for Phase 3 entry | Paid-launch readiness is separate from Phase 3 entry. |
| MS-078 | Old Grade Grid Q14/Q21 replacement scheme | Owner-approved 12-item matrix, MS-079 and MS-080. |
| MS-081 | Requirements v1.1 | Requirements v1.2, MS-082, is controlling. |

## 6. Six pending owner decisions

| Primary ID | Decision required | Reason |
|---|---|---|
| MS-040 | Select authoritative grade catalog and final grade range for exam creation. | Current selector and broader catalog conflict; MS-083 is duplicate pointer. |
| MS-046 | Approve exact editable header fields and reference. | Text/font-family/size candidate requires exact reference and template-owner approval; MS-070 duplicate. |
| MS-068 | Approve or replace proposed 30-day Offline Grace. | Thirty days is only an initial proposal. |
| MS-071 | Define numeric table aggregation semantics. | Sum, average or another operation is not owner-decided. |
| MS-072 | Decide whether a fourth page is prohibited and whether a global 21-question cap applies. | Three-page examples/tests do not prove fourth-page prohibition. |
| MS-073 | Decide grade-entry UI location and, separately, preservation of blank handwriting template. | UI placement and paper-template conflict are distinct decision aspects. |

## 7. Explicit coverage-gap review

`Covered` means represented in this register from B/C §36/D; it does not mean implemented or production-accepted.

| Coverage domain | Result | Qualification |
|---|---|---|
| E1–E7 | Covered | Seven engine records and bounded Phase 2/3 scope included. |
| Five shared systems including PDF & Print | Covered | Exactly five; PDF & Print is not an eighth engine or sixth shared system. |
| Phase 2 minimums and technical gates | Covered | E1 minimum, E3/E5 gates, future compatibility and Phase 2 exit gate included. |
| Three Teacher Features | Covered | Image editing, whole-question move/swap and text-span enlargement included. |
| YouTube Source 01 — eight packages | Covered | Eight packages; no ninth package created. |
| YouTube Source 02 | Covered with pending decision | Table, panel, previews and matching-question workflow included; numeric aggregation pending. |
| YouTube Source 03 | Covered | Controls, directional insertion, PDF open/share, backgrounds and global page settings included. |
| Test/Exam Creation | Covered with pending decision | Lifecycle included; grade catalog conflict pending under MS-040. |
| Grade Grid | Covered; old rules superseded | Owner-approved 12-item matrix controls; Q14/Q21 replacement superseded. |
| Legacy Checkpoint L1/L2 | Covered | L1 consolidated to one primary record; L2 functional parity remains separate. |
| Template & Personalization | Covered with pending decision | Protected template/global settings included; header editing pending. |
| Remote Release & Update Gate | Covered | Phase 2 hard prerequisite before first public APK. |
| License Center and ADR-001 | Covered | Licensing, dashboard, codes, devices, offline constraints and data independence included. |
| ADR-002 and release security | Covered | Policy, UX, signing continuity and operational security included. |
| Security / secret isolation | Covered | Credential and signing-secret isolation explicit. |
| Round 030 | Covered | PDF import ownership retained as duplicate evidence, not a new package. |
| Round 041 | Covered | Long-question pagination included; implementation unverified. |
| Offline Grace 30d | Covered with pending decision | Proposal visible; not final policy. |
| Header Edit | Covered with pending decision | Constrained candidate only; scope and approval open. |
| Numeric Aggregation | Covered with pending decision | Semantics unresolved. |
| Fourth-page / 21-question cap | Covered with pending decision | No prohibition inferred from examples. |
| Grade-entry UI / blank template | Covered with pending decision | Separate decision aspects retained. |
| Phase 2.5 | Covered as superseded | Abolished; not revived. |
| Old Grade Grid rules | Covered as superseded | Q14/Q21 replacement logic not controlling. |
| Requirements v1.1 vs v1.2 | Covered as supersession | v1.1 historical; v1.2 controlling. |
| Central Theme / UI-first / Settings navigation | Covered | MS-088 includes independent theme modes, Settings ownership, bottom-nav constraints and sequencing boundary. |

## 8. Central Theme and UI-first sequencing boundary

MS-088 is included from C §20 (Rounds 023/035/048 context). It is a separate approved UI-first/Central Theme workstream, not an eighth engine, sixth shared system or reassignment of Phase 2/Phase 3 engine scope. Its internal phases must not be conflated with project phases. The three independent theme modes, Settings ownership boundaries, visible bottom navigation and Complaints/Feedback position are preserved. One UI 8 remains design inspiration while NOON's existing visual identity and protected exam-document/PDF/print surfaces remain protected. Engines and shared systems remain paused under this sequencing; this register does not authorize code implementation.

## 9. Actual disposition statistics

Counts below are computed from the 88 numbered rows in this file, including retained duplicate pointers. They are mutually exclusive and sum to the total:

| Disposition | Count |
|---|---:|
| Covered by Work Package | 63 |
| Candidate for Work Package | 0 |
| Deferred | 3 |
| Duplicate | 12 |
| Superseded | 4 |
| Pending Decision | 6 |
| **Total records** | **88** |

- **Unique non-duplicate records:** 76.
- **Duplicate pointer rows:** 12.
- **Superseded rows:** 4.
- **Pending owner decisions:** 6 (six primary decisions; duplicate pointers do not increase this number).

## 10. Stage E closure and Stage F traceability state

**Output:** `docs/roadmap-preparation/MASTER_SCOPE_REGISTER.md`  
**E:** CLOSED — `Pass with documented exceptions` by explicit Project Owner approval in Round 154.  
**F:** Work Package coverage linkage recorded in Round 155; closure gate is submitted for Project Owner review.  
**Work Package Register:** `docs/roadmap-preparation/WORK_PACKAGE_REGISTER.md`; 22 WPs; blob SHA to be recorded in Round 155 progress entry.

Exactly 63 rows were converted from `Candidate for Work Package` to `Covered by Work Package`, each with one WP-ID. The 3 Deferred, 12 Duplicate, 4 Superseded and 6 Pending Decision rows retain their dispositions unchanged and have no WP-ID. The six pending decisions remain MS-040, MS-046, MS-068, MS-071, MS-072 and MS-073.

The Master Scope Register does not establish a dependency network, final priority, final phase allocation, execution order, roadmap, Phase 4 authorization or implementation plan. No code, tests, CI, build, APK, device, merge, V5, frozen Run #1967 or protected branch was modified.
