# PDF Responsibilities Across the Seven-Engine Architecture
## Research handoff and responsibility-transfer draft

**Status:** Draft for architectural review — not approved  
**Prepared:** 2026-11-28  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Draft branch:** `docs/pdf-responsibility-transfer-draft`  
**Base branch:** `phase-2-engine-map`  
**Purpose:** Preserve the seven-engine map, reconcile the older modular architecture with the Phase 2 map, and identify every PDF responsibility whose owner is explicit, partial, or still missing.

> This document records research findings and open questions. It does not change the seven-engine count, approve a new engine, finalize any engine contract, or authorize implementation.

---

## 1. Executive finding

The apparent disagreement about whether PDF is an engine comes from two different architectural taxonomies:

1. The older `MODULAR_EDITOR_ARCHITECTURE.md` explicitly described a standalone **PDF engine** and a separate **Export/print engine**. Its status says that it was an accepted architectural direction whose implementation had not yet migrated.
2. The later `PHASE-2_ENGINE_MAP_RESEARCH.md` explicitly defines seven engines, E1–E7, and lists **Export/Print** under shared infrastructure. PDF is not one of the seven named engines.
3. The later document nevertheless retains the heading **“PDF/Export Engine — existing implementation audit”** in its implementation-audit section. That heading is an audit label; it does not add an eighth engine to the E1–E7 map.
4. Moving PDF output and printing into shared infrastructure does not, by itself, prove that PDF opening, import, page analysis, geometry preservation, or text extraction acquired a new owner.

**Current architectural conclusion:** PDF was a standalone engine in the older design, but it is not named as one of the seven engines in the Phase 2 map. PDF output/printing is classified as shared infrastructure in that map. Ownership of the full PDF-import pipeline remains insufficiently specified and must be resolved responsibility by responsibility.

## 2. Evidence and source hierarchy

### 2.1 Older modular architecture

Source: [MODULAR_EDITOR_ARCHITECTURE.md — architecture/modular-editor-foundation](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/architecture/modular-editor-foundation/docs/architecture/MODULAR_EDITOR_ARCHITECTURE.md#L43-L54)

- Blob SHA observed: `024d5a8e7ab9ab6956e44bee5862ec9f3bbc8b07`.
- The document status is “Accepted architecture direction; implementation not yet migrated.”
- Section 4 lists separate modules for Document Core, Canvas/layer, Document-flow, PDF, Background/image, Render/preview, Export/print, and Persistence/backup.
- The PDF row assigns opening/importing PDF, preserving original page geometry, extracting supported text, overlaying edits, and exporting PDF to the PDF engine.
- The separate Export/print row assigns producing PDF and print output from the shared document, preferring vector text where supported and raster fallback only where needed.
- The same older document says the editor UI is an orchestration shell and that engines must not own editor-screen state.

This is evidence of an earlier modular design with a PDF module distinct from Export/print. It is not evidence that this design was implemented or that PDF belonged to the later E1–E7 taxonomy.

### 2.2 Phase 2 seven-engine map

Source: [PHASE-2_ENGINE_MAP_RESEARCH.md — phase-2-engine-map](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/phase-2-engine-map/docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md#L20-L79)

- Blob SHA observed: `fb3a319732b93bed0c8ab76512c3df94273cc46a`.
- The document identifies itself as a draft research baseline, in progress.
- Section 2 defines the seven engines by name and responsibility.
- Section 3 explicitly classifies Document Core/Schema, Command & History, Persistence, Assets storage, Export/Print, Fonts, and Test infrastructure as shared infrastructure, not additional engines.
- E1 explicitly does not own PDF file generation.
- The technology matrix lists PDF as an open research concern, with `pdf` and `printing` as candidates; this does not make PDF an eighth or one of the seven engines.

### 2.3 PDF implementation audit in the Phase 2 document

Source: [Section 34 — PDF/Export Engine audit](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/phase-2-engine-map/docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md#L822-L844)

Section 34 records the existing export path as a raster capture of rendered pages, then insertion into an A4 PDF. It also distinguishes three flows that must not be conflated:

- PDF import;
- existing PDF backgrounds;
- generated PDF output.

The section explicitly says their contracts should be separated. Its title uses “PDF/Export Engine” as an audit heading, but the formal E1–E7 list and shared-infrastructure section remain the controlling classification in this document.

### 2.4 Evidence status

The two architecture documents above were fetched from the named branches in this review. The current-main import implementation was also inspected. Other cross-repository comparisons and historical observations recorded in the accompanying investigation messages are retained below as investigation findings; where this draft does not reproduce a fresh source excerpt or commit-level comparison, that provenance is stated rather than silently presenting it as a new independent verification.

---

## 3. The seven engines — names and boundaries

The following list is transcribed from Section 2 of the Phase 2 map. It is the seven-engine taxonomy used by that document.

| ID | Engine | Primary ownership | Explicit exclusions / boundary |
|---|---|---|---|
| E1 | Page & Canvas Engine | Page formats/bounds, logical coordinates, viewport transforms, zoom/pan, hit testing, selection, move/resize, snapping/alignment, layers/z-order, page navigation | Question semantics, text-formatting internals, persistence, PDF file generation |
| E2 | Text Engine | Text runs/spans, Arabic RTL and mixed scripts, diacritics, font metrics/styles/alignment, wrapping, caret/selection, text measurement | Page placement and exam question numbering |
| E3 | Mathematics & Matrix Engine | Editable math source and structure, equations, fractions, roots, scripts, symbols, matrices, sizing/rendering | Page placement and general text editing |
| E4 | Geometry Engine | Geometric primitives, measurements, labels, constraints, manipulation handles | General canvas navigation and document persistence |
| E5 | Chemistry Engine | Chemical formula semantics, scripts/charges, reaction arrows, state symbols, formula/equation composition, later structural diagrams | Generic text and general math expressions |
| E6 | Assets Engine | Asset registry/IDs, local file storage, intake from gallery/camera/files, metadata, crop/scale/rotate, image references, portability, missing-asset handling | Page layout and image drawing |
| E7 | Exam & Question Engine | Question types/templates, choices, marks, subparts, numbering/order, groups, page-flow constraints, reusable templates, exam-specific rules | Generic text rendering, page viewport, math/chemistry rendering |

**Important boundary interpretation:** E6 owns asset intake and lifecycle. That does not automatically make it the owner of PDF document parsing or PDF page interpretation. E1 owns page/canvas geometry and interaction; that does not automatically make it the owner of PDF file decoding. E2 owns text representation and editing; that does not automatically make it the owner of extracting text from a PDF source file.

## 4. Shared infrastructure in the Phase 2 map

The later map places the following outside the seven engines:

- **Document Core / Schema:** canonical portable document model, typed elements, stable IDs, schema version, explicit migrations.
- **Command & History:** mutation commands, undo/redo, coalescing, shared source of truth.
- **Persistence:** SQLite metadata/document payload, autosave, recovery, integrity validation.
- **Assets storage:** managed files and IDs, safe resolution during backup/import.
- **Export/Print:** PDF layout renderer consuming canonical document data; separate screen and PDF outputs; vector text/shapes preferred, raster only where needed.
- **Fonts:** font registry, embedding policy, licensing, measurement consistency.
- **Test infrastructure:** unit/integration/golden tests, PDF inspection, Arabic/RTL and device coverage.

This classification establishes the output/print boundary. It does not specify a complete PDF-import service or parser owner.

---

## 5. Responsibility-transfer matrix

The matrix compares the older PDF engine responsibilities with the later Phase 2 ownership model. “Gap” means that the later map does not explicitly assign the complete responsibility; it does not mean the product must necessarily create another engine.

| Older PDF responsibility | Later architectural relationship | Current finding |
|---|---|---|
| Open/read PDF files | E6 can intake and store files; no explicit PDF parser owner is named | **Ownership gap** for PDF-specific opening/decoding |
| Import PDF pages | E6 owns general file/asset intake; E1 owns page/canvas concerns; no complete PDF-import owner is defined | **Ownership gap** for orchestration and parsing |
| Preserve original page geometry | Document Core stores page dimensions; E1 owns page boundaries/logical coordinates | **Partial mapping only**; preservation of source PDF geometry and boxes is not explicitly contracted |
| Extract supported text | E2 owns text structure, formatting and editing; PDF extraction is not expressly assigned to E2 | **Ownership gap** at the extraction boundary |
| Convert extracted text to editable elements | E2 owns text semantics; E7 owns question semantics where applicable; Document Core owns canonical typed data | **Cross-engine contract needed**; no sole owner is established |
| Retain page appearance/background | E6 owns asset identity/storage; Document Core describes page/background data; E1 participates in page composition | **Partial redistribution**; responsibilities and handoff are not fully specified |
| Overlay edits on imported PDF | E1 handles placement/layers; E2 handles text; E6 manages referenced assets; Document Core holds canonical state | **Distributed responsibility**, but composition and editability contract remains open |
| Generate PDF from canonical document | Shared Export/Print infrastructure | **Explicit reclassification** from the older PDF-engine row |
| Print output | Shared Export/Print infrastructure | **Explicit reclassification** |
| Keep editor-screen state out of PDF service | UI is orchestration; engines/services must not own screen state | **Principle retained**, current implementation still needs extraction |

### 5.1 Specific distinction: asset import versus PDF import

A PDF is a file asset, but PDF import is more than copying bytes into managed storage.

A complete PDF-import workflow may include:
1. accepting and retaining the source file;
2. reading the PDF structure and page count;
3. reading page dimensions and relevant page boxes/rotation/units;
4. rendering page appearances or retaining a suitable page representation;
5. extracting supported text and its geometry;
6. deciding whether extracted text becomes editable text elements, remains part of a flattened background, or is handled through another explicit policy;
7. creating canonical page/background/element records;
8. resolving assets and preserving provenance;
9. validating page limits, unsupported content and recoverable failures.

E6 can own the managed-file and asset-registry portions without thereby owning all nine stages. The complete pipeline needs an explicit contract and owner/orchestrator.

### 5.2 Specific distinction: PDF text extraction versus text editing

E2’s ownership of text runs, RTL, font metrics, wrapping and editing does not prove that E2 should parse PDF content streams or interpret PDF text matrices and glyph positioning. A PDF reader/extractor may need to produce a neutral extraction result that is then mapped into E2-compatible text elements through a defined adapter.

The contract must state:
- which layer reads PDF text;
- what coordinate frame and units extracted bounds use;
- how font/style metadata and reading order are represented;
- how unsupported glyphs, encoding, clipping and multi-column order are handled;
- whether extracted text is editable, searchable-only, or retained in the page background;
- how duplicate text is prevented when a rendered background and editable overlay coexist.

### 5.3 Specific distinction: page geometry versus page rendering

Document Core should be the canonical owner of persisted document/page geometry and schema semantics, while E1 owns page/canvas interaction and coordinate transforms. A PDF import adapter must not silently normalize every source page to A4 if the architecture requires preserving original page geometry.

The exact representation of PDF MediaBox, CropBox, Rotate, UserUnit and any relevant page transform must be decided in the document/page contract before implementation. This draft does not assert that those fields are already represented by the current schema.

---

## 6. Current implementation evidence

### 6.1 Current `main` PDF-import path

Inspected file: [exam_editor_page.dart on main](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/main/lib/features/editor/exam_editor_page.dart)

The inspected `_importPdf()` path currently performs multiple stages inside the editor page:

- opens the selected PDF through the file picker;
- copies the original PDF into app-managed `ImportedPdf/Originals`;
- attempts to restore this editor’s embedded editable-project payload first;
- otherwise opens the PDF through Syncfusion for text extraction and pdfx for page rendering;
- extracts text lines and their bounds;
- computes scale factors against a fixed 595 × 842 target;
- creates text `ExamElement` objects;
- renders each source page to an image;
- masks extracted text from the rendered image where applicable;
- stores the resulting page image as a `pdf_background` element;
- creates each imported `ExamPage` with width 595 and height 842.

The relevant inspected source range is approximately lines 455–629 in the fetched `main` version. The file blob SHA observed was `f55f7d1c619ff615b962e69986304c176eeda1c8`.

**What this proves:** PDF intake, PDF-specific extraction, page rendering, text-to-element conversion, background creation and page construction are currently orchestrated inside `exam_editor_page.dart`.

**What this does not prove:** It does not prove that the current implementation satisfies the older PDF-engine contract, preserves original PDF page geometry, or has a clean owner boundary.

### 6.2 Geometry preservation concern

The current generic import path calculates:

- `scaleX = 595.0 / page.width`
- `scaleY = 842.0 / page.height`

and creates the resulting page with fixed dimensions:

- `width: 595`
- `height: 842`

The background element is likewise created at 595 × 842. This is evidence that the inspected import path maps source-page content into a fixed A4-like logical frame. It is not evidence that the original source page dimensions and page-box semantics are preserved in the imported document.

The original PDF is copied into app storage, but retaining the source file is not equivalent to preserving its page geometry as canonical document data.

### 6.3 Export baseline

The older architecture document and the Phase 2 audit both describe the existing raster-capture export approach. The Phase 2 audit states that the visible page is captured as PNG and inserted into an A4 PDF, while an editable project payload is attached separately.

The Phase 2 map sets vector/text output as a research target and explicitly says that the existing raster path is not yet a solved vector/text engine. The existence of a PDF file or an embedded editable-project attachment must not be confused with vector PDF output or a complete PDF import/export engine contract.

---

## 7. What the investigation messages add

The following findings were supplied from the preceding investigation and are preserved as part of this handoff:

1. The older architecture listed eight architectural modules, including Document Core, Canvas/Layer, Document Flow, PDF Engine, Background/Image, Render/Preview, Export/Print and Persistence/Backup. This is a different decomposition from E1–E7, not an earlier version of the same seven identifiers.
2. The older PDF engine had a wider scope than PDF output: opening/importing, original page geometry, text extraction, overlays and PDF export.
3. The later Phase 2 map moved generated PDF output and printing into shared Export/Print infrastructure.
4. E6’s asset lifecycle overlaps with PDF file retention and background assets, but does not explicitly absorb PDF parsing or page/text extraction.
5. The current import workflow was reported to behave similarly in the old and new repositories, normalizing imported page content to 595 × 842. The current-new-repository implementation was directly inspected in this review; the old-repository comparison remains an attributed prior-investigation finding in this draft.
6. A `feature/vector-pdf-export` branch was reported to contain an experimental `ExamPdfExporter` that draws document elements into PDF and tests export/attachments/asset restoration. It is not merged into `main`, remains A4-oriented according to the prior investigation, and does not establish ownership or correctness of general PDF import.
7. The prior investigation reported the same Phase 2 map and vector-export branch commit identities in the old and new repositories, while their `main` branches differ. Those cross-repository comparisons should be retained with their exact comparison output in a later evidence appendix if this document is to become an audit-grade record.

These are not grounds to change the architecture without further source-level verification.

---

## 8. Vector PDF branch — evidence boundary

The prior investigation identified `feature/vector-pdf-export` as an experimental vector-output implementation. Its relevance is limited:

- it may provide implementation evidence for rendering canonical document elements to PDF;
- it may help evaluate text extraction/selectability and asset attachment behavior;
- it does not establish the PDF-import parser boundary;
- it does not establish preservation of arbitrary source PDF page geometry;
- it is not part of `main` and must not be treated as production architecture or an approved engine;
- no new test was run for this handoff.

Therefore, the vector-export branch is a candidate implementation reference, not proof that the old PDF engine has been fully replaced.

---

## 9. Open architectural questions

The following questions must be answered before the responsibility matrix can be approved.

### A. PDF import owner and orchestration
1. Which contract owns the complete PDF-import workflow?
2. Is it a dedicated PDF adapter/service under shared infrastructure, a distinct capability owned by a future engine boundary, or another explicit structure?
3. Which component coordinates E6 asset intake, PDF parsing, E1 page geometry, E2 text conversion and Document Core mutations?
4. Which component owns validation, cancellation, rollback and partial-failure recovery?

### B. Source page geometry
5. What exact source geometry must be preserved: MediaBox, CropBox, Rotate, UserUnit, page dimensions and effective visible bounds?
6. What is the canonical coordinate frame stored in Document Core?
7. How are PDF points mapped to logical page units without silently forcing A4?
8. How are rotated pages, non-zero box origins and differing page sizes represented?
9. What compatibility adapter is required for existing imported documents already normalized to 595 × 842?

### C. Text extraction and editable conversion
10. Which layer performs PDF text extraction?
11. What neutral extraction DTO is passed to E2 or the document mutation boundary?
12. How are reading order, RTL, font metadata, glyph bounds, clipping, columns and unsupported encodings handled?
13. What is the policy for image-only/scanned pages where no text is extractable? OCR is not currently evidenced in the inspected path.
14. How are text overlays aligned with the rendered page so masking does not erase neighboring content or duplicate glyphs?

### D. Background and asset lifecycle
15. Does E6 own only the source PDF and generated page-image assets, or also their provenance and lifecycle relationship?
16. Does Document Core store a typed PDF-page background descriptor, a generic asset reference, or both?
17. How are source PDF, rendered page image and extracted text linked by stable IDs?
18. How do backup/restore and missing-asset recovery preserve those relationships?

### E. Export and print
19. What is the precise contract between canonical document data and the shared PDF/Print renderer?
20. How are page size, crop, fonts, RTL, math, chemistry, geometry, images and unsupported elements represented in export?
21. What are the vector/raster fallback rules?
22. How is preview/export parity proven without using the screen widget tree as the PDF renderer?

### F. Document Core and engine integration
23. Which page/background/source metadata belongs in Document Core?
24. Which import results enter the document only through validated commands?
25. How do import operations participate in revision, history, snapshot and failure recovery?
26. How are legacy JSON, backup and embedded-project PDF payloads kept readable?

---

## 10. Provisional target responsibility split — for review only

This is a proposed boundary map to guide contract investigation, not an approved assignment.

| Concern | Candidate architectural owner | Required clarification |
|---|---|---|
| Canonical page dimensions, page identity, background descriptor, source provenance | Document Core | Schema fields, migration and invariants |
| Page coordinate transforms, visible page bounds, placement and layer composition | E1 | PDF-to-page transform contract; no file parsing implied |
| Text-run representation, editable text behavior and text layout | E2 | Input contract from PDF extraction; extraction itself not assumed |
| PDF source parsing, page-box inspection, rendering and text extraction | **Unassigned PDF-specific adapter/capability** | Must be assigned explicitly; do not silently place it in E1/E2/E6 |
| Stable asset IDs, managed source-file storage, rendered page-image lifecycle | E6 | Source PDF vs derived page images; provenance and restore |
| Question semantics inferred or reconstructed from imported content | E7, only when applicable | No automatic question semantics should be inferred from plain extracted text |
| PDF generation and print integration from canonical document | Shared Export/Print | Renderer contract and vector/raster acceptance |
| Import transaction, validation, revision and recovery | Document Core + Command/History contracts, coordinated by importer | Atomicity, rollback, undo/history and failure semantics |

The phrase **“unassigned PDF-specific adapter/capability”** is intentionally descriptive. It is not a proposal to add an eighth engine. The final architecture may place this capability under a shared subsystem or assign it through an existing contract, but that decision requires explicit evidence and approval.

---

## 11. Constraints and non-decisions

- Do not change the seven-engine count based on the older modular taxonomy.
- Do not treat the older PDF Engine as if it had already been implemented.
- Do not assume E6 owns PDF parsing merely because it owns file/asset intake.
- Do not assume E2 owns PDF text extraction merely because it owns editable text.
- Do not assume E1 owns PDF decoding merely because it owns page geometry and canvas interaction.
- Do not treat PDF/Print output as proof that PDF import is architecturally owned.
- Do not treat the vector-export branch as merged or production-approved.
- Do not change Document Core contracts based on this draft alone.
- Do not modify production files, create implementation branches, commit code, or run tests as part of this research handoff.
- Preserve the deferred marks/grades issue until the Document Core contract and implementation plan are completed and approved.
- Maintain the project rule that existing tests and CI history must be searched across branches before proposing any new test.

---

## 12. Next investigation sequence

1. **Establish source provenance:** record exact commit SHAs and compare metadata for the older architecture branch, Phase 2 map branch, current `main`, and vector-export branch in both repositories.
2. **Audit all PDF-related contracts and references:** search every architecture document and source file for PDF import, page boxes, extraction, background, export, print, embedded payload and asset references.
3. **Trace the import call graph:** follow picker → source retention → PDF parser → page geometry → text extraction → rendering → masking → element creation → document mutation → persistence.
4. **Trace the export call graph separately:** canonical document → render specification → PDF renderer → attachments → print/share.
5. **Inspect Document Core contracts:** identify the fields and lifecycle needed for source-page geometry, background identity, provenance, import transaction and compatibility.
6. **Build a responsibility-by-responsibility evidence ledger:** each row must include the older requirement, later owner statement, actual implementation location, branch/commit, evidence status and unresolved gap.
7. **Propose exact boundary language:** define the importer/PDF adapter, E1/E2/E6 handoffs, Document Core fields and shared Export/Print contract.
8. **Present the proposal for user approval:** do not edit the engine map or implement the proposed contracts before approval.

No code was modified and no tests were run for this draft.

---

## 13. Source index

1. Older modular architecture, PDF and Export/print rows:  
   https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/architecture/modular-editor-foundation/docs/architecture/MODULAR_EDITOR_ARCHITECTURE.md#L43-L54
2. Phase 2 engine map and shared infrastructure:  
   https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/phase-2-engine-map/docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md#L20-L79
3. Phase 2 PDF/Export audit:  
   https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/phase-2-engine-map/docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md#L822-L844
4. Current `main` import implementation:  
   https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/main/lib/features/editor/exam_editor_page.dart
5. Phase 2 deliverables and closure requirements:  
   https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/phase-2-engine-map/docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md#L135-L151

**Review status:** Awaiting architectural review. This document is a research handoff, not a final architecture decision record.
