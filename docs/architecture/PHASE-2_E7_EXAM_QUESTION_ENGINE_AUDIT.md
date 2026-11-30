# Phase 2 — E7 Exam & Question Engine Functional Audit

**Status:** DRAFT — functional audit in progress; owner-approved product requirements recorded; level allocation and audit closure pending.  
**Branch:** `phase-2-engine-map`  
**Date:** 2026-11-30  
**Authority:** This document is an audit proposal. It does not authorize production implementation, schema migration, dependency adoption, or release-scope expansion.

## 1. Audit purpose and evidence rules

Define E7's owned domain, three cumulative capability levels, acceptance criteria, cross-engine contracts, dependencies, risks, and unresolved owner decisions. Keep repository evidence, engineering assessment, proposed classification, and owner-approved decisions distinct.

Evidence vocabulary:
- **Specified:** a requirement or test procedure is written.
- **Authored:** an executable test exists in the repository.
- **CI executed:** a named workflow ran the test at a named commit.
- **Manually verified:** a reproducible manual procedure was completed.
- **Device/output verified:** verified on named Android hardware or through PDF/print output.
A test definition is not an executed test. Source inspection is not runtime evidence.

## 2. Repository baseline

The following observations were verified by source inspection on the repository default branch (`main`) and the Phase 2 audit register branch where stated.

| Evidence | Verified observation | Audit implication |
|---|---|---|
| `lib/models/exam_document.dart` | `ExamDocument` currently stores id, title, subject, createdAt, schemaVersion, a free-form grade string, pages, sheet settings and exam language. | It does not yet represent the approved Test/Exam document type and period metadata as independent typed fields. |
| `ExamElement` in the same file | Generic page element with type/content/geometry/style and optional questionGroupId/segmentIndex/segmentCount. | A logical question is currently reconstructed from page elements/fragments rather than represented as a complete domain aggregate. |
| `lib/features/exams/exam_home_page.dart` | Current create flow asks for exam language and creates a generic document with placeholder title/subject. | It does not implement the owner-approved grade → grade-filtered subject → period → unique name workflow. |
| `lib/features/editor/exam_editor_page.dart` | Question editing is text-oriented; logical questions are grouped from elements; reflow and numbering are derived across pages. | Question identity/order and page-fragment identity need an explicit contract independent of page coordinates. |
| `_QuestionEditorPage` in the same file | Editor exposes text, font size, bold/italic, alignment, a side label, text templates and math-symbol insertion. | No question-owned multi-image collection/editor was found in this inspected path. |
| `lib/features/editor/question_side_panels.dart` | Logical questions are coalesced by questionGroupId/id and sorted by y; question labels are resolved across pages. | Current visual order is substantially coupled to page layout and must be reconciled with canonical question order. |
| `lib/data/exam_database.dart` | SQLite stores document rows and versioned document JSON; current schema version is 2. | Any future E7 schema change requires an explicit non-destructive migration and legacy round-trip plan. |
| `test/models/exam_document_test.dart` | Tests cover document map round-trip, page elements and legacy defaults. | The inspected test file does not establish coverage for typed question aggregates, multi-image question relations, or the approved creation metadata. |
| `README.md` | Describes current implementation as a basic offline-first editor with page elements/questions and image insertion into the page. | General page-image insertion must not be misrepresented as question-owned multi-image support. |

The E7 engine-audit slot in §10 of the register remains a placeholder pending the detailed audit. The register separately records owner-approved E7 product requirements in §13. This document is the detailed E7 functional audit draft; it is not a closure record.

## 3. Owner-confirmed product decisions already recorded

The following are controlling product decisions from §§10.1 and 12 of the audit register, not new proposals:

### 3.1 Create flow and document identity

- Selecting **Create Exam** presents two document types: **Test (اختبار)** and **Exam (امتحان)**.
- Both flows select grade first, then show only the predefined subjects for that grade.
- The built-in grade catalog covers first primary through third secondary. The data/catalog design must remain extensible for post-secondary stages.
- A Test records month and year.
- An Exam records first/second semester and academic year.
- A valid user-entered document name is required before the editable document is created.
- The saved name must be unique across saved exams/tests. Grade, subject and period fields are stored independently as structured metadata, not inferred from the name.
- The UI does not offer a free-text subject field or teacher-facing subject-catalog CRUD controls.

### 3.2 Project and export lifecycle

- Each exam/test has its own editable project document.
- PDF export is a separate deliverable; saving the project is not PDF export, and exporting PDF does not replace the project.
- Deleted editable projects are recoverable for 30 days, with restore and explicit irreversible permanent-delete actions.
- A saved exported PDF is independent of the editable project and must survive project deletion, including permanent deletion.
- Exact serialization, autosave, conflict and filename-collision mechanics remain open.

### 3.3 Question images

The owner has explicitly required that a question support **multiple images**. E7 must therefore model question-owned ordered content blocks and image relations, not merely permit arbitrary image elements somewhere on the page. The teacher may interleave text and images in any sequence and move images horizontally and vertically within the question's content area. Images are not restricted to a fixed attachment strip or one fixed position relative to text.

The owner has not set a numeric maximum image count. The implementation must support multiple images and must not invent a low fixed limit; any technical/resource limit must be justified, documented and surfaced clearly. Detailed overlap/z-order, snapping, crop, rotation, aspect-ratio and boundary behavior remain separate engineering decisions.

### 3.4 Owner-approved question library, composition, marks and numbering

The owner approved the complete E7 product-requirements package recorded in §13 of the audit register on 2026-11-30. The controlling decisions include:

- An open-ended, extensible question-template library with no predetermined maximum type count; the starter catalog contains 90+ representative forms across selection, completion, matching/classification, written/language, problem-solving, image/diagram, geography/history/document analysis, and expression/skills families.
- Four teacher entry paths: ready-made editable templates, a custom question builder, unrestricted free writing, and the teacher's saved/reusable questions.
- Templates are editable starting points. Question types may be suggested by grade/subject but are not exclusively bound to a grade or subject.
- Structured main questions and subordinate parts, with stable identity and parent-child relationships. Exact support for deeper-than-one-level nesting remains open.
- Mixed content within one question, including text, multiple images, tables, diagrams and mathematical notation; text and images may be interleaved in teacher-selected order.
- Optional grading with independent marks for main questions and parts, integer partial marks, manual or requested automatic distribution, section/question/exam totals, non-scored practice questions, and an optional target exam total.
- **Integer-only marks:** fractional and decimal marks are not supported anywhere, including partial marks and totals. Automatic distribution must never silently produce fractional values.
- Optional manual or automatic numbering, supporting Arabic-Indic and Western digits, Arabic and Latin letters, Roman numerals, hierarchical numbering, continuation across pages, section restarts and separate sub-question styles.
- Moving or reordering a question must preserve its identity, parent/child relationships, marks and numbering configuration. Displayed numbering is not a persistent identifier.

These are approved product requirements, not evidence of implementation and not approval of a particular schema or detailed algorithm. The full controlling wording and architectural boundaries are in the audit register §13.

## 4. E7 purpose and ownership

E7 owns the semantic structure of exams/tests and their questions.

### 4.1 E7 responsibilities

- Exam/test document type and structured academic identity metadata.
- Question identity and lifecycle within a document.
- Canonical question order, independent of page coordinates.
- Question grouping, parent/child and sub-question relationships where supported.
- Question content composition and typed content-slot relationships.
- Question-owned ordered heterogeneous content blocks, including multiple interleaved image blocks referencing E6 assets, with E1-managed free spatial placement.
- Question marks, per-question grading metadata and total/consistency rules.
- Visible numbering and numbering policy, including continuation across pages.
- Question-level authoring workflows and reusable question-template insertion semantics.
- Relationship between logical questions and their visual/page-flow fragments.
- Question-level copy, move, duplicate, delete, reorder and undo/redo intent contracts.
- Legacy question import/adaptation without destructive reinterpretation.

### 4.2 Explicit exclusions

E7 does not own:
- Asset identity, file bytes, import/storage, deletion/retention or backup lifecycle — E6.
- Page coordinate system, canvas camera, hit testing, generic visual transforms or editor overlays — E1.
- Text shaping, bidi, typography, caret, text selection and text layout internals — E2.
- General mathematical/matrix semantics — E3.
- Geometry construction semantics — E4.
- Chemistry semantics — E5.
- Final canonical document acceptance — Document Core.
- Command/history coordination — Command & History.
- Durable database/file writes — Persistence.
- Final PDF file generation and print I/O — PDF & Print.

E7 owns the question-to-asset relationship; E6 owns each referenced asset's identity and lifecycle. E7 must never store an image path as the asset's identity.

## 5. Proposed canonical domain model

This is a proposed model boundary for owner review, not an approved schema or serialization format.

### 5.1 Exam/Test document metadata

Represent document identity with explicit typed fields, conceptually:
- documentId
- documentType: Test | Exam
- displayName
- gradeId
- subjectId
- testPeriod: month + calendar year, applicable only to Test
- examPeriod: semester + academic year, applicable only to Exam
- schema/model version and creation/update metadata

Validation must reject invalid combinations (for example, a Test carrying an Exam semester as its primary period) and preserve the original display name independently from safe filesystem names.

### 5.2 Logical question aggregate

A logical question should have a stable questionId and explicit document ownership. Its canonical order must not be derived solely from y-coordinate or page index.

Proposed conceptual members:
- questionId and documentId
- optional parentQuestionId / child ordering for supported sub-question structures
- canonical order key
- question kind/type metadata, only where the selected type has defined semantics
- an ordered heterogeneous content sequence with stable block identities (for example text block → image block → text block → image block)
- image blocks containing E6 AssetId references, never raw file paths
- per-block layout/placement intent, with spatial mechanics delegated to E1
- marks and grading metadata
- numbering/display policy metadata where needed
- schema version and provenance/legacy metadata

**Owner-confirmed authoring freedom (2026-11-30):** A teacher may interleave text and images in any chosen sequence within one question (for example text → image → text → image). Images are not constrained to an attachment strip, a fixed end position, or a single fixed position in the question. In the image-editing interface, the teacher can move an image horizontally and vertically (right/left/up/down) to the desired location within the question's content area. This is an approved product decision.

Each content block has stable identity and sequence position. Each image block/relation preserves its own identity and points to an E6 AssetId. Removing/reordering a relation must not delete the underlying E6 asset if another live reference exists. Reordering questions must not mutate asset identity. Exact resizing, rotation, crop, overlap/layering, snapping and boundary behavior are not approved by this decision and remain separate decisions.

### 5.3 Content and visual fragments

A logical question and its visual fragments are not the same entity:
- The logical question remains one identity even when its content flows across pages.
- Page fragments are derived layout/presentation records and must point back to the logical question.
- Page coordinates and fragment geometry are not canonical question order.
- Reflow must preserve question identity, content, image relationships, marks and order.
- A question must not be silently split into multiple logical questions merely because it crosses a page boundary.

### 5.4 Multiple-image relation

Minimum invariant:
- One question may reference zero, one or multiple images.
- Each image relation points to an E6 AssetId, never a raw path.
- Each relation has deterministic order and stable identity.
- The same asset may be referenced by more than one question/document if E6 permits the reference policy; E7 cannot assume exclusive ownership.
- Missing, revoked or corrupt assets are represented as unresolved references/placeholders; they do not silently disappear from the question.
- Save/restore, duplicate, move, reorder, backup and restore preserve relation order and identity according to the approved copy semantics.
- Image import cancellation/failure must not leave a dangling question relation.
- Question deletion removes its relation records only through the shared accepted change path; E6 decides whether any now-unreferenced asset can be retained or purged.

**Resolved by owner:** image blocks are interleaved with text in the question content and are freely positionable horizontally and vertically. E7 owns semantic block sequence and question membership; E1 owns coordinate space, drag interaction, transforms and geometry; E6 owns AssetId identity, bytes, storage and lifecycle.

Still open: resizing, rotation, crop, overlap/z-order, snapping, aspect-ratio lock, boundary constraints and exact coordinate units.

## 6. Three-level capability proposal

The levels are cumulative and proposed for owner approval. They classify functional completeness, not implementation order.

### Level 1 — Integrated exam/question foundation

Purpose: establish correct document/question identity and safe round-trip integration.

Capabilities:
1. Typed Test/Exam document metadata and validation of mutually exclusive period fields.
2. Grade-first, grade-filtered subject selection using a versioned built-in catalog.
3. Mandatory unique display name before document creation.
4. Stable document and logical question identities.
5. Canonical question order independent of page y-coordinate.
6. Basic logical question authoring/editing and preservation of legacy text questions.
7. Ordered heterogeneous question content blocks, including multiple interleaved image blocks referencing E6 assets; E1-managed free horizontal/vertical image placement.
8. Logical question versus page-fragment separation.
9. Basic question marks and deterministic total/consistency calculation, subject to the approved grading policy.
10. Versioned save/restore round-trip through Document Core/Persistence.
11. Non-destructive legacy adapter for existing page-element/questionGroupId data.
12. Basic PDF/print handoff contract preserving question order and image relationships.

L1 exit criteria:
- New Test and Exam metadata cannot be confused and round-trips exactly.
- Subject options are filtered by grade and invalid grade/subject pairs are rejected.
- Duplicate display names are rejected before project creation.
- A question with interleaved text/image/text/image blocks round-trips with stable block IDs, sequence and image AssetIds; image placement metadata is preserved.
- Reflow/page continuation does not change logical question identity or canonical order.
- Existing legacy documents load without silent data loss or semantic reinterpretation.
- Core rejects invalid mutations without partial canonical-state changes.

### Level 2 — Complete release-one question authoring

Purpose: deliver the complete teacher-facing question workflow required by the approved product scope.

Capabilities:
1. Full create/open/rename/edit/save/delete/restore lifecycle integration for Test/Exam projects, honoring the 30-day project retention rule and independent PDF retention.
2. Complete question add/edit/delete/duplicate/copy/move/reorder workflows.
3. Multiple images per question with gallery and camera intake through E6, preserving order and references.
4. A teacher-usable workflow to add, remove and reorder a question's images; no fixed maximum is assumed until approved and tested.
5. Clear visual distinction between question content and attached/inline image content according to the approved presentation model.
6. Stable question numbering across pages and after reorder/insert/delete.
7. Parent/sub-question and option structures only for the approved question kinds; do not treat text templates as typed question schemas.
8. Per-question marks, section totals and document total with explicit validation and no silent rounding/coercion.
9. Question-level content composition with E2 text and typed E3/E4/E5 content references where those engines expose approved contracts.
10. Reflow across pages without losing question identity, asset order, marks, or reading order.
11. Undo/redo for logical question actions through Command & History.
12. Complete save/reopen, backup/restore and PDF/print integration tests for question content and asset references.
13. Offline operation for all core authoring actions.

L2 exit criteria:
- Every approved release-one question workflow is executable and round-trips.
- Multi-image questions survive add/remove/reorder, save/reopen, copy/move, backup/restore and PDF export.
- Numbering, marks and totals remain correct after every supported structural edit.
- Page reflow is deterministic and does not alter canonical question order.
- No image relationship is lost or points to a different asset after migration/restore.
- Android gallery/camera paths are manually and device verified.
- PDF/print output is checked against reference fixtures on supported environments.

### Level 3 — Production maturity and future readiness

Purpose: harden the approved L1/L2 capabilities and provide safe extension seams without adding unapproved features.

Capabilities:
1. Large-document and high-image-count performance profiling with measured budgets.
2. Fault recovery for interrupted image imports, app termination, failed save and restore.
3. Robust schema evolution and migration across supported project versions.
4. Accessibility and usable non-gesture alternatives for question/image management.
5. Advanced integrity diagnostics for orphaned questions, invalid order keys, broken asset references and inconsistent marks.
6. Regression corpus for Arabic/English mixed direction, complex question structures, large diagrams and multi-page flow.
7. Deterministic export fidelity and recovery diagnostics.
8. Extension seams for future question kinds or assessment formats without a universal plugin framework.

L3 exit criteria:
- Reliability/performance budgets are measured and frozen against representative documents/devices.
- Recovery and migration tests demonstrate no silent loss.
- No critical/high-severity integrity defects remain.
- All L1/L2 regressions pass on named environments.
- Future extension mechanisms remain narrow and justified by concrete requirements.

Not included automatically: AI question generation, cloud question banks, collaboration, analytics, adaptive assessment, OCR authoring, audio/video questions or a dynamic plugin marketplace. These require separate scope and approval.

## 7. Acceptance test specification (proposed)

All IDs below are test definitions only. They are not claimed authored or executed.

### L1 tests

| ID | Acceptance scenario |
|---|---|
| E7-L1-T01 | Test document requires month/year and rejects Exam-only semester metadata. |
| E7-L1-T02 | Exam document requires semester/academic year and rejects Test-only month metadata. |
| E7-L1-T03 | Grade selection filters subjects to the selected grade; invalid pairs are rejected. |
| E7-L1-T04 | Duplicate saved display name is rejected before document creation; original name remains unchanged. |
| E7-L1-T05 | Document type, grade, subject and period metadata survive serialization round-trip. |
| E7-L1-T06 | Stable question identity survives text edit and save/reopen. |
| E7-L1-T07 | Multiple E6 AssetId relations on one question survive round-trip in the same order. |
| E7-L1-T08 | Removing one relation does not delete an asset referenced elsewhere. |
| E7-L1-T09 | Reordering questions changes canonical order without relying on page coordinates. |
| E7-L1-T10 | A logical question crossing pages remains one question with one identity. |
| E7-L1-T11 | Legacy questionGroupId/segment records adapt without losing text, marks or page fragments. |
| E7-L1-T12 | Invalid Core acceptance leaves canonical question/document state unchanged. |
| E7-L1-T13 | Question order and image references are handed to PDF & Print without editor viewport dependence. |

### L2 tests

| ID | Acceptance scenario |
|---|---|
| E7-L2-T01 | Teacher creates a Test through the approved grade → subject → month/year → unique-name flow. |
| E7-L2-T02 | Teacher creates an Exam through the approved grade → subject → semester/year → unique-name flow. |
| E7-L2-T03 | User can interleave text and multiple images in one question, adding images from gallery and camera at chosen positions in the content sequence. |
| E7-L2-T04 | User can move each image horizontally and vertically within the question content area; positions persist after reopening. |
| E7-L2-T05 | User can remove one image block without affecting other blocks or shared assets. |
| E7-L2-T06 | Cancelled/failed image import leaves no dangling relation or partial question mutation. |
| E7-L2-T07 | Question duplicate/copy follows explicit block-ID, question-ID and asset-reference copy rules. |
| E7-L2-T08 | Question reorder updates visible numbering deterministically across pages. |
| E7-L2-T09 | Question marks and totals remain consistent after add/edit/delete/reorder. |
| E7-L2-T10 | Supported parent/sub-question ordering is preserved through save/reopen. |
| E7-L2-T11 | Reflow after a long text or image change preserves all logical question content, block sequence and image placement intent. |
| E7-L2-T12 | Undo/redo restores question content, order, marks and image relations atomically. |
| E7-L2-T13 | Backup/restore round-trip preserves question IDs, mixed block IDs, image AssetIds and sequence/placement metadata. |
| E7-L2-T14 | PDF output preserves approved question/content sequence and image placement without using editor viewport pixels as canonical source. |
| E7-L2-T15 | Project deletion/restore follows 30-day policy and never deletes exported PDF files. |
| E7-L2-T16 | Core question authoring and image management work offline. |
| E7-L2-T17 | Teacher can add a question through each approved path: ready-made library, custom builder, unrestricted free writing, and saved questions. |
| E7-L2-T18 | The starter catalog covers the approved question families (90+ representative forms), remains extensible, and permits adding templates without redesigning the core question model. |
| E7-L2-T19 | Inserted templates remain editable and reusable; grade/subject suggestions do not prevent use in another grade or subject. |
| E7-L2-T20 | Marks are optional and integer-only across questions, parts, partial marks and totals; decimal/fractional input is rejected and automatic distribution never creates fractional marks. |
| E7-L2-T21 | Main-question and subordinate-part marks, non-scored questions, manual/automatic allocation, target totals and section/document totals remain consistent after edits. |
| E7-L2-T22 | Optional manual/automatic numbering supports all approved styles: Arabic-Indic digits, Western digits, Arabic letters, Latin letters, Roman numerals and hierarchical numbering. |
| E7-L2-T23 | Numbering continuation, section restart and sub-question styles behave as configured; moving/reordering questions preserves identity, hierarchy, marks and numbering settings. |

### L3 tests

| ID | Acceptance scenario |
|---|---|
| E7-L3-T01 | Stress test a representative large exam with many questions and multiple images per question. |
| E7-L3-T02 | Termination during image import/save recovers to a valid pre- or post-commit state, never a partial relation. |
| E7-L3-T03 | Migration from each supported legacy schema preserves question and asset relationships. |
| E7-L3-T04 | Integrity scan identifies orphaned relations, duplicate order keys and invalid mark totals. |
| E7-L3-T05 | Accessibility tests cover question and image operations without drag-only interaction. |
| E7-L3-T06 | Mixed Arabic/English content and numbering remain stable across page flow and export. |
| E7-L3-T07 | Performance and memory budgets are measured on named low/mid-range Android devices. |
| E7-L3-T08 | New question-kind extension does not require unrelated E1–E6 ownership changes. |

## 8. Cross-engine contracts and dependencies

| Party | E7 consumes | E7 provides | Boundary |
|---|---|---|---|
| E1 Page & Canvas | Page-space and placement/interaction contracts | Logical question layout intents and fragment metadata | E1 owns geometry/camera/visual interaction; E7 owns semantic order |
| E2 Text | Text source, shaping, bidi, layout and measurement | Question text slots and semantic reading order | E2 owns text behavior |
| E3 Mathematics & Matrix | Typed math/matrix objects and measurements | Question content-slot relationships | E3 owns math semantics |
| E4 Geometry | Typed geometry objects and measurements | Question content-slot relationships | E4 owns geometry semantics |
| E5 Chemistry | Typed chemistry objects and measurements | Question content-slot relationships | E5 owns exam/question semantics |
| E6 Assets | AssetId resolution, availability and lifecycle outcomes | Question-owned ordered asset references and usage metadata | E6 owns bytes and asset lifecycle; E7 owns relations |
| Document Core | Admission/revision/final-acceptance contract | Proposed typed document/question mutations | Core alone accepts/rejects canonical state |
| Command & History | Command grouping and undo/redo protocol | Logical question and image-relation intents | Shared coordinator owns history |
| Persistence | Versioned save/load and migration contracts | Versioned serializable E7 state | E7 never writes directly to storage |
| PDF & Print | Output/page mapping and resource resolution | Semantic question order, marks and content relations | Output is independent of editor viewport |
| Page Flow | Page measurement, fragmentation and continuation protocol | Ordered logical questions and content requirements | Cross-engine capability, not an eighth engine |

### 8.1 Document Core contract — question identity and grading integrity

Document Core is the sole authority that admits mutations and accepts/rejects canonical document state. The following are mandatory E7↔Document Core contract requirements to carry into the Document Core contract when it is completed. They are requirements for the contract, not a claim that the contract or implementation already exists.

**Stable question identity**
- Every logical question has a unique, stable question ID within the defined identity scope; the exact global/document-scoped uniqueness rule must be explicit.
- The ID must not change when a question is moved, reordered, paginated, reflowed, copied under the defined copy semantics, or reopened.
- A subordinate question/part retains an explicit parent relationship to its main question; moving or reordering either must not silently detach or re-parent it.
- Display numbers, visible labels, list indexes, page indexes, y-coordinates and fragment positions are presentation/order data, never persistent question identity.
- Page fragments and visual elements refer back to the logical question ID; they do not become replacement question identities.

**Grade ownership and canonical source of truth**
- A mark belongs to its logical question or subordinate part, not to a page, page element position, visible number or current list index.
- There must be one canonical source of truth for each mark. Legacy/display fields may be retained as projections or compatibility data, but must not become a competing authoritative grade store.
- Question, part, section and exam totals are derived from the accepted question/part grade data and the approved integer-only grading rules; stored totals, if any, must be validated projections rather than conflicting authorities.
- Marks remain optional and integer-only. Fractional/decimal marks are invalid, including partial marks and derived totals; automatic distribution must resolve integer remainders without creating fractions.
- Accepted grade changes and question structural changes must be committed atomically through the shared mutation/Command & History path. Reopening a document must reproduce the same question-to-mark associations.

**Legacy compatibility and migration**
- Inspect and document the exact semantics and current consumers of `questionGrades` and `sideLabelLeft` before choosing a migration.
- Define a non-destructive mapping from each legacy representation to the canonical question/part grade owner. Do not assume `sideLabelLeft` is the final source of truth; treat it as legacy/display data until its meaning and usage are verified.
- Preserve old values and original document readability until migration has been validated. Do not delete, overwrite or discard legacy grade data before successful transfer, consistency checks and rollback/recovery coverage.
- Support opening and saving both legacy documents and documents created under the new typed question model. Repeated open/save/migration must be idempotent and must not duplicate or shift marks.

**E7 integration invariants**
- E7 may propose add/edit/delete/move/reorder operations, but Document Core must preserve question IDs, parent-child relationships, grade ownership and canonical ordering when accepting them.
- A rejected or stale mutation must leave the prior canonical document and all question-grade associations unchanged.
- Reordering a question changes order only; it must not transfer a mark to the question now occupying the old index.
- Question creation must persist the mark entered in the question editor; creation and edit paths must obey the same grade-transfer contract.

### 8.2 Recorded grade-integrity investigation findings

The related Document Core handoff investigation recorded two concrete concerns. They are carried here as audit findings requiring source-level revalidation on the current `phase-2-engine-map` head before implementation or defect closure:

1. **Grade lost on new-question creation:** the investigation identified `lib/features/editor/exam_editor_page.dart` and reported that the new-question path in `_edit()` did not transfer `result.sideLabelLeft` into the newly created question element, while the existing-question edit path did transfer it. If still present, a teacher can enter a mark and lose it when creating the question. Required action: re-check both branches on the current head, trace the field's semantics/consumers, and add a regression test proving the entered mark survives creation, save and reopen.
2. **Grade potentially coupled to visible order/index:** the investigation warned that if `questionGrades` or equivalent grade data is keyed by question position/index, moving or reordering questions can associate a mark with a different question. This is a data-integrity risk until the actual keying and mutation paths are inspected. Required action: trace all reads/writes/serialization of `questionGrades`, reorder a set of differently graded questions, and prove each mark remains with its original stable question ID.

These findings are not claims that either defect has been re-confirmed against the current branch head. No code fix or test execution is claimed by this documentation update.

### 8.3 Required E7↔Document Core acceptance coverage

Add the following cases to the E7/Core acceptance suite and trace each to executable tests when authored:

| Test ID | Scenario | Required expected result |
|---|---|---|
| E7-CORE-T01 | Create a new question with an integer mark | The mark is attached to that question's stable ID and survives save/reopen |
| E7-CORE-T02 | Reorder questions carrying different marks | Every mark remains attached to its original question ID; no index-based transfer occurs |
| E7-CORE-T03 | Move a main question with subordinate parts | Stable IDs, parent-child relationships and each part's mark remain unchanged |
| E7-CORE-T04 | Reflow a question across pages | Page fragments change as needed but question identity and mark ownership do not |
| E7-CORE-T05 | Open, migrate, save and reopen a legacy document containing `questionGrades` and/or `sideLabelLeft` | All recoverable grade data is mapped, verified and preserved without destructive loss or duplication |
| E7-CORE-T06 | Reject a stale/invalid question or grade mutation | Canonical state and all existing grade associations remain unchanged |
| E7-CORE-T07 | Repeatedly open/save a migrated document | Migration is idempotent; marks do not shift, duplicate or disappear |
| E7-CORE-T08 | Enter a decimal/fractional mark or calculate a total | Invalid fractional input is rejected; all accepted marks and totals remain integers |

Mandatory gates before production mutation:
- Document Core typed admission/final acceptance and revision behavior.
- Command & History transaction/undo/redo lifecycle.
- E6 AssetId relation and reference-accounting contract.
- E1/E2 page/text measurement and fragment contracts.
- PDF & Print semantic output/resource-resolution contract.
- Persistence schema migration and round-trip rules.

Parallelizable audit/design work: specialized behavior contracts for question forms, grade/subject catalog source and versioning, migration fixtures, image-relation test fixtures, integer-mark distribution/remainder rules and PDF reference corpus. Parallel work must not freeze an unapproved contract.

## 9. Open decisions requiring owner review

The audit deliberately leaves these unresolved:

1. Specialized semantic/interaction contracts for question forms that need behavior beyond editable templates. The owner-approved open-ended catalog and its 90+ starter forms are settled product requirements; this does not mean every form already has a distinct typed runtime implementation.
2. Exact heterogeneous block serialization and content-sequence mutation protocol for interleaved text and images.
3. Image overlap/z-order, snapping, aspect-ratio and content-boundary behavior for freely positioned images.
4. Maximum image count per question, if any; no limit is assumed in this draft.
5. Whether images may be shared between questions or are copied by default; coordinate with E6's asset reference/copy rules.
6. The owner approved main questions with subordinate parts. Whether arbitrary multi-level nesting is supported, and which specialized question forms require nested structures, remains open.
7. Detailed grading allocation algorithm and validation behavior for integer-only marks, including how automatic distribution handles remainders when the target total is not evenly divisible. The policy itself is resolved: marks are optional and integers only; fractional/decimal marks are prohibited.
8. Detailed manual-number collision, duplicate-label validation and ordering behavior. The numbering policy and supported styles are owner-approved; these implementation details remain to be specified.
9. Whether question order is always teacher-controlled or may include explicit section/group ordering.
10. Grade/subject catalog source, localized labels, stable IDs and update/version policy.
11. Exact project schema format/version migration, autosave and conflict behavior.
12. Question copy/duplicate semantics for IDs, asset references, marks and child questions.
13. PDF behavior for large/missing images, scaling, captions and page breaks.
14. Limits and performance budgets for question count, image size, total project size and page count.
15. How the new typed question model coexists with legacy free-form page elements and imported PDF/OCR text.

## 10. Risks and audit findings

- **High — grade lost on question creation (investigation finding; current-head revalidation pending):** the Document Core handoff investigation reported that the new-question `_edit()` path may fail to transfer `result.sideLabelLeft` into the created question element. Revalidate both create and edit paths on the current branch and add E7-CORE-T01 before declaring the defect confirmed or fixed.
- **High — grade ownership may be coupled to visible order/index:** if `questionGrades` is indexed by list position or page order, reordering can transfer marks between logical questions. Inspect all reads/writes and serialization; canonical ownership must be by stable question/part ID.
- **High — legacy grade migration:** `questionGrades` and `sideLabelLeft` require explicit semantic tracing and a non-destructive, idempotent migration/compatibility plan. Neither field is assumed to be the final canonical grade authority.
- **High — Document Core contract gap:** stable question identity, parent-child preservation, single-source grade ownership, derived totals, and atomic E7 mutation acceptance must be explicit before production integration.


- **High — model mismatch:** current generic page-element model is not sufficient by itself to express all approved E7 semantics safely.
- **High — image ownership gap:** generic page images do not establish question-owned mixed text/image blocks with stable relations and editable placement.
- **High — metadata gap:** current creation UI/model do not implement the owner-approved Test/Exam metadata workflow.
- **High — ordering/reflow coupling:** deriving logical order from y-coordinates risks changing semantics when pages reflow.
- **High — legacy compatibility:** migration must preserve existing documents and questionGroupId fragment semantics.
- **Medium — grading implementation gap:** the owner-approved policy is optional, integer-only grading with partial marks and totals; the inspected implementation's visible-order keyed marks remain fragile under reorder and do not demonstrate the approved semantic model.
- **Medium — question-type implementation gap:** the extensible 90+ starter catalog and teacher workflows are owner-approved, but specialized interactive behavior still needs explicit capability contracts; text templates alone do not implement those semantics.
- **High — cross-engine placement contract:** free image movement is owner-approved, but E1 coordinate/transform ownership and page-flow reflow behavior must be specified so moving an image does not corrupt E7 semantic block sequence.
- **Medium — output fidelity:** current PDF export path inspected captures page widgets as raster images; E7 output contract must coordinate with PDF & Print and must not treat editor pixels as canonical question data.

## 11. Proposed audit disposition and closure gate

**Current disposition: DRAFT / OPEN.** This is not an owner-approved E7 level allocation and not an audit closure.

E7 functional/specification audit may close only when:
1. Responsibilities and exclusions are approved and consistent with E1–E6 and shared authorities.
2. The three levels are approved with no release-one essential capability deferred to L3.
3. Owner decisions in §9 are either resolved or explicitly classified as deferred/excluded with rationale and impact.
4. Every approved requirement maps to acceptance tests and evidence classes.
5. Test IDs are unique and all references resolve.
6. Legacy compatibility, multi-image relation semantics, page-flow ownership and PDF/print boundaries are consistent.
7. Register summary, E7 section, change log and decision records are reconciled.
8. No implementation, test execution or CI pass is claimed without evidence.

**No implementation authorization is implied by this draft.**

## 12. Source references

- Audit register, E7 governing rules, owner-approved question-library/marks/numbering requirements: `docs/architecture/PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md`, §§1–3, §10 and §13.
- Owner-confirmed exam/test creation and project lifecycle decisions: same register, §10.1.
- E6 question-image boundary and unresolved count/order ownership: same register, §§9.8–9.9.
- Current model: `lib/models/exam_document.dart`.
- Current create flow: `lib/features/exams/exam_home_page.dart`.
- Current question editing/reflow: `lib/features/editor/exam_editor_page.dart`.
- Current logical grouping and numbering: `lib/features/editor/exam_editor_page.dart` (`_logicalQuestions`, `_edit`, `_buildQuestionSegments`). The previously cited `lib/features/editor/question_side_panels.dart` is absent from the audited branch tree and is not evidence for the current implementation.
- Current persistence: `lib/data/exam_database.dart`.
- Existing model tests: `test/models/exam_document_test.dart`.


---

## 13. Source-audit addendum — 2026-11-30

**Audit state:** E7 remains **OPEN**. This addendum records further source inspection on `phase-2-engine-map`. It supersedes any earlier statement in this draft that treats the current editor as providing multi-image question authoring, automatic question fragmentation, or a complete E7 model. No source code was changed, and no tests, CI workflows, or APK builds were run.

### 13.1 Confirmed editor-path findings

| Area | Current source evidence | Classification | Consequence |
|---|---|---|---|
| Image intake | `ImagePicker().pickImage(source: ImageSource.gallery)` in `exam_editor_page.dart` is called by `_pickExamLogo()` and writes to the Branding directory. No question-image picker flow is present in the inspected editor path. | **Not implemented for E7** | Gallery/camera intake for question images remains a release requirement, not an existing feature. |
| Generic image display | Page elements with type `image` render through `Image.file(File(element.content))`; PDF backgrounds also render as files. | **Partially implemented** | This proves generic page-level image display, not question-owned image blocks or multiple-image question editing. |
| Free image positioning | Elements are displayed at their stored x/y/width/height in a `Positioned` widget. The displayed `GestureDetector` has no drag callback in this path. | **Not implemented in inspected editor path** | Stored coordinates and static placement must not be described as teacher-usable drag/move support. E1 must own the eventual generic transform interaction. |
| Question content sequence | The production model stores one string in `ExamElement.content`; it has no ordered heterogeneous block collection or stable block IDs. | **Not implemented** | Text/image/text/image interleaving within one logical question is not representable as an E7-owned content sequence. |
| Logical question aggregation | `_logicalQuestions()` groups page elements by `questionGroupId ?? id`, sorts fragments by `segmentIndex`, and joins their text. Its reconstructed `ExamElement` does not copy `sideLabelRight` or `sideLabelLeft`. | **Confirmed data-loss defect** | Any path that uses this reconstructed object and rebuilds the full question collection can drop both side labels from questions other than the one actively edited. |
| New-question side labels | In `_edit()`, the existing-question branch copies both returned side labels. The `!inserted` branch that creates a new question omits both fields. | **Confirmed asymmetry / data-loss defect** | A side label entered while creating a new question is not copied into the new element. Its exact business meaning must be confirmed before calling it a lost mark; the code alone establishes loss of the side-label value. |
| Question reflow | `_buildQuestionSegments()` measures the complete question and returns exactly one `ExamElement` with `segmentIndex: 0` and `segmentCount: 1`. If it exceeds the available single-page height, it throws an error asking the teacher to shorten the question or reduce font size. | **Not implemented for cross-page question fragmentation** | Existing segment fields do not prove automatic fragmentation. The later reflow loop can place separate logical questions on later pages, but an individual oversized question is rejected. |
| Page capacity | The current editor explicitly caps the exam at three A4 pages in page-add, import and question-rebuild paths. | **Current-product constraint** | This is an implementation constraint, not an approved E7 domain rule. It must be reconciled with document/page-flow requirements before release. |
| Question ordering | `_logicalQuestions()` traverses pages in current list order and questions sorted by y; `_edit()` rebuilds in that derived sequence. There is no independent canonical order field in the production model. | **Partially implemented / architectural gap** | Page order and coordinates currently influence logical ordering; canonical order must be represented independently before reorder/reflow is reliable. |
| Question management | The question management page exposes add, edit and delete. No reorder, duplicate, copy or move action was found in the inspected page. | **Partially implemented** | The complete approved question lifecycle remains unimplemented. |
| Templates | `question_template_picker.dart` provides fixed legacy text templates and markers; selection returns editable text. | **Partially implemented** | This is a text-snippet picker, not the extensible 90+ question-form library or typed semantic question catalog. |

### 13.2 Corrected interpretation of side labels and marks

The production `ExamElement` fields `sideLabelRight` and `sideLabelLeft` are serialized and rendered as narrow side columns. The editor exposes them as editable side-label values. Their presence does **not**, by itself, prove that they are the approved canonical question-mark model.

Accordingly:
- The confirmed defect is loss of side-label values in the aggregation/reconstruction paths described above.
- Do not label this conclusively as “question marks lost” until all consumers and the legacy `questionGrades` representation have been traced and their semantics established.
- The approved E7 grading model remains absent from the production question domain: there are no stable question/part grade owners, integer-only validation, derived totals, optional non-scored state, or manual/automatic allocation service in the inspected production model.
- The separate PoC uses `double marks` for both questions and parts. It is test-only scaffolding and conflicts with the owner-approved integer-only rule; it is not a production implementation and must not be reused unchanged.

### 13.3 Persistence, backup, restore and import

**Current document persistence**
- `ExamDocument.toMap()` serializes page elements and sheet settings into `document_json`; the model has no typed E7 question aggregate or typed document Test/Exam metadata.
- SQLite stores document rows and JSON; the current schema version is 2. The existing `grade` column is a legacy grade/class label for the document, not a question mark.
- JSON round-trip tests cover the current generic document model and legacy defaults. They do not prove typed question, question-part, mark, numbering, or ordered image-block round-trips.

**Backup and restore**
- `BackupService.exportBackup()` walks page elements of type `image` and `pdf_background`, reads their files and replaces the content path with an embedded `backup-image|...` payload. A missing referenced page-image file causes backup export to throw.
- Backup import restores those files into app-managed directories and rewrites element content paths before saving the document. The custom school logo is handled separately.
- This is file-path-based page-element backup. It does not preserve E6 AssetIds or E7 question-to-asset relations because those entities do not exist in the current production model.
- The PDF embedded-project payload follows a similar page-element path scan, embeds image bytes and logo bytes when files exist, and restores them into a new app directory on import. This provides a portable representation of the current project format, not proof of the future E6/E7 relation contract.

**Legacy import**
- `LegacyImportService` reads the old SQLite `Tuall` table and `save.xml` / `saveX.xml` preferences, then constructs generic `ExamElement(type: 'question')` records with text and two side-label values.
- It estimates question height and starts a new page when needed. It does not create typed question IDs/parts, grading records, numbering policy, or image relations.
- This is a legacy text-question adapter with a useful preservation path for the fields it imports. It is not a migration into the approved E7 domain model.

### 13.4 PDF & Print boundary — confirmed implementation shape

`ExamEditorPage._exportPdf()` captures each visible paper widget using `RenderRepaintBoundary.toImage()`. `ExamPdfExportService` places each captured PNG as a full-page image in an A4 PDF and attaches `exam_editor_project.json` containing the serialized document and embedded file assets.

Classification:
- **Implemented for current visual export:** raster page capture, A4 PDF creation, editable-project JSON attachment, and image asset embedding.
- **Not implemented for E7 semantic export:** structured question order, typed question/part data, marks, numbering rules, and semantic content-block rendering are not independently consumed by the PDF service.
- **Boundary requirement:** PDF & Print must eventually consume an accepted semantic document/layout result and resolved E6 assets. It must not use editor viewport pixels as the canonical source for question semantics. The current raster path may remain as a compatibility/export mode if separately approved, but it cannot satisfy the semantic E7 output contract alone.

### 13.5 Test evidence status — read-only inspection only

The inspected test sources establish the following authored coverage, not execution:
- `test/models/exam_document_test.dart`: current generic document map round-trip, OCR text element round-trip, and legacy sheet-setting defaults.
- `test/legacy_document_fixtures_test.dart`: legacy page dimensions, fractional geometry preservation, imported-PDF page/background restoration, and PDF page-size fixtures.
- `test/exam_pdf_export_integration_test.dart`: a two-page PDF with raster page images, embedded project JSON and a base64 image asset that can be read back.
- `test/question_template_picker_test.dart`: legacy text template selection.
- `test/engine_poc/question_model_poc_test.dart`: PoC-only typed question/part serialization and simple validation, with decimal-capable `double` marks.

No test execution is claimed. No CI run is claimed. There is no inspected production acceptance test proving E7's approved typed question model, multi-image sequence, question-level placement, integer-only marks, optional/manual/automatic numbering, or complete question lifecycle.

### 13.6 Repository-path correction

The earlier source-reference entry to `lib/features/editor/question_side_panels.dart` is stale for this branch: that file is absent from the audited branch tree. The relevant current grouping, reconstruction, reflow and question-edit code is in `lib/features/editor/exam_editor_page.dart`. No conclusions in this addendum rely on the absent file.

### 13.7 Updated E7 disposition

| Capability family | Current classification |
|---|---|
| Test/Exam typed metadata and approved creation flow | **Not implemented** |
| Production logical question aggregate and stable semantic identity | **Not implemented** |
| Open-ended 90+ question-form library and four teacher entry paths | **Not implemented**; legacy text templates only |
| Main/sub-question typed relationships | **Not implemented** |
| Mixed ordered text/image/table/diagram content blocks | **Not implemented** |
| Multiple question-owned images and E6 AssetId relations | **Not implemented** |
| Free image movement within question content | **Not implemented in inspected editor path** |
| Canonical question ordering independent of page geometry | **Not implemented** |
| Per-question/part optional integer grading and totals | **Not implemented**; legacy side labels are not proven canonical grades |
| Optional manual/automatic numbering policy | **Not implemented** |
| Current generic question add/edit/delete | **Partially implemented** |
| Current legacy document save/restore and backup of generic image elements | **Partially implemented** |
| Current PDF visual export and embedded project recovery | **Implemented for current raster/project format; insufficient for semantic E7** |
| Legacy import adapter | **Partially implemented** |
| Cross-page fragmentation of one logical question | **Not implemented**; oversized question is rejected |
| Side-label preservation during aggregation/new-question creation | **Confirmed defect** |

**Closure remains blocked** by unresolved source tracing for the semantics and consumers of legacy grade fields, by the absence of production E7 domain implementation, and by the need to reconcile E7 with E1, E6, Document Core, Persistence, Page Flow, Command & History and PDF & Print contracts. The proposed three-level decomposition and acceptance matrix remain proposals, not an approved implementation plan.

### 13.8 Next audit actions (no implementation)

1. Trace every read/write of `sideLabelLeft`, `sideLabelRight` and any `questionGrades` identifier across the complete current branch, then map legacy semantics without assuming side labels are canonical marks.
2. Complete the same specification-to-source evidence matrix for E1–E6, distinguishing production code, PoC, tests authored, CI executed and device/output verified.
3. Reconcile the seven-engine register with the detailed E7 findings and correct any stale paths or unsupported claims.
4. Only after the cross-engine audit is complete, prepare the final Phase 2 roadmap and the separate integer-only grading/optional-numbering design for owner review.
5. Do not implement, migrate schemas, run tests/Actions, or build APK until the roadmap and the grading/numbering design have been explicitly approved.



### 13.9 Follow-up trace — legacy fields, model round-trips and backup behavior (2026-11-30)

This follow-up narrows the remaining ambiguity around the legacy fields and the evidence provided by current tests.

**A. Exact meaning of `grade` and side labels in the legacy importer**
- `LegacyImportService` reads `grade` from legacy document-level sources (`N3` or the legacy preference key `<id>_save`) and assigns it to `ExamDocument.grade`. The model documents this field as a legacy class/grade label retained as document metadata.
- For each legacy question, the importer reads map keys `'1'`, `'2'`, `'3'`, and `'4'` as question body, right-side label, left-side label, and font size respectively. It maps keys `'2'` and `'3'` to `sideLabelRight` and `sideLabelLeft`.
- The importer does not map a typed numeric mark, a mark policy, a sub-question mark, or a grade-total record. Therefore the old `grade` document field is conclusively class/grade metadata; the two side-label strings are legacy display fields whose precise semantic meaning is not established as an authoritative grading model by this code.

**B. Correct scope of the existing document tests**
- `test/exam_document_test.dart` contains a serialization test that manually constructs two page fragments with the same `questionGroupId`, `segmentIndex` values 0 and 1, and `segmentCount` 2, then checks JSON round-trip preservation.
- The same test file separately checks round-trip preservation of `sideLabelRight` and `sideLabelLeft`.
- These tests prove that the generic document serializer can preserve explicitly supplied fragment metadata and side-label fields. They do **not** exercise `ExamEditorPage._buildQuestionSegments()`, `_logicalQuestions()`, `_edit()`, multi-page reflow, or the lossy reconstruction path. They therefore do not invalidate the editor-path defects recorded in §13.1.
- `test/exam_pdf_export_integration_test.dart` exercises a generic page image element and the embedded asset payload. It does not establish question-owned asset identity, ordered image/text blocks, or E7 semantic PDF output.
- No test was executed during this audit. The findings describe authored test source only.

**C. Backup/restore contract, more precisely**
- Backup export rewrites the content path of page elements whose type is `image` or `pdf_background` into a base64-bearing `backup-image|...` value; it fails if a referenced file is missing.
- Backup import recreates those files under app-managed `Assets/Images` or `ImportedPdf/PageImages` folders and restores the element content path. It handles the sheet logo separately under Branding.
- The code identifies assets by their current file paths and element types. It has no stable asset ID, ownership record, deduplication policy, or explicit reference graph. The current path-based backup is useful compatibility behavior, but it is not the approved E6 asset registry/identity contract.
- Since question images are not currently authored as ordered question content blocks, this backup behavior must not be presented as proof that future E7 question media is fully backed up.

**D. Branch-wide source inventory and limits**
- The branch tree was fetched recursively and contained 93 tracked files at the audited commit. The production source paths reviewed for this trace include the document model, editor, question management page, backup service, legacy importer, PDF export service, database and relevant test files.
- The exact identifiers `sideLabelRight` and `sideLabelLeft` are defined on `ExamElement`, serialized/deserialized there, populated by the legacy importer and edited/rendered in the current editor. Their critical reconstruction path is `_logicalQuestions()` and the creation branch in `_edit()`.
- No production `questionGrades` model/service or typed `marks` field was found in the inspected production model/editor/data files. The only explicit `marks` model found in the E7 PoC is `double`-typed and test-only.
- The recursive tree and selected source review are not equivalent to a successful execution of a full static-analysis/search suite. Absence claims are limited to the inspected branch tree and files; they should not be inflated into a claim that every possible dynamic/serialized legacy key has been exhaustively decoded.

**Updated interpretation:** there are two separate preservation truths. The generic serializer can preserve fragment and side-label values when they are already present in the document object; the current editor's logical-question reconstruction can still discard side-label values before saving. The legacy importer preserves two side-label strings as display fields, but does not establish that either one is the approved question-grade record. This distinction is now explicit and supersedes any broader reading of the earlier findings.
