# Phase 2 — PDF Import, Page Preservation & PDF/Print Boundaries

**Status:** Draft — research and proposed decisions; not approved; not closed  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Working branch:** `phase-2-engine-map`  
**Date opened:** 2026-11-28  
**Scope:** Phase 2 architecture research only. No production implementation, dependency adoption, schema change, test creation/execution, or Phase 2 closure is authorized by this document.

> **Decision rule:** Every item marked **Proposed** is a reviewable recommendation, not an approved project decision. The project owner may accept, amend, defer, or reject it. This document remains open until the owner explicitly authorizes closure.

## 1. Purpose and architectural question

The earlier modular architecture described a standalone PDF Engine responsible for opening/importing PDF, preserving original page geometry, extracting supported text, overlaying edits, and exporting PDF. It separately described an Export/Print Engine that produces PDF and print output from the shared document.

The later Phase 2 engine map defines seven engines (E1–E7) and classifies PDF & Print as a critical shared output/integration system, not an eighth engine. The newer map also explicitly distinguishes PDF import, existing PDF backgrounds, and generated PDF output as separate flows.

This document resolves neither classification by label alone. It investigates the actual responsibilities and proposes a boundary model that preserves the seven-engine map while preventing PDF import responsibilities from becoming ownerless or being placed inside the editor screen.

### 1.1 Questions to resolve

1. Who owns acquisition, validation, parsing, page metadata, text extraction, page rendering, and import staging?
2. Which responsibilities belong to E1, E2, E6, and Document Core?
3. What is the contract between PDF Import and PDF & Print?
4. How are source PDF geometry, crop, rotation, coordinate transforms, and per-page dimensions preserved?
5. How do we distinguish a faithful visual import from an editable-text reconstruction?
6. How are original PDFs and generated page images stored, identified, restored, and reclaimed?
7. How does import commit into Document Core without bypassing validation, revision, snapshot, and asset consistency rules?

## 2. Existing project baseline — verified repository evidence

The following are source/document facts, not target architecture approvals.

### 2.1 Seven-engine map and shared systems

The Phase 2 engine map defines:

- **E1 — Page & Canvas:** page formats/boundaries, logical coordinates, viewport transforms, zoom/pan, hit testing, selection, move/resize, snapping/alignment, layers and page navigation.
- **E2 — Text:** text runs/spans, Arabic RTL, mixed Arabic/Latin, diacritics, font metrics, styles, alignment, wrapping, caret/selection and text measurement.
- **E6 — Assets:** asset registry, stable asset IDs, local file storage, import from gallery/camera/files, metadata, crop/scale/rotate, image references, portability and missing-asset handling.
- **Shared systems:** Document Core/schema, command/history, persistence, asset storage, Export/Print, fonts and test infrastructure.

E1 explicitly does not own persistence or PDF file generation. E2 does not own page placement. E6 does not own page layout or image drawing.

Source: [PHASE-2_ENGINE_MAP_RESEARCH.md — engine map and shared infrastructure](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/phase-2-engine-map/docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md#L20-L79).

### 2.2 Existing PDF implementation audit

The existing research-branch audit records that the current export path captures the rendered page from a `RepaintBoundary` to PNG, inserts that image into an A4 PDF, then attaches a portable project payload. It also records that the visual output is rasterized, and that PDF import, existing PDF backgrounds, and generated PDF output are different flows requiring separate contracts.

Source: [PHASE-2_ENGINE_MAP_RESEARCH.md — PDF/Export audit](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/phase-2-engine-map/docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md#L822-L852).

### 2.3 E6 is not the PDF parser

The E6 audit says PDF pages/backgrounds and ordinary images should share storage and portability primitives without conflating their rendering or editing behavior. The existing model uses path-based payloads in places; stable asset IDs and a canonical registry are not yet established in the inspected baseline.

Source: [PHASE-2_ENGINE_MAP_RESEARCH.md — Assets audit](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/phase-2-engine-map/docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md#L644-L668).

### 2.4 Current implementation is not the target boundary

The inspected `_importPdf()` flow is embedded in `lib/features/editor/exam_editor_page.dart`. It copies the original PDF, opens it through separate PDF libraries for text extraction and page rendering, normalizes extracted text coordinates to 595×842, rasterizes each page, masks extracted text regions, and creates a `pdf_background` element. This is a legacy implementation observation, not a recommended design.

New repository source: [exam_editor_page.dart — PDF import](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/main/lib/features/editor/exam_editor_page.dart#L455-L629).

Old repository source: [exam_editor_page.dart — PDF import](https://github.com/Xhdkxnnd/exam-editor-pro/blob/main/lib/features/editor/exam_editor_page.dart#L435-L605).

The forced 595×842 page model is not proof that the source page geometry is preserved. It is evidence that the inspected path normalizes pages to an A4-like coordinate rectangle.

## 3. External technical research

### 3.1 PDF is a page-description format, not a semantic word-processing format

The current PDF 2.0 specification is ISO 32000-2:2020; ISO confirms that the standard was reviewed and remains current in 2026. Its scope covers PDF writers, readers, interactive processors, and other PDF processors. It does not prescribe a particular application UI or rendering implementation.

- [ISO 32000-2:2020 — official ISO record and scope](https://www.iso.org/standard/75839.html)
- [PDF Association — ISO 32000-2 and errata resources](https://pdfa.org/resource/iso-32000-2)

**Architectural implication:** PDF import must be treated as interpretation of a page-description format. Extracted text is not automatically equivalent to the original semantic structure, paragraphs, tables, questions, or editable text runs in this product.

Apache PDFBox explicitly warns that PDF does not require page text to be stored in a human reading order; extraction order may follow the content stream and position sorting is an approximation. This is especially material for multi-column, mixed-direction, positioned, and Arabic content.

- [Apache PDFBox PDFTextStripper source and extraction-order warning](https://github.com/apache/pdfbox/blob/trunk/pdfbox/src/main/java/org/apache/pdfbox/text/PDFTextStripper.java)

**Proposed rule:** Never promise lossless semantic reconstruction from arbitrary PDF text extraction. Preserve a faithful visual representation independently of any editable-text reconstruction.

### 3.2 Page geometry must be preserved before any product normalization

PDF page geometry is not safely represented by width and height alone.

The PDF page model includes page boundary rectangles such as:

- `MediaBox`: physical medium boundary.
- `CropBox`: visible region; defaults to MediaBox when absent.
- `BleedBox`, `TrimBox`, `ArtBox`: production/printing boundaries where present.
- `Rotate`: page display/print rotation, potentially inherited in the page tree.
- `UserUnit`: scale of default user-space units where supported; default user-space units are 1/72 inch when absent or unsupported.

PDF default user space uses positive X to the right and positive Y upward, while display/device coordinate spaces commonly use a top-left origin. A PDF consumer applies transformations to map page coordinates to device coordinates. The visible region can differ from the physical media rectangle.

References:
- [Adobe PDF Reference — user space, CropBox and coordinate transformation](https://opensource.adobe.com/dc-acrobat-sdk-docs/pdfstandards/pdfreference1.5_v6.pdf) (legacy PDF 1.5 reference; useful explanatory material, not a substitute for current ISO 32000-2).
- [PDF.js Page API — view, userUnit, rotation and viewport transform](https://mozilla.github.io/pdf.js/api/draft/api.js.html).
- [ISO 32000-2:2020](https://www.iso.org/standard/75839.html).

**Proposed rule:** Import metadata must retain the effective source page geometry and enough source provenance to reproduce its visible region. Do not silently replace every imported page with A4 dimensions. Any conversion to the product's canonical page coordinate system must be explicit, reversible through a recorded transform, and separate from the source metadata.

### 3.3 Mature PDF processors separate parsing, interpretation, rendering and UI

Two established implementations illustrate this separation:

- Mozilla PDF.js separates a Core layer for parsing and interpretation, a Display layer for document/page APIs and rendering integration, and a Web Viewer for user interface. Its core parsing work is isolated in a worker and exposed through explicit APIs.
  - [PDF.js architecture overview](https://github.com/mozilla/pdf.js/blob/master/AGENTS.md#architecture)
- PDFium documents a page lifecycle that separates parsing, decoding, logical page representation, rendering, and rasterization; it also distinguishes PDF user space from device space.
  - [PDFium core architecture README](https://pdfium.googlesource.com/pdfium/+/refs/heads/main/core/README.md)

**Architectural implication:** The editor page/widget should orchestrate user intent only. Parsing, page inspection, text extraction, rendering and conversion should be behind a PDF-processing boundary. UI/viewer code should not become the PDF document model or directly commit imported elements.

### 3.4 Flutter package capabilities are not interchangeable

The public package documentation describes different capabilities:

- `pdfx` is primarily a cross-platform PDF page renderer/viewer. Its documented renderer opens documents/pages and renders pages to images; its platform backends differ by target platform.
  - [pdfx package documentation](https://pub.dev/packages/pdfx)
- `syncfusion_flutter_pdf` supports opening/modifying PDF documents and text extraction. Its extraction API can expose text lines, bounds, font names, font sizes, styles, words and glyphs.
  - [Syncfusion Flutter PDF — text extraction](https://help.syncfusion.com/document-processing/pdf/pdf-library/flutter/working-with-text-extraction)
  - [Syncfusion Flutter PDF — package capabilities](https://pub.dev/packages/syncfusion_flutter_pdf)

**Proposed evaluation rule:** A renderer is not automatically a parser/extractor, and a text extractor is not automatically a faithful renderer. If multiple libraries are used in one import pipeline, their page dimensions, rotations, crop interpretation and coordinate conventions must be reconciled by a documented adapter and verified against the same corpus. Package selection remains open pending version, license, platform, offline, maintenance, memory, security and parity review.

## 4. Proposed responsibility boundaries

The following is the recommended target split for owner review. It deliberately retains seven engines and introduces no eighth engine.

### 4.1 PDF Import subsystem — shared document-ingestion capability

**Proposed ownership:** a dedicated PDF Import application/service boundary within shared PDF infrastructure, separate from the PDF & Print output pipeline. It is not a new domain engine and does not own the canonical document model.

It owns the import workflow and PDF-specific interpretation:
- accept an input source reference and import options;
- validate file type, size/page limits, encryption/password state and parser errors;
- open/parse the PDF through a replaceable processor adapter;
- inspect page tree and effective page metadata;
- expose source page boxes, rotation, user unit, dimensions and source coordinate frame;
- request text extraction and retain raw text items, glyph/line bounds and extraction provenance;
- request page rendering for visual preservation and previews;
- produce a typed, staged import package with page metadata, visual derivatives, extracted-content candidates, warnings and source provenance;
- report partial extraction, unsupported features and fidelity limitations explicitly.

It does **not**:
- own persistent document/page/element identities;
- write SQLite or publish Document Core snapshots directly;
- define the canonical page coordinate system;
- implement Arabic text shaping or the product's editable text model;
- own permanent asset storage/reference accounting;
- infer exam questions, marks, numbering or E7 semantics;
- own the final PDF export or print renderer.

### 4.2 E1 — Page & Canvas

**Owns:**
- the product's canonical page-space contract once approved;
- page dimensions/orientation as represented in the product document;
- transforms between canonical page space and viewport/screen space;
- page presentation, hit testing, selection, move/resize and overlays.

**PDF import interaction:** receives validated page geometry and an explicit source-to-canonical transform in the staged import package. E1 applies canonical page-space and viewport rules after import. E1 does not parse PDF syntax, inspect PDF page dictionaries, extract text or render original PDF bytes.

### 4.3 E2 — Text Engine

**Owns:**
- the product's typed text-run representation;
- Arabic RTL/Bidi, shaping, font/style semantics, wrapping, measurement and editing behavior;
- normalization of imported text into supported product text structures, where confidence and fidelity requirements permit.

**PDF import interaction:** receives extracted text candidates with source text, bounds, font metadata and coordinate provenance. It decides how those candidates map to product text runs and which source details cannot be represented. It must not assume that extracted reading order is correct or that a line is equivalent to a paragraph.

The PDF Import subsystem extracts and reports; E2 interprets and owns editable text semantics.

### 4.4 E6 — Assets Engine

**Owns:**
- stable AssetId, asset manifest and metadata;
- managed local storage, content integrity/hash, portability, deduplication policy, missing-asset handling, lifecycle and safe reclamation;
- registration of original PDF bytes and derived raster page images as assets.

**PDF import interaction:** receives byte streams or staged files and registers them through the asset lifecycle contract. The PDF Import subsystem must not use raw filesystem paths as durable identity or delete shared assets itself. The original PDF and generated page images are distinct assets/representations with explicit relationships.

E6 stores and manages the bytes; it does not parse PDF semantics or decide how page content is drawn.

### 4.5 Document Core — canonical document authority

**Owns:**
- DocumentId, PageId, ElementId and schema authority;
- canonical page/element model and compatibility/migration rules;
- validation and mutation/commit lifecycle;
- revision/snapshot publication and read consistency;
- references to AssetIds and the exact asset manifest associated with a committed document.

**PDF import interaction:** accepts a validated import plan/package and commits it through the approved mutation/validation/commit path. It allocates or validates durable identities according to the approved identity contract. Import must be atomic at the document/asset-manifest boundary: a failed import must not publish a partially constructed document or orphaned references.

The approved Document Core directions already require immutable snapshots, revision-bound reads, compare-and-swap, Persist-Then-Publish, publication barriers, stable asset identity, consistent backup manifests and durable recovery. PDF import must conform to these directions; it must not invent a parallel persistence path.

### 4.6 PDF & Print — output pipeline

**Owns:**
- deterministic rendering of a committed DocumentSnapshot to PDF/print;
- mapping canonical page geometry to output page geometry;
- vector text/shapes where supported, image rasterization only where required;
- font and asset resolution for output;
- print/export diagnostics and output fidelity.

**Does not own:** opening arbitrary source PDFs, reconstructing imported text, or committing imported documents.

The PDF Import and PDF & Print pipelines may share low-level PDF libraries or coordinate utilities, but they have distinct contracts and lifecycles.

### 4.7 E7 — Exam & Question

E7 owns exam/question semantics. Generic PDF import may create generic supported content or a preserved background. It must not infer question groups, marks, numbering, answer areas or exam-specific structure without an explicit, separately designed recognition feature and confidence/review contract.

## 5. Proposed import pipeline

The following is a target workflow proposal, not an implementation plan approved for execution.

1. **Acquire:** UI obtains a user-selected source reference; the import service receives a source handle, not editor widget state.
2. **Preflight:** validate format, file size, page count, encryption/password, parser support and resource limits. Return explicit errors/warnings.
3. **Preserve source:** register/copy original bytes through E6 and obtain a stable AssetId. Retain source hash and metadata.
4. **Inspect:** parse page tree and compute effective page metadata, including inherited attributes, page boxes, rotation and user unit.
5. **Establish transforms:** calculate a source-PDF-user-space to canonical-page-space mapping using explicit page-box and rotation policy. Do not normalize by width/height ratios alone.
6. **Extract candidates:** collect text/glyph content and source bounds. Preserve raw extraction order and geometry; any reading-order reconstruction is a separate heuristic result with confidence and warnings.
7. **Render visual fallback:** render every page at a controlled resolution or retain an equivalent faithful page representation. Register generated page images through E6 as derived assets linked to the source PDF and page index.
8. **Build import plan:** create a typed, reviewable package of page metadata, source/derived assets, generic elements, editable-text candidates, transforms, warnings and provenance.
9. **Validate:** Document Core validates page/element data, identity rules, schema compatibility, asset manifest integrity and all cross-reference invariants.
10. **Commit/publish:** commit document state and asset manifest according to Persist-Then-Publish and revision conflict rules; publish one committed snapshot only after durable success.
11. **Render:** E1 presents the committed page scene; E2 renders editable text; E6 resolves assets. PDF & Print remains a separate consumer of a committed snapshot.

## 6. Import fidelity modes — proposed

A single “import PDF” operation can have different user-visible fidelity goals. The architecture should not silently trade one for another.

| Mode | Purpose | Representation | Known trade-off |
|---|---|---|---|
| **Preserve visually** | Retain appearance reliably | Original PDF retained as source asset; each page represented by a rendered page asset/background | Not fully editable; image resolution and memory/file size matter |
| **Extract editable text** | Reconstruct supported text as product text elements | Text candidates mapped to E2 structures with bounds/font metadata | Reading order, glyph mapping, shaping and layout may differ from source |
| **Hybrid** | Preserve full visual appearance while exposing selected editable content | Visual page representation plus explicitly selected/reviewed text overlays | Duplicate text/overlap risk; masking source text is destructive if extraction is incomplete |

**Proposed default:** preserve the original source and a faithful visual representation first. Treat extracted text as optional candidate content, not as a reason to erase or mask the visual source automatically. If hybrid masking is later required, it must be an explicit mode with coverage/confidence checks and a recoverable unmodified source.

OCR is not implied by text extraction. A scanned page with no text layer requires a separate OCR capability, language/model research, offline/license/resource evaluation and user-review policy. Do not claim OCR support unless it is separately researched and accepted.

## 7. Geometry and coordinate contract — open decisions

The following items must be resolved jointly with Document Core and E1 before a production import contract can be frozen:

| Decision | Proposed direction | Status |
|---|---|---|
| Canonical page unit | Use one device-independent physical page unit; PDF point (1/72 inch) is a candidate, not yet approved | Open |
| Page origin / axis | Define one canonical origin and axis direction; PDF user space (typically bottom-left, Y-up) must be transformed explicitly if product space differs | Open |
| Source page bounds | Preserve MediaBox and effective CropBox; retain other boxes where needed for print fidelity | Proposed |
| Rotation | Preserve source rotation metadata and define whether canonical page dimensions are stored pre- or post-rotation | Open |
| UserUnit | Preserve/read effective UserUnit and apply it in conversion; do not assume every file uses the default | Proposed |
| Non-zero/negative box origins | Support valid source rectangles not starting at (0,0); normalize via a recorded affine transform, not by discarding offsets | Proposed |
| Per-page size | Support mixed page sizes and orientations, or explicitly reject/normalize with user-visible policy; never silently force A4 | Proposed |
| Precision | Use documented numeric precision/tolerance and stable round-trip invariants | Open |
| Transform provenance | Persist source geometry and transform metadata sufficient to explain the mapping | Proposed |

### 7.1 Required transform invariants

Before implementation approval, the coordinate design should require:
- source-to-canonical and canonical-to-source transforms to be mathematically defined and testable;
- round-trip point mapping within a declared tolerance;
- all four source page corners map to the expected canonical page bounds after crop/rotation;
- text bounds, rendered page pixels and page geometry use the same effective visible page rectangle;
- rotation cases 0/90/180/270, non-zero box origins, crop boxes, mixed page sizes and inherited page attributes are covered;
- no conversion depends on viewport zoom, device pixel ratio or screenshot dimensions.

## 8. Failure, security and lifecycle requirements

These are required research/contract topics, not claims of existing support.

- Malformed/truncated PDFs, invalid cross-reference data and unsupported filters must fail safely.
- Encrypted PDFs require an explicit password/unsupported-encryption outcome; do not silently import empty pages.
- File size, page count, image dimensions, decoded pixel budget, memory use and processing time need limits.
- Rendering one page must not require retaining all full-resolution page bitmaps in memory.
- Temporary files and staged assets need deterministic cleanup/recovery states.
- Original source bytes must remain available if extraction, OCR, or masking fails.
- Derived page images must be traceable to the source AssetId and page index.
- Cancellation, app close, process interruption, low storage and commit conflict must not publish a partial document or orphaned asset references.
- Parser/library security advisories, maintenance, license and transitive native dependencies must be reviewed before selection.
- Platform behavior must be recorded for the actual supported target; a cross-platform package may use different underlying PDF engines on Android, iOS, web and desktop.

## 9. Candidate technology assessment — preliminary only

| Candidate / layer | Documented role | Potential fit | Not yet established |
|---|---|---|---|
| `pdfx` | Cross-platform PDF rendering/viewing; renderer opens pages and renders images | Visual page preservation and preview adapter | Full metadata model, reliable extraction, consistent cross-platform coordinate behavior, security/performance under product corpus |
| `syncfusion_flutter_pdf` | PDF read/modify/write and text extraction with bounds/font/glyph details | Text extraction and PDF metadata/processing candidate | Exact geometry/rotation parity with renderer, licensing/commercial terms for intended distribution, Arabic extraction quality and device costs |
| `pdf` + `printing` | Existing project output stack | PDF creation and print path | Not an arbitrary PDF import/parser solution by itself; vector output quality remains a separate gate |
| PDFium | Mature native PDF processing/rendering architecture | Reference implementation / possible native integration candidate | Flutter binding maintenance, Android packaging, ABI/build size, license and security update burden |
| PDF.js | Layered parser/display/viewer architecture; worker-based parsing | Architectural reference and possible web backend only if web becomes a target | Not a direct Android-native Flutter choice; JS/WASM and offline packaging implications |

**Preliminary direction:** Do not select a package in this document. Evaluate a single primary PDF processor for page metadata, extraction and rendering where practical. If separate libraries remain necessary, define a strict adapter boundary and cross-library parity corpus so the same page cannot be interpreted with conflicting crop, rotation, scale or coordinate assumptions.

## 10. Responsibility matrix — proposed owner map

| Responsibility | Proposed owner | Collaborators / boundary |
|---|---|---|
| User selection and import progress UI | Editor UI/orchestration | No PDF parsing or persistence logic in widget |
| Source bytes, file validation handoff, stable asset registration | E6 | PDF Import requests registration; E6 owns lifecycle |
| PDF syntax parsing and page-tree interpretation | Shared PDF Import processor adapter | Not E1/E2/E6/Document Core |
| Page boxes, rotation, UserUnit and source page metadata | PDF Import adapter extracts; Document Core stores approved source metadata | E1 consumes canonical page geometry |
| Source-to-canonical coordinate mapping | Shared transform contract jointly governed by Document Core + E1; PDF adapter supplies source frame | Requires one canonical unit/origin/axis decision |
| Text extraction and raw bounds | PDF Import processor | E2 owns conversion to product text semantics |
| Arabic/Bidi shaping and editable text representation | E2 | Import candidates carry provenance; no false semantic reconstruction |
| Original page rendering / visual derivatives | PDF Import processor | E6 stores derivatives; E1 displays them |
| Asset IDs, manifest, backup/restore and reclamation | E6 under Document Core asset-manifest invariants | Import cannot retain raw paths as identity |
| Page/element identity, schema validation, mutation and commit | Document Core | Import supplies a staged plan; no direct SQLite write |
| Question/marks/numbering interpretation | E7 only when explicitly modeled | Generic PDF import does not infer these |
| PDF export/print layout and output generation | Shared PDF & Print | Consumes committed DocumentSnapshot; independent of viewport |
| UI selection, progress, error presentation and review | Editor UI | No ownership of parser or canonical model |

## 11. Proposed decision ledger — owner review required

No item below is approved merely by being recorded here.

| ID | Decision to make | Proposed position | Alternatives | Status |
|---|---|---|---|---|
| PDF-D01 | Is PDF Import a new engine? | No. Keep seven engines; define PDF Import as a shared ingestion subsystem/capability | Add an eighth engine; assign import wholly to PDF & Print | Proposed |
| PDF-D02 | Is import part of PDF & Print? | Separate import and output contracts under shared PDF infrastructure | One combined bidirectional PDF engine | Proposed |
| PDF-D03 | Who owns PDF parsing/extraction? | Dedicated PDF Import processor adapter | E1; E2; E6; editor screen | Proposed |
| PDF-D04 | Who owns original/derived bytes? | E6 stable asset registry and lifecycle | Import service owns filesystem paths | Proposed |
| PDF-D05 | Who owns canonical page geometry? | Document Core contract with E1 page-space implementation; PDF adapter converts source geometry | PDF subsystem chooses page model | Proposed |
| PDF-D06 | Who owns extracted editable text? | E2 owns product text semantics; import subsystem supplies candidates | Import directly creates generic text model | Proposed |
| PDF-D07 | What is default import fidelity? | Preserve source + faithful visual page first; text extraction is optional/candidate | Editable text first; hybrid masking by default | Proposed |
| PDF-D08 | Are source page sizes retained? | Yes, preserve mixed sizes/rotation/boxes; any normalization must be explicit | Force all pages to A4 | Proposed |
| PDF-D09 | What coordinate unit is canonical? | PDF point is a candidate; defer final choice to Document Core/E1 cross-contract | Logical pixels; millimetres; another physical unit | Open |
| PDF-D10 | Which library is selected? | None yet; complete version/license/platform/corpus review | pdfx; Syncfusion; PDFium binding; other processor | Open |
| PDF-D11 | Is OCR included? | No implicit OCR; treat as separate future capability | Include OCR in import baseline | Proposed |
| PDF-D12 | When is this research closed? | Only after evidence, cross-contract review and explicit owner approval | Close after document creation | Not approved |

## 12. Required research and evidence gates before decisions can be frozen

1. **Specification gate:** inspect relevant ISO 32000-2 clauses for page boundaries, coordinate systems, page rotation, UserUnit, text extraction, fonts and annotations; record any unsupported/ambiguous cases.
2. **Repository gate:** trace current and historical import/export/background paths across both repositories and relevant branches; separate production-main evidence from research-branch code.
3. **Library gate:** compare package APIs and source for page metadata, rotation, crop, text/glyph bounds, rendering, encryption, disposal, platform backend, offline behavior, license, native dependencies and maintenance.
4. **Geometry corpus gate:** author no tests yet. First define fixtures for A4/A3/Letter/custom/mixed pages, portrait/landscape, 0/90/180/270 rotation, non-zero MediaBox/CropBox, crop smaller than media, inherited attributes, UserUnit, text at corners, and rotated text.
5. **Text corpus gate:** Arabic-only, Latin-only, mixed bidi, diacritics, ligatures, embedded/subset fonts, positioned glyphs, multi-column layouts, tables, outlined text, duplicate/overlapping text, scanned image-only pages, and no-text pages.
6. **Fidelity gate:** compare source rendering against imported visual representation and final PDF/print; distinguish pixel comparison from semantic text correctness.
7. **Resource/security gate:** large files, high-resolution images, malformed/encrypted PDFs, cancellation, low-memory/low-storage and interrupted import.
8. **Document Core gate:** align staged import/commit with approved identity, snapshot, asset manifest, revision, compare-and-swap, Persist-Then-Publish and recovery rules.
9. **E1/E2/E6/PDF&Print gate:** review each boundary and resolve any overlapping ownership explicitly.
10. **Decision gate:** update the ledger with owner disposition, rationale, alternatives rejected, evidence links, migration impact and acceptance criteria. Only then prepare a closure proposal.

**Standing test rule:** Before creating or running any test, search every repository branch for existing tests, then inspect prior test sources and CI history. This document does not authorize test creation or execution.

## 13. Relationship to the Phase 2 roadmap and Document Core

This document is a focused research artifact under Phase 2. It does not replace or close:

- [PHASE-2_ROADMAP_PROGRESS_AUDIT.md](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/main/docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md), which remains the Phase 2 working roadmap and closure baseline;
- [PHASE-2_ENGINE_MAP_RESEARCH.md](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/phase-2-engine-map/docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md), which defines the seven engines and shared systems;
- [DOCUMENT_CORE_CONTRACT_ROADMAP.md](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/architecture/modular-editor-foundation/docs/architecture/DOCUMENT_CORE_CONTRACT_ROADMAP.md), which governs the ten-part Document Core contract.

The PDF import contract depends on Document Core and page-coordinate decisions. Do not freeze the PDF import API or implement it ahead of those dependencies. Part 1 closure does not close the entire Document Core contract or Phase 2.

## 14. Open questions for the next review

1. Should the import subsystem be named **PDF Import**, **PDF Ingestion**, or **PDF Processing — Import** to distinguish it clearly from PDF & Print?
2. Should the first supported import mode guarantee visual preservation only, with editable text extraction offered as a separate optional mode?
3. Must original PDF bytes remain attached to the document permanently, or can retention be a user-controlled policy after successful conversion?
4. Should mixed page sizes be fully supported in the first architecture baseline, or can the product define an explicit import-time normalization choice?
5. Which PDF processor candidate can satisfy Android/offline/security/license requirements with one coherent coordinate model?

## 15. Current disposition

**Draft created; investigation remains open.**

- No owner decision in Section 11 is approved yet.
- No PDF library is selected.
- No canonical page unit/origin/axis decision is made here.
- No engine count or Phase 2 roadmap scope is changed.
- No production files, schema, tests, workflows or application behavior are changed. No branch was created, deleted or renamed; the commit on the existing research branch adds this document only.
- Phase 2 and PDF & Print remain open.
- The document must not be marked closed or treated as the final Phase 2 basis until the owner reviews the evidence, resolves the decision ledger and explicitly authorizes closure.

---

## References

### Project sources
- [Older modular architecture — PDF Engine and Export/Print Engine](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/architecture/modular-editor-foundation/docs/architecture/MODULAR_EDITOR_ARCHITECTURE.md#L43-L55)
- [Phase 2 engine map — E1/E2/E6 and shared infrastructure](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/phase-2-engine-map/docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md#L20-L79)
- [Phase 2 roadmap — seven engines and PDF & Print as shared system](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/main/docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md#L15-L25)
- [Assets Engine audit](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/phase-2-engine-map/docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md#L644-L668)
- [PDF/Export audit](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/phase-2-engine-map/docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md#L822-L852)
- [Document Core ten-part roadmap](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/architecture/modular-editor-foundation/docs/architecture/DOCUMENT_CORE_CONTRACT_ROADMAP.md)

### External technical sources
- [ISO 32000-2:2020 — official current standard record](https://www.iso.org/standard/75839.html)
- [PDF Association — PDF 2.0 resources and errata](https://pdfa.org/resource/iso-32000-2)
- [Adobe PDF Reference — coordinate systems and page boundaries (legacy PDF 1.5 explanatory reference)](https://opensource.adobe.com/dc-acrobat-sdk-docs/pdfstandards/pdfreference1.5_v6.pdf)
- [PDF.js architecture and layered design](https://github.com/mozilla/pdf.js/blob/master/AGENTS.md#architecture)
- [PDF.js Page API — page view, userUnit, rotation and viewport transform](https://mozilla.github.io/pdf.js/api/draft/api.js.html)
- [PDFium architecture — parsing through rasterization](https://pdfium.googlesource.com/pdfium/+/refs/heads/main/core/README.md)
- [Apache PDFBox — text extraction order caveat](https://github.com/apache/pdfbox/blob/trunk/pdfbox/src/main/java/org/apache/pdfbox/text/PDFTextStripper.java)
- [pdfx package documentation](https://pub.dev/packages/pdfx)
- [Syncfusion Flutter PDF — text extraction API](https://help.syncfusion.com/document-processing/pdf/pdf-library/flutter/working-with-text-extraction)
- [Syncfusion Flutter PDF package documentation](https://pub.dev/packages/syncfusion_flutter_pdf)
