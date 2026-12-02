# Phase 3 — Functional Implementation, Legacy Parity & Teacher Workflow Acceptance

**Branch:** `phase-2-engine-map`  
**Status:** CLOSED DOCUMENT — planning decisions only; Phase 3 is not opened.  
**Opening rule:** This document remains closed until Phase 3 is officially opened by the user or the user explicitly requests opening it.  
**Consolidation:** This is the single canonical Phase 3 roadmap. It consolidates Level 2, the three teacher-requested features, and YouTube Source 01 features. Do not maintain these work packages as separate Phase 3 documents.

## 1. Phase 3 role, entry gates, and execution model

Phase 3 is the functional implementation, legacy parity, and teacher-workflow acceptance phase. Level 1 was moved into Phase 2 as a Legacy Architectural Impact Review; Level 2 consumes Level 1 findings and must not repeat the architectural review from scratch unless new findings materially change architecture.

Phase 3 may open only after the approved Phase 2 closure criteria and required Phase 2 exit gates are satisfied, and the Project Owner explicitly opens Phase 3. Phase 2.5 is abolished. No standalone Monetization-Ready Architecture checkpoint is a Phase 3 entry gate. Commercial readiness remains a separate prerequisite for paid activation, not for opening Phase 3.

Implementation is incremental and dependency-driven; it does not wait for all seven engines or both specialist editors to finish:
- Flutter-native work proceeds as its responsible contracts stabilize.
- Math/WebView implementation starts when E3 contracts are stable.
- Chemistry/WebView implementation starts when E5 contracts are stable.
- Shared integration and regression checks run continuously.

## 2. Level 2 — Legacy functional implementation, parity, and acceptance

For each legacy feature identified and evidenced in the approved audit:
1. Refresh the feature-level legacy inventory where needed; do not restart Level 1.
2. Implement in the responsible engine/shared system or provide an approved equivalent/improvement.
3. Preserve legacy behavior, content, formatting, relationships, assets, and data where applicable.
4. Compare old and new workflows feature-by-feature and verify edge cases and cross-engine interactions.
5. Maintain traceability: legacy evidence → Level 1 architectural review → implementation/work package → acceptance test/evidence.
6. Record status accurately: implemented-but-untested, tested, handset-confirmed, PDF/print-verified, or unresolved. A button or UI presence alone is not parity evidence.
7. Close only when acceptance criteria and evidence are satisfied.

Level 2 is a Phase 3 implementation and acceptance workstream, not a separate project phase. Closure requires every legacy feature to be traced to implementation or approved equivalent; relevant save/reopen, persistence, assets, pagination, preview/PDF/print, integration and regression checks to pass; no legacy feature to be silently dropped; and user/device acceptance gaps to be explicitly recorded.

## 3. Teacher-requested features — early Phase 3 work packages

These three features have architecture/contracts preparation in Phase 2. Implement early in Phase 3 after the responsible contracts stabilize. They must remain visible as separate work packages and must not be skipped or displaced from their approved Phase 3 scope.

### 3.1 Image editing inside a question
Provide a dedicated image-edit mode for resizing and repositioning within the question field. On confirmation/exit, return to text-edit mode and lock the image against accidental touch movement; re-enter image editing only through explicit action. Acceptance covers bounds, cancel/confirm, interaction-state separation, save/reopen, and output/export behavior.

### 3.2 Move/swap questions
Move or swap complete question entities without losing text, formatting, images/assets, math/matrix, chemistry, geometry, child parts, options, marks, answer-key links, or other relationships. Renumber from canonical order and synchronize question-number/mark capsules and score-grid entries; recalculate totals as applicable. Acceptance includes multiple pages, boundaries, recovery/undo if supported, save/reopen, and output parity. No orphaned content or references.

### 3.3 Enlarge a character or text span
Allow independent enlargement of a selected character or text span (including early-grade letter-identification use) without resizing surrounding text. Preserve Arabic RTL/Bidi, mixed content, wrapping, selection, formatting, persistence, and reopen fidelity. This is a text-run/model capability, not a fragile visual overlay.

## 4. YouTube Source 01 features — eight implementation work packages

**Package name:** YouTube Source 01 features  
**Origin:** Capabilities collected from YouTube videos and reference material.  
These eight capabilities are distinct from the teacher-requested features and Level 1/Level 2 legacy checkpoints. Implement incrementally based on engine contracts, dependencies, and acceptance evidence.

1. **Question Builder (E7/shared contracts):** build question types, structure, options, subquestions, marks, and components.
2. **RTL Math Editor (E3):** specialist equation/notation editing with bounded WebView integration where required.
3. **Matrix Generator (E3):** create/edit matrices and insert into questions; canonical model remains Flutter-owned.
4. **Chemistry Editor (E5):** implement the approved F1–F4 release-one scope through C1 authoring orchestration, C2 formula processing, C3 equation/reaction processing and C4 scientific validation. Molecular-structure drawing, apparatus/experiment diagrams and advanced typed quantitative chemistry are separate L3-A candidates, not current release-one editors. WebView is optional and may be used only if the mandatory Phase 2 PoC proves a specific need; JSME is not a current F1–F4 dependency.
5. **Geometry Canvas (E4, coordinated with E1):** geometric objects, construction, measurement, and interactive editing while preserving Geometry and Page & Canvas ownership boundaries.
6. **Multi-Version Exams (E7/shared document model):** alternate exam forms and controlled question variation, preserving content, relationships, marks, and answer-key integrity.
7. **Header & Layout (E1/E7):** integration with the approved protected template only. No redesign or geometry/typography/color/placement change without explicit approval.
8. **A4 PDF Export & Print (shared system):** page mapping, A4 output, print fidelity, and output acceptance.

Each work package must have an explicit owner, dependencies, acceptance criteria, and evidence (tests, save/reopen, offline/recovery, assets, pagination, PDF/print as applicable). Phase 2 architectural preparation does not count as implementation completion.

## 5. WebView and technology boundaries

- Flutter remains the application foundation and owns canonical exam data, state, persistence, assets, page composition, and PDF/print orchestration.
- WebView is permitted only in E3 Math & Matrix and E5 Chemistry, invoked when needed.
- Local/offline assets and bounded specialist-editor integration are required; JavaScript must not become the canonical application/data owner.
- The Phase 2 WebView gate for E3/E5 (PoC/integration feasibility, local/offline assets, lifecycle, structured-data round trip, recovery/error handling, Android performance/resource use) is mandatory and must be completed, documented, and dispositioned before Phase 2 closes. Full feature implementation remains Phase 3 work.
- Do not expand WebView to other engines.

## 5.1 E5 scope alignment — owner-approved redesign (2026-11-30)

The current E5 implementation package is governed by the C1–C4/F1–F4 redesign in the central functional audit register. Do not interpret the older phrase “structure editing” in the original YouTube feature list as a current release-one requirement. The current Phase 3 E5 work package is formula/equation/question authoring and scientific validation; specialized molecular structures remain L3-A unless separately approved.

The E5 Phase 2 technology gate must be completed and dispositioned before Phase 2 closes. It evaluates whether a renderer/specialist surface is needed for the current formula/equation scope; it does not force WebView adoption. If Flutter-native rendering meets the acceptance corpus, record WebView as unnecessary for E5 release one. See `PHASE-2_CHEMISTRY_ENGINE_RESEARCH.md` and `PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md` for the current candidate and evidence rules.

## 6. Protected template and multi-page total behavior

The approved header and grade template are protected. Header & Layout means integration with the existing template, not redesign. No unapproved geometry, font, color, typography, or placement changes.

The approved multi-page total behavior applies only to exams with more than one page:
- One-page exams retain the existing template and all seven question slots unchanged.
- Two-page exams: on the final page, replace Q14's final question slot with the overall-exam-total area.
- Three-page exams: on the final page, replace Q21's final question slot with the overall-exam-total area.
- The penultimate score-grid cell on the final page is labeled **المجموع**; the final cell displays the overall exam total value.
- Exact Arabic wording for the overall-total value label remains undecided and must not be selected without approval.
- No extra circle/line beneath the grid; no unrelated template redesign.

This behavior remains paired with Issue #22 — question grade inputs — under **GRADING_AND_MULTI_PAGE_TOTAL**. Its implementation is held for the first applicable handset build and must not be advanced before the Project Owner's explicit notice. Phase 3 must also have been opened and its relevant contracts stabilized. Neither component may be skipped or separated from the other. Acceptance includes page capacity, numbering, grade-entry counts, aggregation, persistence/reopen, and PDF/print.

## 7. Cross-work-package acceptance and evidence

For every package, verify relevant combinations of:
- correct engine/shared ownership and dependency integration;
- content, formatting, relationships, assets, and data integrity;
- save/reopen, persistence, offline behavior, and recovery;
- pagination, preview, PDF/print output and fidelity;
- cross-engine interactions, regression, and handset confirmation where required.

Evidence and status must be recorded per package. Do not claim completion without acceptance evidence.

## 8. Protected decisions and deferred scope

- Flutter remains canonical; WebView is confined to E3/E5.
- The approved header/grade template cannot be changed without prior explicit user approval, except the specifically approved final-page total-cell semantics above.
- Multi-page overall total is not a one-page behavior.
- Phase 2.5 is abolished and is not a phase, workstream, checkpoint, or gate. Formerly proposed work is assigned to Phase 2 or Phase 3 according to its nature and approved scope.
- Future school-management modules remain outside Phase 3 exam-editor parity.

## 9. Document control

This is the single closed planning document for Phase 3. Decisions and requirements may be appended without opening the phase or authorizing implementation. Phase 3 begins only when the user explicitly starts it or requests this document to be opened.


## 10. YouTube Source 02 features — table editor and edit confirmation (2026-11-22)

These are the approved features extracted from YouTube Source 02. Planning additions only; they do not open Phase 3 or authorize implementation before the phase gates.


### 10.1 Dedicated table object/editor
Build an editable table object inside an exam. Scope includes:
- choose rows and columns on creation; add/remove rows or columns after creation;
- column actions: insert before a selected column, delete, copy to clipboard, replace from clipboard;
- individual-cell editing with explicit confirm/cancel;
- numeric aggregation only where its behavior is confirmed and tested;
- table borders (color/thickness), corner rounding, background, cell typography (family/size/weight/color), alignment, spacing/padding;
- insert/place the table or selected content relative to surrounding content (top/right/left/bottom);
- dedicated table/object tool panel;
- page preview, zoom, and first/second-page preview;
- preserve RTL, document coordinates, editability, save/reopen, pagination and PDF/print output.

Engine/system ownership: E1 Page & Canvas (object positioning, selection, placement, viewport/preview), E2 Arabic Text (cell text, RTL/Bidi and typography), E7 Exam & Question (table semantic object and content integration), and shared PDF & Print (deterministic page/output fidelity). E6 Assets only if table cells later support media. Exact interaction/API boundaries are finalized through Phase 2 contracts and Phase 3 design review. Do not infer unverified details from video frames.


### 10.2 Shared edit-pencil confirmation interaction
Do not open edit mode from a single tap on an object. Selection shows a pencil/edit affordance; pressing that affordance is the explicit confirmation that opens edit mode. Apply consistently to text, images, tables and question objects. For “صل”, retain the same confirmation interaction, while its detailed editing controls and behavior remain pending the user's future reference video.

This shared interaction is an early Phase 3 prerequisite for editing work packages, after E1/E2/E7 interaction contracts stabilize.


### 10.3 First exam-creation screen
The first screen requires only the PDF filename (required). Subject and grade are chosen later from within the app. Do not treat PDF filename as an exam-name field or require subject/grade on the first screen.


### 10.4 Implementation timing and dependency order
After Phase 2 closure and explicit Phase 3 opening, start these as early Phase 3 native Flutter work as their contracts stabilize. Establish the shared edit-pencil interaction before building individual edit flows. The table editor is early Phase 3 across E1/E2/E7 and PDF & Print; it does not depend on Math/Chemistry WebView unless a verified dependency arises. Detailed “صل” implementation remains gated on reviewing the user's later video. These additions must be tracked in this single Phase 3 roadmap, not separate documents.


### 10.5 Source 02 Section 2 — explicit column operations work package

The unified Source 02 list's Section 2 is tracked here as a distinct set of Phase 3 column-level interactions within the table-editor package. This clarifies and expands the column actions already listed in 10.1; it does not duplicate or replace the overall table-editor package:
- independently select a specific column and visibly identify its position/index (the exact display convention remains a design detail to validate);
- insert a new column before the selected column;
- delete the selected column;
- copy the complete selected column to the clipboard as a reusable structured unit, not text-only content;
- replace a target column with structured column content from the clipboard;
- preserve/reuse copied column data without manually re-entering it;
- support text and numeric cell values within the column and numeric aggregation only when its behavior is confirmed against the source and tested.

Acceptance must verify correct target-column identity, row/cell alignment, data preservation on copy/replace, invalid/empty clipboard handling, save/reopen, RTL/content fidelity, undo/recovery if supported, and pagination/PDF/print integrity. Do not infer an aggregation rule from ambiguous footage or implement an unverified numeric behavior. Phase 3 remains a closed planning document; this addition does not open the phase.

### 10.6 Source 02 — matching-question workflow and feature completion list

**Universal rule (user-approved):** The editing method and explicit edit-confirmation interaction must be consistent across **all question types**. A single tap selects an object; it does not open edit mode. Selection reveals the pencil/edit affordance, and pressing that affordance is the explicit action to enter edit mode. Apply the common model to text, images, tables and question objects, while allowing content-specific controls. Verify this across all supported question types—not just «صل».


**Implementation work items from the unified visual/audio extraction (avoid duplicating the table foundation and explicit column-operation work already listed in 10.1 and 10.5; these are additive clarifications):**
- Matching question («صل»): create its question/header content, insert a two-column matching table, set row/column counts (example shown: two columns and five rows), and add rows from the table's bottom add control.
- Add/insert question content or objects relative to nearby content using above/below/right/left placement where the workflow supports it; delete selected objects; extend question paragraphs/elements with add controls; confirm or cancel edits.
- Table/column/row formatting controls: palette-based background choice and clear/no-color; border thickness and color; corner rounding; text direction; font family, size, weight/thickness and color; element dimensions/length; inside/outside spacing and per-side spacing (right/left/top/bottom/all), including numeric fields and slider controls.
- Table editor screen affordances: title entry, help, back, editing tools, numeric input/keypad, add, confirm and cancel. Implement behavior only where verified; icons alone do not imply additional undocumented capabilities.
- Paper navigation and preview: first/second page tabs, final paper preview and zoom. Ensure edited content appears in preview and output.

**Acceptance and evidence:** Test creation, selection/edit/confirm/cancel, table sizing, add-row, independent column/row/element targeting, formatting and spacing, copy/replace and deletion as applicable; save/reopen and recovery; consistent edit-mode interaction across every supported question type; RTL; pagination; preview; PDF/print fidelity; and preservation of data/style/assets/relationships. Track test evidence, not just UI presence. Any unclear option (including numeric aggregation) remains unimplemented until its semantics are confirmed.



### 10.7 Source 03 — common exam editor controls and page workflow (2026-11-22)

**Source:** Video visual inspection and audio transcript. These are Phase 3 functional implementation items; the universal editing-interface rule above applies to every question type.

Implement and acceptance-test the following:
- Add a new independent question from the bottom floating action button and save it; distinguish this from adding a paragraph/element to the current question.
- Add a paragraph/element to an existing question using long-press on the preceding paragraph/element and relative insertion below/right/left (support above/below/left/right where the shared insertion contract and verified workflow allow).
- PDF viewing: open the exam PDF, select a page for viewing, open it in another supported app including Drive, and offer direct print and system share actions.
- Share the exam through WhatsApp and other supported share targets.
- Adjust page/display scale to fit different phone screens using the display-size control; keep display scale distinct from document/page dimensions. Test awkward values and layout readability (video examples include 1000, 1250, 1550, 1600 and values above 2200; treat these as examples, not mandatory preset values).
- Zoom in the editor and preview the written exam inside the app.
- Provide predefined backgrounds and a blank/white background option; white is the preferred official-exam presentation in the source.
- Navigate between pages with controls and swipe gestures.
- Page settings: show/hide header, question box, seat number, decorative frame, header decoration and background decoration; optionally apply light page ruling. The source specifies these settings affect all pages, not just the current page.
- Edit the header by tapping it; support header text entry (example: school name), font-family selection and font-size changes, including reducing the size. Confirm exact editable header fields/markers against the reference before treating them as broader functionality.

**Acceptance/evidence:** verify selection and explicit edit-entry behavior is consistent across all question types; insertion target and placement; settings propagation across every page; display scale and zoom; swipe/button navigation; PDF page selection, external open, print and sharing; background selection; header editing; persistence/reopen; preview and PDF/print fidelity. Do not infer undocumented settings from icons alone.


## 11. Commercialization work package — License Center

**Source of truth:** [ADR-001 — License Center, Entitlements & Monetization-Ready Architecture](ADR-001-LICENSE-CENTER-AND-MONETIZATION.md).  
**Placement:** Phase 3 implementation work package, after core editor contracts and data-protection behavior are stable, and before paid public launch. This does not create a fourth phase and does not replace legacy parity or teacher-workflow acceptance.

### 11.1 Deliverables
1. Mobile-first Arabic RTL web administration dashboard usable from the owner's phone.
2. License API and database for trial codes, permanent Base licenses, Pro monthly/annual entitlements, customers, devices and audit events.
3. Admin-issued one-time Trial codes with configurable duration/device limit and server-started expiry.
4. One-time paid Base activation codes that create permanent, non-expiring Base licenses.
5. Pro grant/renewal/expiry controls; expiry returns the customer to Base.
6. Per-license configurable device limits and controlled device transfer/revocation.
7. Flutter integration for first activation, local certificate verification, entitlement checks and trial-expired read-only behavior.
8. Direct APK distribution support and documented release/update integrity.
9. Security, offline, backup/restore, data recovery and regression acceptance evidence.

### 11.2 Initial implementation target
Target 7–10 working days for a usable MVP after Phase 3 prerequisites, repository access and service accounts are ready. This is a planning estimate, not a guaranteed delivery date. It excludes Phase 2/2.5 work and external service delays.

Initial no-cost pilot stack target:
- GitHub for source control.
- Cloudflare Pages for the dashboard.
- Cloudflare Workers for the license API.
- Supabase PostgreSQL/Auth for relational data and administrator identity.
- Ed25519 signed license certificates and Android Keystore device keys.

No billing method, paid upgrade, custom domain, or automatic charge is to be enabled. Free-tier quotas, inactivity behavior and current availability must be verified before provisioning. A zero-cost pilot is the target; permanent free production availability is not guaranteed.

### 11.3 Commercial and data rules
- Initial payment is manual/local; an administrator confirms receipt before issuing a Base code or granting Pro.
- Base is paid once and does not expire by time.
- Pro is optional and initially monthly or annual.
- Trial is by administrator-issued code only; expiry switches to read-only, preserving exam reading and export/recovery access.
- Pro expiry removes Pro-only entitlements only.
- User exam data is never deleted because Trial or Pro expires.
- No payment gateway, in-app checkout, advertising SDK, or separate Android admin app is required for the first MVP.

### 11.4 Acceptance gates
Test one-time redemption, code replay/concurrency, trial expiry, permanent Base behavior, Pro expiry fallback, configurable device caps, transfer/revocation, signed-certificate tampering, offline grace, administrator authorization/audit, backup/restore, and preservation of user data. Verify that all seven engines consult the central Entitlements service rather than duplicating license/payment logic.
