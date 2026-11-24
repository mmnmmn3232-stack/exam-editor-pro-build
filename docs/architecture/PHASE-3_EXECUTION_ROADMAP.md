# Phase 3 — Functional Implementation, Legacy Parity & Teacher Workflow Acceptance

**Project:** Exam Editor Pro  
**Status:** Not started  
**Entry requirement:** Formal Phase 2 closure, formal Phase 2.5 closure, and signed Monetization-Ready Architecture checkpoint  
**Primary objective:** Turn the approved seven-engine architecture into a complete, integrated, tested editing product; achieve required legacy functional parity and teacher-workflow acceptance; and complete the administration/licensing capability before paid launch.

---

## 1. Phase 3 scope principles

1. Phase 3 implements the production functionality that Phase 2 deliberately limited to contracts, research, and bounded PoCs.
2. Phase 2's minimum E1 Page & Canvas foundation is the starting point, not the completed editor.
3. E1–E7 retain separate responsibilities and use the shared Document Core, command/history, persistence, asset, and output contracts.
4. The official approved exam template remains protected. No template geometry, artwork, color, typography, or placement changes without explicit owner approval.
5. Existing exam data must remain readable and recoverable. No silent reinterpretation of Schema v1.
6. A successful build or CI run is not equivalent to handset, PDF, print, legacy-parity, or teacher-workflow acceptance.
7. The free pilot remains fully editable and does not require subscriptions or activation codes. Paid activation is a separate owner-approved release decision.

## 2. Workstream A — Complete production implementation of E1–E7

### A1. E1 — Page & Canvas Engine

Build on the accepted Phase 2 minimum real E1 implementation. Phase 2 acceptance is a minimum usable foundation only; it does not close E1 or replace the complete production work below.
- complete production page workspace and multi-page scene management;
- robust camera, zoom, pan, and viewport transforms;
- selection, hit testing, gesture routing, drag, resize, snapping/alignment, and layer ordering;
- stable interaction with text and other engine-owned elements;
- protected/locked template elements and safe editing boundaries;
- performance for large documents and multiple pages;
- complete lifecycle, undo/redo, save/restore, and regression behavior.

Advanced tools such as rotation, lasso selection, and other design-surface capabilities are implemented only where approved requirements and the Phase 2/2.5 scope require them.

### A2. E2 — Text Engine

Implement the complete editable text experience:
- typed paragraphs and text runs;
- Arabic RTL, English LTR, mixed BiDi, digits, punctuation, brackets, and shaping;
- font family, size, weight, color, alignment, line height, spacing, and paragraph behavior;
- cursor, selection, keyboard/IME, clipboard, partial formatting, and editing lifecycle;
- long-text wrapping, measurement, font fallback, and stable layout;
- Arabic kashida behavior without glyph distortion or broken boundaries;
- independent character/span sizing while preserving RTL/BiDi and wrapping;
- persistence/reopen fidelity and consistent PDF output.

### A3. E3 — Mathematics & Matrix Engine

Implement the approved mathematical authoring workflow:
- editable structured mathematical source, not image-only output;
- fractions, roots, powers, subscripts, symbols, and compound expressions;
- matrix construction, row/column changes, cell editing, resizing, persistence, and insertion into questions;
- Flutter-owned canonical data and controlled integration with any approved renderer;
- offline operation, error recovery, accessibility/interaction expectations, and PDF fidelity.

WebView use remains bounded to E3 and must follow the Phase 2/2.5 approved decision and security/lifecycle constraints.

### A4. E4 — Geometry Engine

Implement semantic educational geometry, distinct from E1's general canvas interaction:
- points, lines, segments, rays, circles, arcs, polygons, triangles, angles, labels, and measurements;
- construction operations, intersections, constraints, dependent points, and provenance;
- explicit angle direction and coordinate-frame semantics;
- robust scale-aware numerical tolerances and degenerate-input handling;
- deterministic geometry results, hit/snap contracts, and PDF rendering;
- educational editing workflows approved for the product.

Do not adopt a third-party package as the correctness authority unless its source, behavior, tests, licensing, and SDK compatibility pass the approved gates.

### A5. E5 — Chemistry Engine

Implement the approved chemistry authoring scope:
- formulas, subscripts, superscript charges, states of matter, arrows, reaction conditions, and balanced equations;
- approved school-level organic structures where in scope;
- editable chemical source/model and stable persistence;
- Flutter integration, offline behavior, error recovery, and PDF output.

WebView use remains bounded to E5 and must follow the approved Phase 2/2.5 decision and lifecycle/security constraints.

### A6. E6 — Assets Engine

Implement the complete asset lifecycle:
- stable Asset IDs independent of temporary file paths;
- import from gallery, camera, and files;
- interrupted-picker recovery, validation, durable private storage, metadata, and checksums where approved;
- original/edited asset handling;
- reference tracking and safe deletion;
- backup, restore, portability between devices, missing-file handling, and corruption recovery;
- image editing integration with questions and PDF output.

### A7. E7 — Exam & Question Engine

Implement the complete semantic exam/question workflow:
- typed question models, subquestions, options, answer components, marks, and relationships;
- numbering, ordering, grouping, and page-flow rules;
- question movement/swap without losing content, formatting, assets, marks, or identity;
- tables as editable structured objects with stable table/row/column/cell identity;
- RTL table editing and PDF output;
- question builder and supported question types;
- multi-version exam behavior where approved;
- grade/total behavior only according to its separately approved schedule and trigger.

## 3. Workstream B — Shared systems and document lifecycle

Complete production-grade shared services:
- Document Core and versioned schema adapters;
- stable IDs and typed payload validation;
- command-based mutation and engine boundaries;
- undo/redo, transaction grouping, cancellation, and recovery;
- autosave, persistence, integrity checks, migration, backup, and restore;
- offline-first behavior and safe conflict/failure handling;
- shared font and asset resolution;
- diagnostics and actionable error reporting;
- data portability and document lifecycle regression tests.

No engine may mutate another engine's document state through undocumented direct writes.

## 4. Workstream C — PDF & Print production system

Build a renderer independent of the editor viewport and widget/screen capture:
- read canonical document data directly;
- resolve page dimensions and orientation from document metadata;
- render text with Arabic shaping and embedded/available fonts;
- render mathematical, matrix, geometry, chemistry, and image content;
- support multiple pages, page breaks, clipping, margins, and A4 requirements;
- preserve searchable/selectable text where technically possible;
- validate PDF page boxes, fonts, text extraction, image resolution, and output integrity;
- compare editor layout, generated PDF, and physical print as three distinct acceptance targets.

A successful PDF creation is not proof of physical print acceptance.

## 5. Workstream D — Teacher-requested features

Implement and accept the three teacher features whose architecture was prepared in Phase 2:

1. **Image editing inside a question:** dedicated image-edit mode for repositioning/resizing, confirm and return to text editing, and lock the image against accidental movement.
2. **Move/swap questions:** preserve question identity, all content, formatting, linked assets, numbering, marks, and totals.
3. **Enlarge a character or text span:** independent size for a selected character/segment, preserving RTL/BiDi, wrapping, mixed content, save/reopen, and PDF behavior.

Each feature requires end-to-end handset acceptance, persistence tests, and regression checks against existing question behavior.

## 6. Workstream E — YouTube Source 01/02/03 feature packages

Implement only the capabilities that pass the consolidated Phase 2.5 scope review and have approved acceptance criteria.

### YouTube Source 01 — Eight capabilities
- Question Builder (E7 and shared systems).
- RTL Math Editor (E3).
- Matrix Generator (E3).
- Chemistry Editor (E5).
- Geometry Canvas (E4 coordinated with E1).
- Multi-Version Exams (E7/shared document model).
- Header & Layout (E1/E7, with the official template protected).
- A4 PDF Export & Print (shared output system).

### YouTube Source 02 — Structured tables
- editable table object;
- stable table, row, column, and cell identities;
- structural and cell-content commands;
- undo/redo and persistence;
- RTL behavior;
- question/page integration and PDF rendering.

### YouTube Source 03 — General editing interface
- consistent selection and edit-mode behavior;
- confirm/cancel, add, insert, delete, and replace operations;
- text/background/border properties;
- dimensions, spacing, page settings, and navigation;
- save/restore and PDF/print compatibility.

These packages are not automatically authorized merely because they were researched. The Phase 2.5 consolidated scope and owner approval determine their final priority and acceptance boundaries.

## 7. Workstream F — Legacy functional parity and teacher acceptance

Phase 2 Level 1 is architectural-impact review only. Phase 3 performs Level 2:
- map every approved legacy function to implemented new-engine behavior;
- verify content, layout, interaction, persistence, export, and print behavior;
- migrate or adapt existing data without loss or silent semantic changes;
- test representative short/long questions, mixed content, images, tables, and multi-page documents;
- run teacher workflows from document creation through editing, saving, reopening, PDF, and print;
- record accepted differences and obtain explicit owner acceptance for any intentional deviation.

A feature is not at parity because a contract exists or a similar control is visible.

## 8. Workstream G — Administration dashboard, License Center, and commercialization

This workstream is built during the extendable free public pilot, after the minimum Remote Release & Update Gate is operational.

### G1. Administration dashboard and License Center
- mobile-first Arabic RTL web dashboard;
- server-side authenticated administration and role-based authorization;
- user, device, license, code, and entitlement management;
- Trial, permanent Base, and optional Pro Monthly/Annual lifecycle;
- manual payment confirmation for the initial model; no payment gateway unless separately approved;
- code issuance/redemption, atomicity, rate limiting, device limits/transfers, suspension, revocation, and audit;
- operational and sales reporting;
- secure secret management, signing-key rotation, backup, and recovery.

### G2. Release-management integration
- integrate release policy management into the dashboard;
- manage latest/minimum supported versions, mandatory/optional update modes, release notes, and artifact metadata;
- preserve the permanent release-control invariant from ADR-002;
- retain a documented owner recovery path independent of dashboard availability.

### G3. Free-pilot and paid-launch rules
- free pilot: full editing, no subscription and no activation-code gate;
- approximately 30 days is a planning target only; the owner may extend it;
- the public pilot is not the administrator-issued Trial entitlement;
- no fixed 7–10-day dashboard deadline;
- paid activation only after the commercial-readiness gate passes and the owner explicitly authorizes it.

## 9. Separately controlled package — GRADING_AND_MULTI_PAGE_TOTAL / Issue #22

**Owner trigger satisfied — 2026-11-24.** The owner explicitly authorized this package for the upcoming handset-installation APK and directed that the active build be stopped, the package added, and CI restarted. Implementation is tracked on PR #29; it remains unaccepted until the exact final commit passes CI and handset/PDF verification.

Preserve the approved score-grid geometry and implement only the agreed behavior: integer-only per-question values, persistence/reload, automatic whole-exam total with Arabic degree wording, Q14 omitted from the two-page final score-grid row, and Q21 omitted from the three-page final score-grid row. The final multi-page row reserves its penultimate value cell for «المجموع» and its last value cell for the whole-exam total. A single-page exam retains all seven question slots and the existing total position. Do not add student grade management or change the protected template artwork.

## 10. Phase 3 execution order and dependency logic

The exact sprint breakdown is finalized in Phase 2.5. The default dependency sequence is:

1. Confirm Phase 3 entry authorization and freeze the accepted Phase 2/2.5 contracts.
2. Complete shared Document Core, command/history, persistence, migration, and recovery production foundations.
3. Complete E1 production interaction and page composition.
4. Complete E2 text editing and E6 asset lifecycle vertical slices on E1.
5. Complete E7 question composition and table/question relationships.
6. Complete E3, E4, and E5 production authoring workflows against the shared contracts.
7. Complete independent PDF & Print rendering and cross-engine output fidelity.
8. Implement teacher features and approved YouTube Source 01/02/03 packages.
9. Complete Level 2 legacy parity and teacher-workflow acceptance.
10. Complete dashboard, License Center, and release-management integration during the free pilot.
11. Execute full regression, performance, security, backup/restore, handset, PDF, and print acceptance.
12. Pass the commercial-readiness gate; enable paid access only with explicit owner approval.

Phase 2.5 may revise this sequence based on final dependency evidence.

## 11. Acceptance evidence

Track each feature and gate independently:
- source inspection;
- authored test;
- executed unit/widget/integration test;
- CI result tied to exact commit;
- Android handset test;
- PDF inspection;
- physical print acceptance;
- migration/restore test;
- security and operational test;
- teacher/legacy acceptance.

Record exact version/commit, environment, test inputs, expected result, observed result, defects, and disposition. Never convert a planned or authored test into a passed result.

## 12. Phase 3 exit and paid-launch gates

Phase 3 product completion requires:
- all approved production engine scope implemented and integrated;
- shared document lifecycle and recovery accepted;
- PDF & Print and physical print acceptance completed for approved requirements;
- legacy Level 2 and teacher workflows accepted;
- approved teacher and YouTube packages completed or explicitly deferred by owner decision;
- data migration, backup/restore, security, and performance gates passed;
- dashboard and License Center operational;
- release management integrated and recoverable.

Paid launch has an additional independent gate:
- Base/Pro/Trial entitlement rules and device administration tested;
- audit, security, privacy, backup, and recovery accepted;
- commercial operations and support readiness accepted;
- owner explicitly authorizes paid activation.

Phase 3 completion does not automatically authorize paid launch.

---

**Controlling references:** REQUIREMENTS_SPEC_v1.2.md, ADR-001, ADR-002, the formally closed Phase 2 outputs, and the Phase 2.5 consolidated scope/exit report.


## Phase 2 boundary carried into Phase 3 — owner-approved amendment (2026-11-24)

Phase 2 is responsible for the minimum real E1 Page & Canvas implementation, integration and acceptance defined in the controlling Phase 2 roadmap. Phase 3 must begin E1 work from that accepted baseline and complete the remaining production E1 scope; do not restart or misrepresent the minimum as full E1 completion.

The full production implementations of E2 Text, E3 Mathematics & Matrix, E4 Geometry, E5 Chemistry, E6 Assets and E7 Exam & Question remain assigned to Phase 3. Phase 2 does not implement these engines fully; it establishes their approved research, architecture/contracts, bounded PoCs and evidence. This assignment is a formal scope boundary and must be preserved when Phase 3 work is sequenced.
