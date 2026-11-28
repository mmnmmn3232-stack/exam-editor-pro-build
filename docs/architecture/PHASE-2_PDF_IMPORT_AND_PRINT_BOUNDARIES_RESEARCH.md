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


---

## 16. Extended ISO 32000-2 investigation — source-backed findings

**Research status:** This section records specification-level findings and their architectural consequences. It does not approve the proposed product contract. ISO's official record confirms that ISO 32000-2:2020 was reviewed and confirmed in 2026 and remains current. The PDF Association provides the standard text at no charge together with the current errata collection; its errata pages are corrections to the standard, not a substitute for reading the complete normative clauses.

### 16.1 Document structure and page-tree traversal — Clause 7.7.3

The page collection is not safely modeled as a flat array of page dictionaries. A PDF document catalog points to a page-tree root; page-tree nodes contain child references and descendant counts; leaf page objects carry page content and page attributes. The page tree also supports inherited page attributes (Clause 7.7.3.4).

**Import consequence:** the processor must resolve each leaf page's *effective* attributes by walking the page tree and applying inheritance rules. A reader that inspects only direct keys on each leaf page can miss inherited Resources and page geometry attributes. The importer should retain both the effective value and provenance (direct page value versus inherited ancestor value) for attributes that affect geometry or interpretation. Page order comes from traversal of the tree, not object-number ordering.

The PDF 2.0 errata page for Clause 7 confirms the page-tree and page-object structure and specifically warns that resource inheritance exists, while advising writers not to use it because it complicates readers. That warning is a useful indication of real-world parser complexity, not permission for readers to ignore inheritance.

References:
- [PDF 2.0 Clause 7 errata — page tree, page objects and inheritance](https://pdf-issues.pdfa.org/32000-2-2020/clause07.html)
- [PDF 2.0 page-object table mined from the ISO specification (secondary index)](https://github.com/pdf-raku/PDF-ISO_32000_2-raku)

### 16.2 Page boxes and physical geometry — Clauses 7.7.3.3 and 14.11.2

The page object defines MediaBox, CropBox, BleedBox, TrimBox and ArtBox. MediaBox is required and inheritable; CropBox is optional, inheritable, and defaults to MediaBox. BleedBox defaults to CropBox; the other production boxes have their own defaulting and containment rules in the standard. These rectangles are expressed in default user-space units and may have non-zero origins; the importer must not assume a rectangle starts at (0,0).

The effective displayed/printed region is not necessarily the same as the physical medium. A page renderer commonly clips to the effective CropBox (and may intersect it with MediaBox). Print-production use may need BleedBox/TrimBox/ArtBox even when an editor's visual canvas only displays CropBox.

**Import consequence:** retain raw/effective box rectangles separately. Define an explicit display policy (normally effective CropBox clipped to MediaBox) and a separate print/prepress preservation policy. Do not collapse all boxes into one width/height pair. The canonical product page rectangle is a derived representation, not a replacement for source geometry.

### 16.3 Rotate, UserUnit and coordinate transforms

Page rotation is a page attribute and can be inherited; its effect is a clockwise display/print rotation in multiples of 90 degrees. UserUnit scales default user-space units and is distinct from a UI zoom or output raster scale. PDF default user space uses a bottom-left-oriented Cartesian convention (+X right, +Y up); display raster coordinates usually use a top-left origin. The current PDF.js Page API exposes page view, userUnit, rotation and a viewport transform, demonstrating that mature readers surface these as distinct pieces of page state.

**Import consequence:** the source frame must include box origin, unit scale, rotation and axis orientation. Build one affine transform from source user space to the selected product page frame, and use it for page corners, extracted text bounds, annotation rectangles and raster placement. Do not separately scale extracted text and rendered images using ad hoc width/height ratios. Whether the product stores pre-rotation or post-rotation canonical dimensions remains an open cross-contract decision with E1 and Document Core.

References:
- [PDF.js Page API — view, userUnit, rotation and viewport transforms](https://mozilla.github.io/pdf.js/api/draft/api.js.html)
- [PDFium page API — page bounding box, width/height in points and rotation](https://pub.dev/documentation/pdfium_flutter/latest/pdfium_flutter/PDFium-class.html)
- [PDF 2.0 Clause 7 errata](https://pdf-issues.pdfa.org/32000-2-2020/clause07.html)

### 16.4 Text operators, fonts and Unicode extraction — Clause 9

PDF text is expressed through text objects, text state, text-positioning and text-showing operators, font encodings/CMaps, glyph metrics and transformation state. A Unicode result is not guaranteed merely because a page visibly contains glyphs. The font's ToUnicode CMap is one important mapping mechanism; embedded/subset fonts and composite fonts introduce additional mapping and metric cases. PDF 2.0's Clause 9.10.3 errata clarifies ToUnicode CMap requirements and mapping details.

A parser's extracted string is therefore a reconstruction from PDF character codes and font mappings, not a guaranteed source paragraph or application-level text object. Glyph positions also depend on text matrices, character/word spacing, horizontal scaling, writing mode and the current transformation matrix.

**Import consequence:** the PDF Import layer should preserve extraction provenance and geometric evidence (glyph/word/line bounds where available), while E2 decides whether and how to construct editable product text. No extractor should be treated as proof of correct Arabic shaping, Unicode order, Bidi paragraph semantics, or original line/paragraph boundaries. Text extraction should be assessed separately for ToUnicode availability, glyph mapping failures, ligatures, vertical writing, rotated text and mixed-direction content.

References:
- [PDF 2.0 Clause 9 — text and ToUnicode errata](https://pdf-issues.pdfa.org/32000-2-2020/clause09.html)
- [Library of Congress — PDF/A-4 discussion of ToUnicode and glyph-level rendering fidelity](https://www.loc.gov/preservation/digital/formats/fdd/fdd000532.shtml)
- [Apache PDFBox — extraction order caveat](https://github.com/apache/pdfbox/blob/trunk/pdfbox/src/main/java/org/apache/pdfbox/text/PDFTextStripper.java)

### 16.5 Annotations, widgets and forms — Clause 12

Page annotations are not interchangeable with page content-stream graphics. They are referenced from the page's Annots collection and may have appearance streams, geometry rectangles, flags, actions or widget/form semantics. AcroForm fields can have values and widget appearances; flattening or ignoring them changes what a user sees or can interact with.

**Import consequence:** define an explicit annotation/form policy. At minimum the importer must report whether annotations and widget appearances are included in the visual derivative, and whether form values are preserved, flattened, omitted or unsupported. A raster-only visual derivative may preserve appearance but loses interactivity and semantic field data. Extracting annotation rectangles into editable product objects is a separate conversion contract and must not be assumed from ordinary text extraction. JavaScript actions and external actions must not be executed as part of import.

Reference: [PDF 2.0 Clause 12 — interactive features and errata](https://pdf-issues.pdfa.org/32000-2-2020/clause12.html).

### 16.6 Specification limits relevant to product architecture

ISO 32000-2 specifies the PDF file format and processor-facing behavior; it does not prescribe the application's UI, the product's editable document model, a specific rendering pipeline, or a lossless conversion from PDF to a word-processing model. This confirms that the product must define its own fidelity modes, unsupported-feature reporting, and conversion semantics above the standard.

---

## 17. Library comparison — actual documented APIs and implementation shape

This comparison is based on public package metadata and documented API surfaces available during this research. It is not a benchmark, compatibility certification, security audit, or package-selection decision.

### 17.1 pdfx — renderer/viewer, not a demonstrated extraction API

The project currently declares `pdfx: ^2.9.2`. The public API exposes `PdfDocument.openFile/openData/openAsset`, page count, page opening and `PdfPage.render(width, height, ...)`. The documented `PdfPage` exposes width and height as source dimensions in pixels. The package documentation does not present a text/glyph extraction API or a complete page-box inspection API comparable to a PDF parser.

The important implementation detail is platform divergence:
- Android: Android native PdfRenderer.
- iOS/macOS: Core Graphics CGPDFPage.
- Web: PDF.js.
- Windows: PDFium.

Therefore a single Dart API does not mean one PDF engine or identical interpretation across platforms. This is a material risk for exact crop, rotation, annotation appearance and pixel parity. It is a plausible rendering adapter, but it cannot be selected as the sole complete PDF Import processor based on its documented public API.

Current published package metadata has moved beyond the project's declared range (pub.dev currently lists 2.11.1); this does not establish the version actually resolved by this repository. The repository's `pubspec.lock` was not found on the inspected `main` ref, so the exact resolved dependency graph could not be verified from that ref.

References:
- [pdfx package API and platform backends](https://pub.dev/packages/pdfx)
- [pdfx PdfPage API](https://pub.dev/documentation/pdfx/latest/pdfx/PdfPage-class.html)
- [pdfx source pubspec](https://github.com/ScerIO/packages.flutter/blob/main/packages/pdfx/pubspec.yaml)
- [pdfx MIT license](https://pub.dev/packages/pdfx/license)

### 17.2 syncfusion_flutter_pdf — strongest documented all-in-one Dart candidate so far, subject to validation

The project currently declares `syncfusion_flutter_pdf: ^35.1.46`. Its documented API can load an existing document from bytes, inspect pages, modify/save it, access page size and rotation, handle annotations/forms, extract text lines, words and glyphs, and expose bounds, font name, font size and style. It also documents encryption/decryption and PDF 2.0-related support. This is a broader import-processing surface than pdfx.

The API evidence is concrete:
- `PdfDocument(inputBytes: ...)` opens existing bytes and must be disposed.
- `PdfTextExtractor(document).extractTextLines(...)` returns line-level records and bounds.
- `TextLine` exposes bounds, font name, font size, style, text and word collection.
- `TextWord` exposes bounds and glyph collection.
- `TextGlyph` exposes character text, bounds, font name, font size and style.
- `PdfPage` exposes size and rotation.
- The package supports loading/modifying existing PDFs and reading annotations/forms.

Limitations still requiring source-level proof and corpus testing:
- The public API pages inspected do not establish a complete raw/effective MediaBox/CropBox/BleedBox/TrimBox/ArtBox + inherited-attribute inspection contract.
- Documentation of RTL text generation is not proof of correct extraction of arbitrary Arabic source PDFs, Bidi ordering or ligature reconstruction.
- A `Rect` from the extractor must be mapped and validated against the same effective page frame used by the renderer; no parity guarantee is assumed.
- Published package license is Syncfusion Community or Commercial under Syncfusion terms; eligibility and obligations must be reviewed against the product's actual distribution/commercial model.
- The public metadata lists Android, iOS and web for the package; confirm current support and behavior for every actual target before adoption.

References:
- [Syncfusion Flutter PDF API overview](https://pub.dev/documentation/syncfusion_flutter_pdf/latest/)
- [Text, line, word and glyph extraction API](https://help.syncfusion.com/document-processing/pdf/pdf-library/flutter/working-with-text-extraction)
- [PdfPage API — size and rotation](https://pub.dev/documentation/syncfusion_flutter_pdf/latest/pdf/PdfPage-class.html)
- [Package license and eligibility](https://pub.dev/packages/syncfusion_flutter_pdf/license)

### 17.3 PDFium FFI bindings — broad low-level capability, higher integration ownership

The currently published `pdfium_flutter` package exposes low-level PDFium C API bindings. The documented API surface includes page count, page rotation, page bounding box, page dimensions in points, page boxes, text-page APIs and text rectangles. This gives access to a coherent underlying PDF engine for rendering and geometry/text inspection, and may reduce the cross-library coordinate mismatch risk.

However, this is a low-level FFI binding rather than a high-level Flutter import abstraction. The app would own resource handles, lifecycle/disposal, error mapping, memory safety, native packaging, supported ABI coverage, version pinning, security updates and conversion of C API structures into typed Dart models. The current package documentation also lists a newer Flutter/Dart toolchain requirement than the repository's declared Dart lower bound; compatibility must be verified before it can be considered.

The package is MIT-licensed according to pub.dev metadata, but its native PDFium binaries and distribution/build provenance must be reviewed independently. Web is not supported by this FFI package.

References:
- [pdfium_flutter package, platform matrix and native build model](https://pub.dev/packages/pdfium_flutter)
- [PDFium Dart binding API](https://pub.dev/documentation/pdfium_flutter/latest/pdfium_flutter/PDFium-class.html)
- [Page bounds, dimensions and rotation API examples](https://pub.dev/documentation/pdfium_flutter/latest/pdfium_flutter/PDFium-class.html)

### 17.4 Comparative summary

| Capability | pdfx | Syncfusion Flutter PDF | pdfium_flutter |
|---|---|---|---|
| Primary role | Rendering/viewer | Parse, read/edit, extract, generate | Low-level PDFium FFI |
| Page rendering | Yes | Package-level PDF processing; renderer behavior needs separate review | Available through native PDFium APIs |
| Text extraction | No documented extractor API in inspected public surface | Lines, words, glyphs and bounds documented | Low-level text APIs available |
| Page geometry | Width/height/render API; full page-box API not established | Page size/rotation documented; full raw/effective box access not established | Page bounding box, page dimensions, rotation and box APIs documented |
| Cross-platform engine | Different backend per platform | Dart implementation; mobile/web package support documented | PDFium on native platforms; no web |
| License | MIT | Syncfusion Community or Commercial terms | MIT package metadata; native binary provenance still reviewable |
| Integration burden | Moderate; platform-specific behavior to validate | Lower-level PDF logic already wrapped in Dart API; license gate material | Highest: FFI/native lifecycle and packaging ownership |
| Current project declared | `^2.9.2` | `^35.1.46` | Not declared |

**Preliminary technical conclusion (not a selection):** Syncfusion currently has the richest documented high-level Dart extraction API among the packages already declared by the project. pdfx has a clear role as a renderer/viewer but is not shown to be a complete import parser. PDFium FFI exposes promising low-level geometry/text primitives but would transfer substantial native integration and lifecycle responsibility to the application. None is proven to meet the full import contract until the same test corpus demonstrates page-box, rotation, UserUnit, annotation, rendering and text-bound parity.

---

## 18. Repository dependency baseline — verified on inspected ref

The inspected `main` `pubspec.yaml` declares:
- `pdf: ^3.11.3`
- `pdfx: ^2.9.2`
- `syncfusion_flutter_pdf: ^35.1.46`
- `printing: ^5.14.2`

The fetch of `pubspec.lock` from the inspected `main` ref returned 404. Therefore this review records declared version constraints only; it does not claim the exact resolved package versions, transitive native versions, or current build graph. No dependency was added, upgraded or resolved during this research.

Relevant source: [project pubspec.yaml on main](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/main/pubspec.yaml).

---

## 19. Evidence-driven decision-ledger update — still not approved

The following updates clarify the strength of evidence and narrow the open questions. They do not change any decision status to Approved.

| ID | Evidence update | Current status |
|---|---|---|
| PDF-D01 / D02 | Seven-engine roadmap explicitly classifies PDF & Print as shared system; PDF Import and output are technically distinct workflows. No new engine is required to express a separate ingestion boundary. | Proposed — owner decision pending |
| PDF-D03 | Clause 7 page-tree parsing, Clause 9 text interpretation and renderer-specific processing are distinct technical concerns. Public APIs show no reason to assign parsing to E1, E2 or E6; the editor widget is not a suitable parser owner. | Proposed — owner decision pending |
| PDF-D04 | E6 owns durable AssetId/manifest/storage lifecycle per project map; source PDF and derived page images are distinct byte assets with provenance. | Proposed — owner decision pending |
| PDF-D05 / D08 / D09 | ISO page geometry includes inherited page attributes, multiple page boxes, rotation and UserUnit. The existing cross-engine coordinate review leaves P1/P2 open and records legacy 595×842 values. PDF source metadata must be preserved independently of canonical product geometry. Canonical unit/origin/rotation storage remains open. | Proposed / Open |
| PDF-D06 | Clause 9 ToUnicode/font mapping and extractor APIs show extraction is a candidate-generation step, not a product text model. E2 remains owner of editable text semantics. | Proposed — owner decision pending |
| PDF-D07 | Annotation appearances, form widgets and text extraction are distinct; visual preservation and editable reconstruction can diverge. The default mode requires explicit owner choice. | Proposed — owner decision pending |
| PDF-D10 | API comparison narrows candidates: Syncfusion for high-level text/glyph extraction; pdfx for rendering only; PDFium FFI for low-level unified native processing. License/platform/version evidence is incomplete; no package selected. | Open |
| PDF-D11 | OCR is not implied by PDF text operators or text extraction APIs; scanned/image-only pages require a separate OCR capability. | Proposed — owner decision pending |
| PDF-D12 | The research has expanded but key parity, license, runtime and cross-contract evidence remains open. | Not approved / document remains open |

### 19.1 New evidence gaps before presenting final architecture choices

1. Obtain and inspect the full freely available ISO 32000-2 text and current errata collection, especially complete normative text for page attribute inheritance, page boundaries, UserUnit, graphics coordinate transforms, annotations and AcroForms. The errata pages alone do not reproduce every normative requirement.
2. Inspect the exact current source code for the pinned/resolved versions of pdfx and Syncfusion, not just latest package docs; identify exact handling of inherited boxes, CropBox clipping, rotation, UserUnit, text order and disposal.
3. Establish whether Syncfusion exposes enough raw page dictionary/box metadata. If not, compare a PDFium adapter for geometry inspection against Syncfusion extraction and quantify the cross-engine transform risk.
4. Inspect project `pubspec.lock` availability in the actual authoritative branch/build workflow and record exact resolved versions before any package decision.
5. Confirm the app's actual target platforms, Flutter/Dart SDK, offline requirements, release-size constraints and license eligibility before scoring package choices.
6. Specify annotation/widget/form appearance behavior and whether imported form values need to remain editable or may be flattened.
7. Keep the corpus unexecuted until the repository-wide branch/test/CI inventory rule is satisfied. No test has been created or run as part of this update.

**Current disposition remains unchanged:** this document is an open research draft. No architecture decision is approved, no package is selected, the older roadmap and other existing documents are untouched, and no implementation, schema or test work is authorized by this update.


---

## 20. Source-code spot inspection — implementation evidence beyond package summaries

This section inspects actual public source files, but it is deliberately version-qualified. The pdfx source is pinned to the repository commit shown below. The Syncfusion source snapshot inspected reports package version 35.1.37, whereas this project declares the constraint `^35.1.46`; therefore its internal algorithm is evidence of implementation shape, not proof of the exact resolved 35.1.46 implementation. Exact pinned-source parity remains an open gate.

### 20.1 pdfx public renderer contract

In pdfx's `renderer/interfaces/page.dart`, the abstract `PdfPage` exposes:
- `pageNumber`, `width`, `height`, `isClosed`;
- `render(width, height, format, backgroundColor, cropRect, quality, forPrint)`;
- `createTexture()` and `close()`.

The same source explicitly describes width and height as page source dimensions in pixels. It does not expose MediaBox, CropBox, Rotate, UserUnit, text objects, glyphs, or extraction bounds in this renderer interface.

In `renderer/interfaces/document.dart`, `PdfDocument` exposes open-from-file/data/asset, page count, getPage and close. Its API comment states that the password parameter is supported only for web. The Android-specific page lifecycle note says another page must be closed before opening another because Android does not allow parallel rendering.

**Source-backed conclusion:** pdfx's exposed renderer abstraction is intentionally narrow. It is suitable as a page rasterization component, but the inspected public interface is insufficient to serve as the only source of page-tree metadata and editable-text extraction. The page lifecycle and platform-specific password behavior also need to be represented in any adapter contract.

Source files (commit `4ae71bf3edb13e376228d91a0a7c2d9598fd05d6`):
- [pdfx page renderer interface](https://github.com/ScerIO/packages.flutter/blob/4ae71bf3edb13e376228d91a0a7c2d9598fd05d6/packages/pdfx/lib/src/renderer/interfaces/page.dart)
- [pdfx document interface](https://github.com/ScerIO/packages.flutter/blob/4ae71bf3edb13e376228d91a0a7c2d9598fd05d6/packages/pdfx/lib/src/renderer/interfaces/document.dart)

### 20.2 Syncfusion text-extractor implementation shape

The inspected Syncfusion `pdf_text_extractor.dart` source confirms that extraction is not simply a direct read of a pre-existing paragraph tree:
- `PdfTextExtractor` initializes page resources and maintains text matrices, the current transformation matrix, font state, character/word spacing, and Bidi-related state.
- `extractTextLines()` calls an internal line-extraction path.
- The line-extraction path constructs an `ImageRenderer`, requests its glyph list, reads each glyph's Unicode and bounding rectangle, and groups text into lines using positional changes (including an integer Y-position comparison in the inspected implementation).
- It builds `TextGlyph` objects from per-glyph Unicode, font metadata and calculated bounds.
- The implementation imports Bidi and Arabic-shaping helpers and has RTL-aware search handling.

This is meaningful positive evidence: Syncfusion does work with glyph-level geometry and has explicit RTL-related logic. It is not proof of lossless Arabic reconstruction. In particular, the inspected line grouping is a reconstruction heuristic based on rendered glyph positions; it must be evaluated on the project's mixed Arabic/Latin, diacritics, ligatures, rotated text, multi-column and table corpus. The exact algorithm and coordinate transform must be checked against the exact dependency version resolved by the app before package selection.

Source (repository snapshot commit `9be0f4d23da5fc4bd5413b8babd9bc29cffe90af`; package pubspec at that commit says 35.1.37):
- [Syncfusion PDF text extractor source](https://github.com/syncfusion/flutter-widgets/blob/9be0f4d23da5fc4bd5413b8babd9bc29cffe90af/packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/exporting/pdf_text_extractor/pdf_text_extractor.dart)
- [Syncfusion package pubspec at inspected commit](https://github.com/syncfusion/flutter-widgets/blob/9be0f4d23da5fc4bd5413b8babd9bc29cffe90af/packages/syncfusion_flutter_pdf/pubspec.yaml)

### 20.3 PDFium API shape

The published PDFium FFI binding exposes functions for page count, page rotation, page dimensions, page bounding boxes and text-page rectangles. The API documentation describes page bounding box as the intersection of MediaBox and CropBox, and the width/height APIs return points with rotation affecting the reported dimensions. Text APIs expose character/text-page operations and rectangle extraction.

This is promising for a single-engine geometry/render/text adapter, but the current evidence is an API surface, not a completed Dart integration. A direct implementation would need to normalize PDFium's page and text coordinate conventions, handle every native handle's lifetime, manage password/error states, and decide how PDFium is distributed and updated. The package's current published toolchain requirements must be compared with the project's actual Flutter/Dart SDK before it can be shortlisted.

References:
- [pdfium_flutter package](https://pub.dev/packages/pdfium_flutter)
- [PDFium FFI API — page and text functions](https://pub.dev/documentation/pdfium_flutter/latest/pdfium_flutter/PDFium-class.html)

### 20.4 Source-review status correction

The source inspection supports the following narrower conclusions:
- pdfx is a renderer abstraction with deliberately limited page metadata and no extraction API in its public page/document interfaces.
- Syncfusion is the strongest currently inspected high-level extraction candidate, but line formation and Arabic handling require empirical verification; source-version mismatch prevents treating the inspected internals as the project's exact resolved binary.
- PDFium has broad low-level API coverage but requires substantially more integration engineering.

No candidate has passed the page-box/rotation/UserUnit, extraction, visual parity, platform, resource, license or security gates. The library decision remains **Open**.


---

## 21. ISO 32000-2, current errata, and processor geometry parity — 2026-11-28

This is a targeted review of the relevant normative clauses in the full ISO 32000-2:2020 text and the PDF Association's current errata index. It is not a claim that every clause of the 986-page standard has undergone a complete conformance audit. No package or architecture decision is approved by this update.

### 21.1 Normative findings

**Page tree and inheritance — Clause 7.7.3.** Page objects are leaves of a page tree. Only attributes explicitly marked inheritable in the page-object table may be inherited; inheritance must not be assumed for every page key. Resources, MediaBox, CropBox and Rotate are marked inheritable. A processor that reads only the leaf page dictionary can therefore miss effective page properties.

**Page boundaries — Table 31 and Clause 14.11.2.**
- MediaBox is required and describes the physical medium.
- CropBox defines the visible region and defaults to MediaBox.
- BleedBox, TrimBox and ArtBox have separate production meanings and default to CropBox.
- These rectangles are not interchangeable; preserving only width and height loses their origins and their differing roles.

**Rotation.** Rotate is inheritable, clockwise, and must be a multiple of 90 degrees; default is zero. It affects display/print orientation and the mapping of page user space. It must participate in text and page-coordinate transforms, not be treated as a cosmetic viewer flag.

**UserUnit.** UserUnit is a positive page-dictionary number defining the physical size of default user-space units in multiples of 1/72 inch. Default is 1.0. The supported range is implementation-dependent, so import needs an explicit support limit and an unsupported/limited outcome for out-of-range values.

**Coordinate systems — Clause 8.3.** PDF user space is device-independent, X increases rightward and Y upward, and CropBox defines the visible region. Text space, glyph space, image space, form space and device space are distinct. Their mapping is a composition of matrices, and matrix multiplication order matters. A width/height ratio alone cannot encode crop-origin translation, rotation, UserUnit, text matrices, glyph transforms and viewport conversion.

References:
- [ISO 32000-2:2020 — official edition and status](https://www.iso.org/standard/75839.html)
- [Full ISO 32000-2 text consulted](https://previewnorm.com/iso/ISO%2032000-2-2020%20PDF.pdf)
- [PDF Association current PDF 2.0 errata index](https://pdf-issues.pdfa.org/32000-2-2020/)
- [Errata Clause 7 — Syntax](https://pdf-issues.pdfa.org/32000-2-2020/clause07.html)
- [Errata Clause 8 — Graphics](https://pdf-issues.pdfa.org/32000-2-2020/clause08.html)
- [Errata Clause 9 — Text](https://pdf-issues.pdfa.org/32000-2-2020/clause09.html)
- [Errata Clause 12 — Interactive features](https://pdf-issues.pdfa.org/32000-2-2020/clause12.html)
- [Errata Clause 14 — Document interchange](https://pdf-issues.pdfa.org/32000-2-2020/clause14.html)

### 21.2 Errata findings relevant to import

The current errata pages list approved corrections across syntax, graphics, text, rendering, interactive features and document interchange.

- Clause 7 corrections include page-object and file-structure topics. The inspected correction text did not surface a replacement for the MediaBox, CropBox, Rotate or UserUnit definitions relied on above.
- Clause 8 corrections affect graphics state, operators, images, colour and Form XObjects. Visual fidelity therefore depends on more than page dimensions and text geometry.
- Clause 9 corrections clarify text state/rendering matrices and ToUnicode CMap rules. ToUnicode is an optional character-code-to-Unicode mapping; its presence does not guarantee recovery of original paragraph structure or reading order.
- Clause 12 corrections clarify annotation appearance requirements, including widget annotations. Annotation/form appearance is part of visual parity, while preserving editable form semantics is a separate requirement.
- Clause 14 was checked for CropBox and UserUnit references; neither term was surfaced in that errata page. This is a bounded search result, not proof that all page-boundary edge cases have been ruled out.

The PDF Association errata index is a moving resource. Future reviews must record the collection version/date used, rather than cite an unpinned current page as though it were immutable.

### 21.3 Declared dependency constraints versus exact resolved versions

The project main pubspec declares:
- pdfx: ^2.9.2
- syncfusion_flutter_pdf: ^35.1.46
- pdf: ^3.11.3
- printing: ^5.14.2

A repository-wide sweep of all 44 branches on 2026-11-28 found no pubspec.lock in any branch, including main, phase-2-engine-map, architecture/modular-editor-foundation and the dependency-resolution/diagnostic branches. Thus no branch contains a checked-in exact resolved dependency graph.

The caret constraints permit later compatible versions within the same major version. On the date of this review, pub.dev lists pdfx 2.11.1 and syncfusion_flutter_pdf 35.2.13. A fresh dependency resolution could select those newer compatible releases, subject to the SDK constraints and solver; this does not prove what any earlier CI run or APK actually used.

Version-qualified source facts:
- pdfx 2.9.2 is verified from its package pubspec at source commit 4ae71bf3edb13e376228d91a0a7c2d9598fd05d6.
- Syncfusion 35.1.46 is listed by pub.dev as published 2026-11-11 with no changelog entry describing code changes. The inspected public GitHub source snapshot declares 35.1.37, not 35.1.46. It is evidence of implementation shape only, not exact source proof for 35.1.46.
- Syncfusion 35.2.12 later advertises complex-script text-rendering support; 35.2.13 includes a form-field save fix. Those notes do not establish changes to extraction geometry.

**Disposition:** exact resolved versions remain unverified. Do not claim that the repository actually used pdfx 2.9.2 or Syncfusion 35.1.46 in a given build without immutable package-resolution evidence. Do not treat latest GitHub master as the source for a previously resolved package.

References:
- [Project pubspec.yaml](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/main/pubspec.yaml)
- [pdfx 2.9.2 package pubspec at verified commit](https://github.com/ScerIO/packages.flutter/blob/4ae71bf3edb13e376228d91a0a7c2d9598fd05d6/packages/pdfx/pubspec.yaml)
- [pdfx 2.9.2 versions](https://pub.dev/packages/pdfx/versions)
- [Syncfusion package versions](https://pub.dev/packages/syncfusion_flutter_pdf/versions)
- [Syncfusion changelog](https://pub.dev/packages/syncfusion_flutter_pdf/changelog)
- [Inspected Syncfusion source pubspec — version 35.1.37](https://github.com/syncfusion/flutter-widgets/blob/master/packages/syncfusion_flutter_pdf/pubspec.yaml)

### 21.4 Actual source-level geometry findings

**pdfx 2.9.2 — verified source commit 4ae71bf3edb13e376228d91a0a7c2d9598fd05d6.**

The public PdfPage interface exposes page number, width and height, render dimensions, optional cropRect, format, quality and forPrint. Width and height are documented as source dimensions in pixels. PdfDocument exposes open-from-file/data/asset, page count, getPage and close. The interfaces do not expose raw page boxes, effective inherited attributes, Rotate, UserUnit, text matrices or text extraction/glyph bounds. The cropRect is a renderer image crop, not a typed PDF CropBox. Android page lifecycle also requires serial page handling/closing in this plugin implementation.

**Consequence:** pdfx can be a raster-rendering adapter, but its public API does not provide the page metadata contract needed to explain or preserve the exact source rectangle being rendered. A separate parser/metadata adapter is required if it is used.

Sources:
- [pdfx 2.9.2 page interface](https://github.com/ScerIO/packages.flutter/blob/4ae71bf3edb13e376228d91a0a7c2d9598fd05d6/packages/pdfx/lib/src/renderer/interfaces/page.dart)
- [pdfx 2.9.2 document interface](https://github.com/ScerIO/packages.flutter/blob/4ae71bf3edb13e376228d91a0a7c2d9598fd05d6/packages/pdfx/lib/src/renderer/interfaces/document.dart)

**Syncfusion source snapshot — version 35.1.37, not 35.1.46.**

The inspected PdfPage.size implementation for loaded pages resolves MediaBox and CropBox through the page dictionary with parent lookup; it uses CropBox extents when present and otherwise MediaBox extents. It returns the rectangle's width and height differences. No UserUnit multiplier is visible in this getter. A separate rotation getter obtains the page rotation.

The inspected text extractor:
- builds glyph geometry using text matrices and a current transformation matrix;
- groups glyphs into lines using positional comparisons;
- has separate handling for some 90/270-degree rotated glyphs;
- adjusts bounds for a non-default CropBox by subtracting its left coordinate and adding its top coordinate;
- has a fallback offset adjustment for non-zero MediaBox origins;
- exposes line, word and glyph bounds after these calculations.

This is concrete source evidence, but it does not establish correctness or defect. The exact 35.1.46 archive/source remains unverified. The apparent lack of UserUnit multiplication in PdfPage.size may be handled elsewhere in parser/rendering internals. Likewise, the crop-origin adjustment must be compared against the same page's rendered pixel frame before concluding it is correct.

Sources:
- [Syncfusion PdfPage implementation](https://github.com/syncfusion/flutter-widgets/blob/master/packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/pages/pdf_page.dart)
- [Syncfusion text extractor implementation](https://github.com/syncfusion/flutter-widgets/blob/master/packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/exporting/pdf_text_extractor/pdf_text_extractor.dart)
- [Syncfusion TextGlyph API](https://pub.dev/documentation/syncfusion_flutter_pdf/latest/pdf/TextGlyph-class.html)
- [Syncfusion extraction guide](https://help.syncfusion.com/document-processing/pdf/pdf-library/flutter/working-with-text-extraction)

### 21.5 Renderer/parser/text coordinate parity matrix

| Processor | Publicly visible geometry | Text geometry | Unresolved parity risk |
|---|---|---|---|
| pdfx 2.9.2 | Pixel width/height and render crop rectangle | No public text extraction | Cannot independently report source page boxes or transform provenance |
| Syncfusion inspected source 35.1.37 | Page size, parent-resolved CropBox/MediaBox, rotation | Line/word/glyph bounds with internal matrix/crop/rotation logic | Exact 35.1.46 source, UserUnit scaling and alignment with renderer |
| PDFium C API | Bounding box is MediaBox ∩ CropBox; dimensions in points and affected by rotation | Character boxes and text matrices in PDF user space | Bounding box is not all raw boxes; explicit source-to-canonical transform and native lifecycle still required |

The key finding is that renderer page size, raw MediaBox/CropBox, and text glyph bounds may describe different coordinate frames. Numerically equal widths/heights do not prove shared origin, crop, rotation, unit or axis direction.

PDFium documents FPDF_GetPageBoundingBox as the intersection of MediaBox and CropBox. Its width/height APIs return points and are affected by rotation. Its text character boxes are expressed in PDF user space. These primitives are useful but do not remove the need to preserve raw page boxes and compose a documented transform.

References:
- [PDFium page geometry APIs](https://pdfium.googlesource.com/pdfium/+/refs/heads/main/public/fpdfview.h)
- [PDFium text character bounds and matrix APIs](https://pdfium.googlesource.com/pdfium/+/refs/heads/main/public/fpdf_text.h)
- [ISO coordinate transforms, page boxes and UserUnit](https://previewnorm.com/iso/ISO%2032000-2-2020%20PDF.pdf)

### 21.6 Evidence-driven decision ledger update — no approvals

| Decision IDs | New evidence | Status |
|---|---|---|
| PDF-D03 | pdfx does not expose page-tree metadata or text extraction in its public renderer interface; Syncfusion has richer extraction APIs but exact version parity is incomplete; PDFium exposes lower-level primitives. A dedicated parser boundary remains technically justified as a proposal. | Proposed — owner decision pending |
| PDF-D05 / D08 | Effective page attributes, visible crop and rotation must be resolved; raw source boxes must remain distinct from canonical display bounds. | Proposed / Open |
| PDF-D06 | Syncfusion builds glyph records and line groups heuristically; ToUnicode is optional. Editable text remains an E2 candidate, not guaranteed reconstruction. | Proposed — owner decision pending |
| PDF-D07 | Annotation appearance dictionaries, including widgets, affect visual fidelity. Flattened appearance and interactive form semantics are distinct outcomes. | Proposed — owner decision pending |
| PDF-D09 | UserUnit affects physical scale; canonical unit and transform cannot be frozen before E1/Document Core reconciliation. | Open |
| PDF-D10 | Exact package resolution and exact Syncfusion 35.1.46 source are not established. No package selection is justified. | Open |
| PDF-D12 | Further evidence has been added, but parity, exact versions and corpus gates remain open. | Not approved / document open |

### 21.7 Remaining research gates

1. Existing CI logs have now been inspected. They confirm dependency resolution succeeded, but do not expose the selected versions of pdfx or Syncfusion. No lockfile or package-resolution artifact was recovered; this gate remains open.
2. Obtain the exact Syncfusion 35.1.46 archive/source and compare it with 35.1.37, especially PdfPage.size, inherited boxes, UserUnit, rotation, text matrices, CropBox offset and line/glyph bounds. The published version/changelog is verified, but its exact source archive is not.
3. **Completed at source-review level:** inspect pdfx 2.9.2 Android native implementation. Findings are recorded in Section 23. This does not establish Android framework renderer parity across OS versions or resolve raw page-box metadata.
4. Inspect the exact PDFium binding and native binary provenance/version, not only the upstream C header.
5. Define the deterministic synthetic geometry corpus, but do not create or execute tests until the all-branches test/CI inventory rule is satisfied and the owner authorizes it.
6. Keep the decision ledger unapproved until renderer/parser/text parity is demonstrated and Document Core/E1/E2/E6 contracts are reconciled.

**Disposition:** the research document remains OPEN. No package is selected; no architecture item is approved; no canonical page unit or transform contract is frozen; the original Phase 2 roadmap remains untouched; no production code, schema, tests, CI workflow, dependency file or lockfile was modified.

---

## 22. Existing CI dependency-resolution evidence — 2026-11-28

This section records inspection of existing CI only. No workflow was rerun, no dependency resolution was started manually, and no lockfile was generated.

### 22.1 Existing successful run inspected

Run:
- Repository: `mmnmmn3232-stack/exam-editor-pro-build`
- Run ID: `46128767598`
- Branch: `main`
- Commit: `b0cc0ca8`
- Created: 2026-11-28 09:04 UTC
- Workflow: `.github/workflows/flutter-ci.yml`
- Job: `verify`, job ID `140929124201`
- Result: successful; dependency resolution, analysis, tests and APK build all completed successfully.

The job log establishes:
- Flutter stable resolved to Flutter **3.50.1** on the GitHub runner.
- The workflow executed `flutter pub get`, and the log reported `Got dependencies!`.
- The visible package-resolution summary listed 14 packages with newer versions incompatible with the current constraints. It did **not** print the selected versions for `pdfx` or `syncfusion_flutter_pdf`.
- The workflow did not run `flutter pub deps`, did not print a complete resolved package graph, and did not upload `pubspec.lock`, `.dart_tool/package_config.json`, or a dependency report.
- The run's artifact listing was empty when inspected. A separate read-only sweep of all 44 repository branches also found no pubspec.lock anywhere in the repository.

The workflow's Flutter/pub cache restore is not immutable dependency-resolution evidence. The cache key shown in the log identifies the Flutter toolchain and cache path; it does not provide a checked-in, run-specific lockfile or a package-version manifest. A successful `pub get` proves that dependency solving completed, not which exact versions were selected for the two PDF packages.

### 22.2 CI result for the version-resolution gate

| Evidence item | Result |
|---|---|
| Flutter SDK used by inspected successful run | Verified: 3.50.1 stable |
| `flutter pub get` completed | Verified |
| Exact selected `pdfx` version | Not exposed by log |
| Exact selected `syncfusion_flutter_pdf` version | Not exposed by log |
| Complete resolved dependency graph | Not retained in the inspected run |
| Lockfile or package-config artifact | Not present in repository refs previously checked; not uploaded by this run |
| Immutable evidence sufficient to attribute package versions to this build | **Not recovered** |

**Conclusion:** the prior CI record closes the question of whether dependency resolution succeeded, but it does not close the exact-version provenance gap. The project must not describe the inspected APK/build as using pdfx 2.9.2 or Syncfusion 35.1.46 solely because those are the declared lower bounds in `pubspec.yaml`.

### 22.3 Branch-specific APK artifact workflow discrepancy

A separate operational discrepancy was found while validating the CI evidence:

- The `main` workflow file now contains an explicit comment that APK artifact upload is intentionally disabled, and it has no `actions/upload-artifact` step.
- The `phase-2-engine-map` workflow file still contains both `Build APK` and an active `Upload APK` step using `actions/upload-artifact@v4`.
- Run `46133117428`, created from commit `1d2e99b4` on `phase-2-engine-map`, was still in progress at inspection. Its `Build APK` step was in progress and `Upload APK` was pending. The artifact list was empty at that observation time.

This is a branch-level CI configuration mismatch, not a PDF architecture decision. No workflow was edited in this research update. The in-progress run must not be assumed safe from artifact upload merely because `main` has the upload step disabled. If the run remains active, it can reach the upload step. The research branch workflow needs to be reconciled with the already-established no-APK-upload rule, without triggering new tests unless separately authorized.

References:
- [Inspected successful main CI run](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46128767598)
- [Main workflow — APK upload disabled](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/main/.github/workflows/flutter-ci.yml)
- [Research-branch workflow — upload step still present](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/phase-2-engine-map/.github/workflows/flutter-ci.yml)
- [In-progress research-branch CI run](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46133117428)

---

## 23. pdfx 2.9.2 Android native renderer inspection — 2026-11-28

This inspection uses the exact pdfx package source commit previously verified for version 2.9.2: `4ae71bf3edb13e376228d91a0a7c2d9598fd05d6`. It examines the Android plugin implementation, not merely the Dart public interface.

### 23.1 Native backend identity

On Android, pdfx 2.9.2 wraps the platform class `android.graphics.pdf.PdfRenderer`:
- `Document.kt` stores a `PdfRenderer` and its `ParcelFileDescriptor`, exposes page count, opens pages by one-based page number, and closes the renderer and descriptor.
- `Page.kt` wraps `PdfRenderer.Page`.
- `Messages.kt` creates the platform `PdfRenderer` for file/data/asset inputs, obtains page dimensions from the native page object, and invokes its render method.
- The inspected Android plugin code does not bundle or directly invoke a PDFium library. Rendering is delegated to the Android framework implementation available on the device.

This means the Android rendering backend is the Android platform `PdfRenderer`, not a single pdfx-owned native renderer binary whose version is pinned by the Dart package. Behavior can therefore depend on the Android framework/API implementation on the device.

Sources:
- [pdfx 2.9.2 Android Document.kt](https://github.com/ScerIO/packages.flutter/blob/4ae71bf3edb13e376228d91a0a7c2d9598fd05d6/packages/pdfx/android/src/main/kotlin/io/scer/pdfx/document/Document.kt)
- [pdfx 2.9.2 Android Page.kt](https://github.com/ScerIO/packages.flutter/blob/4ae71bf3edb13e376228d91a0a7c2d9598fd05d6/packages/pdfx/android/src/main/kotlin/io/scer/pdfx/document/Page.kt)
- [pdfx 2.9.2 Android Messages.kt](https://github.com/ScerIO/packages.flutter/blob/4ae71bf3edb13e376228d91a0a7c2d9598fd05d6/packages/pdfx/android/src/main/kotlin/io/scer/pdfx/Messages.kt)

### 23.2 Confirmed dimension-unit mismatch in the public contract

The Dart `PdfPage` interface documents `width` and `height` as source dimensions in **pixels**.

However, the Android plugin forwards `PdfRenderer.Page.width` and `PdfRenderer.Page.height` directly to Dart. The official Android API reference specifies that these native getters return dimensions in **points (1/72 inch)**.

Therefore, for the inspected Android backend, the public Dart comments and the native API unit do not agree. The Android implementation returns point-valued dimensions through fields documented as pixels. This is a confirmed source/API contract inconsistency; it is not evidence by itself that the current editor misplaces content, because the consuming code may apply additional scaling.

This finding requires platform-specific unit verification before treating pdfx `width`/`height` as canonical pixel geometry. Do not use those values as a universal cross-platform coordinate contract without an explicit conversion and platform parity check.

Sources:
- [pdfx 2.9.2 Dart PdfPage interface](https://github.com/ScerIO/packages.flutter/blob/4ae71bf3edb13e376228d91a0a7c2d9598fd05d6/packages/pdfx/lib/src/renderer/interfaces/page.dart)
- [Android PdfRenderer.Page.getWidth/getHeight API contract](https://developer.android.com/reference/android/graphics/pdf/PdfRenderer.Page)

### 23.3 Render and crop semantics

The inspected Android `Page.render` implementation:
1. Allocates an ARGB_8888 bitmap using the requested output width and height.
2. Calls `pageRenderer.render(bitmap, null, null, mode)`, with no explicit transform matrix or source clip.
3. If the Dart caller supplied a crop rectangle, crops the already-rendered bitmap using `Bitmap.createBitmap`.
4. Writes the resulting bitmap to a temporary image file.

The Android framework API documents that, with no explicit transform, rendering fits the whole page to the destination bitmap. The plugin's `cropRect` is consequently implemented as a post-render bitmap crop in this Android path. It is not an exposed or preserved PDF `CropBox`, and it does not provide the raw source CropBox coordinates or source-to-canonical transform.

The inspected code does not retrieve or expose MediaBox, CropBox, BleedBox, TrimBox, ArtBox, Rotate or UserUnit. It therefore cannot, by itself, satisfy the proposed PDF import metadata/provenance contract.

Sources:
- [pdfx Android Page.render implementation](https://github.com/ScerIO/packages.flutter/blob/4ae71bf3edb13e376228d91a0a7c2d9598fd05d6/packages/pdfx/android/src/main/kotlin/io/scer/pdfx/document/Page.kt)
- [Android PdfRenderer.Page.render API contract](https://developer.android.com/reference/android/graphics/pdf/PdfRenderer.Page)

### 23.4 Lifecycle and serialization

The Android implementation stores open pages in a page repository and closes each native page through `PdfRenderer.Page.close()`. The Dart method-channel implementation wraps page/document operations in a synchronization lock. This aligns with the Android `PdfRenderer` contract that pages are rendered one at a time and that an opened page must be closed before another page is opened.

This supports the earlier lifecycle warning: the importer must own explicit page/document cleanup and serialize Android page operations. It does not establish the complete resource behavior of every other platform backend.

References:
- [pdfx Android PageRepository](https://github.com/ScerIO/packages.flutter/blob/4ae71bf3edb13e376228d91a0a7c2d9598fd05d6/packages/pdfx/android/src/main/kotlin/io/scer/pdfx/resources/PageRepository.kt)
- [pdfx method-channel serialization and page close](https://github.com/ScerIO/packages.flutter/blob/4ae71bf3edb13e376228d91a0a7c2d9598fd05d6/packages/pdfx/lib/src/renderer/io/platform_method_channel.dart)
- [Android PdfRenderer page lifecycle documentation](https://developer.android.com/reference/android/graphics/pdf/PdfRenderer)

### 23.5 Architectural consequences

The Android source inspection strengthens the following conclusions:
- pdfx 2.9.2 can be considered an Android raster-rendering adapter, not a source-page metadata parser.
- The Android backend's dimension values are points despite the Dart interface comments describing pixels. This platform-level unit mismatch must be resolved or isolated by an adapter.
- The Android crop rectangle is an output-bitmap crop, not preservation of the PDF CropBox.
- pdfx does not expose the raw page-box/rotation/UserUnit data needed to create a provenance-preserving import package.
- The Android framework renderer's exact behavior across OS releases remains a separate parity question; this source inspection does not prove identical output across Android versions or equality with Syncfusion/PDFium output.

**Decision status:** no package is selected. The evidence supports retaining a separate PDF metadata/parser boundary if pdfx is considered for raster rendering. Exact Syncfusion 35.1.46 source, package-resolution provenance, PDFium binding/native provenance and cross-processor geometry parity remain open. No architecture decision is approved by this section.


---

## 24. Syncfusion Flutter PDF 35.1.46 — exact archive/source verification attempt — 2026-11-28

### 24.1 What is verified from the publisher's version page

The exact version page on pub.dev identifies `syncfusion_flutter_pdf 35.1.46` as a published package version. The version is listed with minimum Dart SDK 3.7 and the package page's metadata describes the package as a native-Dart PDF library for Android, iOS and web. The publisher changelog entry for **35.1.46 (2026-11-11)** says **“No changes”**.

These facts establish publication metadata and the publisher's changelog statement only. “No changes” is not a cryptographic statement that the 35.1.46 archive is byte-identical to 35.1.37, nor does it identify the source tree or prove that no source file changed.

References:
- [Exact pub.dev version page — 35.1.46](https://pub.dev/packages/syncfusion_flutter_pdf/versions/35.1.46)
- [Publisher changelog](https://pub.dev/packages/syncfusion_flutter_pdf/changelog)
- [All published package versions](https://pub.dev/packages/syncfusion_flutter_pdf/versions)

### 24.2 Archive acquisition and integrity status

The intended package archive is the pub.dev version archive for `syncfusion_flutter_pdf-35.1.46`. Attempts in this research session to retrieve the archive through the pub.dev archive/API endpoint and the available runtime network path did not return archive bytes. The runtime also could not resolve the external host. No local archive file was obtained.

Consequently:
- Archive byte length: **not obtained**.
- SHA-256 of the exact archive: **not calculated**.
- Archive manifest/file list: **not inspected**.
- Archive `pubspec.yaml`: **not inspected directly**.
- Any source-file checksum from the published archive: **not obtained**.

No SHA-256 value is inferred from the version number, changelog, repository source, or package metadata. The archive-integrity gate remains **OPEN**.

### 24.3 Repository-source cross-check — scope limitation

The previously inspected public GitHub repository `syncfusion/flutter-widgets` exposed a package source snapshot whose `packages/syncfusion_flutter_pdf/pubspec.yaml` declared version **35.1.37**, not 35.1.46. A search of the repository's visible commit and branch metadata for the literal version `35.1.46` returned no matching commit or branch in this inspection.

This does not prove that the publisher's 35.1.46 archive is unavailable elsewhere, nor that its source is identical to or different from 35.1.37. It means the inspected GitHub snapshot cannot be used as a substitute for the exact published archive.

Reference:
- [Syncfusion Flutter Widgets repository](https://github.com/syncfusion/flutter-widgets)

### 24.4 Required exact-source comparison — still pending

The following comparisons have **not** been performed against 35.1.46 archive bytes and must remain open:

| Target | Required verification against exact 35.1.46 archive | Status |
|---|---|---|
| `pdf_page.dart` | Source hash and implementation diff against 35.1.37; effective/inherited MediaBox and CropBox; page-size calculation | Open |
| `pdf_text_extractor.dart` | Source hash and implementation diff; text/glyph matrices; line grouping; bounds and origin adjustments | Open |
| Related page-dictionary code | Parent inheritance and effective page attributes | Open |
| `MediaBox` | Exact getter and fallback/normalization behavior | Open |
| `CropBox` | Exact getter, clipping/intersection and coordinate-origin behavior | Open |
| `Rotate` | Inheritance, normalization and interaction with page dimensions/text bounds | Open |
| `UserUnit` | Parsing, defaulting, scaling, and whether applied in page size, rendering, and text bounds | Open |
| Extracted text bounds | Coordinate frame, origin, axis direction, crop offset, rotation and scaling | Open |

The 35.1.37 findings in Section 21 remain evidence about **35.1.37 only**. They must not be attributed to 35.1.46 until the exact archive has been acquired and compared.

### 24.5 Evidence disposition

| Claim | Evidence level | Disposition |
|---|---|---|
| Version 35.1.46 was published | Exact pub.dev version page | Verified |
| Publisher changelog says “No changes” | Exact changelog entry | Verified as a publisher statement |
| Exact 35.1.46 archive was obtained | No archive bytes | Not verified |
| Exact archive SHA-256 | No archive bytes | Not verified |
| 35.1.46 source equals 35.1.37 | No archive/source comparison | Not established |
| MediaBox/CropBox/Rotate/UserUnit behavior in 35.1.46 | No exact source inspection | Open |
| Text/glyph bounds behavior in 35.1.46 | No exact source inspection | Open |

**Disposition:** This is a documented acquisition blocker, not a closure of the Syncfusion version/source gap. No package selection or architecture approval follows from this section. Continue with exact archive acquisition from a networked environment or a publisher-provided archive/checksum; then calculate SHA-256 before extracting and inspecting source.

---

## 25. CI artifact-upload evidence correction — 2026-11-28

Section 22.3 records the state observed while run 233 was still in progress. Subsequent read-only inspection of the same research branch found a later run that completed the build and artifact upload:

- Run: [235 / 46133737254](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46133737254)
- Branch: `phase-2-engine-map`
- Commit: `ab32212b1eb6554e8a59351d71c1c7d2626a8a18`
- Result: successful
- Steps: `Resolve dependencies`, `Analyze`, `Test`, `Build APK`, and `Upload APK` all succeeded.
- Artifact: `professional-exam-editor-apk`, 31,397,785 bytes.
- Artifact SHA-256: `0abaf7be34616f3e10249ee642f1bfef4cebdacf300c77e403c369c383774c73`.

The workflow file at that commit still contained active `Build APK` and `Upload APK` steps. This later run supersedes the earlier “upload pending / no artifact yet” observation in Section 22.3. It confirms that the no-APK-upload restriction was not implemented in the research-branch workflow at that commit.

The run log still does not print the selected `pdfx` or `syncfusion_flutter_pdf` versions. The APK artifact therefore does not close package-version provenance. This correction is historical evidence only; no artifact was downloaded, no workflow was rerun, and no CI file was modified during this research update.


---

## 26. Syncfusion Flutter PDF 35.1.46 — uploaded archive inspection and 35.1.37 source comparison — 2026-11-28

### 26.1 Archive receipt, identity and integrity

The user supplied `syncfusion_flutter_pdf-35.1.46.tar.gz` after downloading it from the official pub.dev archive URL previously provided in this investigation, and explicitly confirmed that the file was sent without modification.

The received file was readable as a gzip-compressed TAR archive:

| Property | Observed value |
|---|---|
| Filename | `syncfusion_flutter_pdf-35.1.46.tar.gz` |
| Size | 924,624 bytes |
| SHA-256 | `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87` |
| TAR members | 470 |
| Top-level entries | `CHANGELOG.md`, `LICENSE`, `README.md`, `analysis_options.yaml`, `example/`, `lib/`, `pubspec.yaml`, `syncfusion_flutter_pdf.iml` |
| Archive readability | Opened successfully; member list and target files extracted |

The archive's `pubspec.yaml` declares:
- package: `syncfusion_flutter_pdf`
- version: `35.1.46`
- Dart SDK: `^3.7.0`
- Flutter SDK: `>=3.35.1`
- dependency `syncfusion_flutter_core: ^35.1.46`

The SHA-256 above is the hash of the exact file received and inspected. It is not represented as a publisher-published checksum; an independent comparison against a publisher-provided archive digest has not been obtained.

### 26.2 Changelog discrepancy — corrected interpretation

The archive's own `CHANGELOG.md` places the following bug statement under **35.1.46 (11/11/2026)**: text extraction could fail for certain PDF XObjects and cause `PdfTextExtractor` to crash.

The current publisher changelog page instead states **“No changes”** for 35.1.46. The same XObject-crash statement appears on that publisher page under **34.2.4 (08/18/2026)**.

This is a real discrepancy between the received archive's embedded changelog and the current publisher changelog page. It is not evidence that the user modified the file: the user confirmed direct download from the supplied official archive URL without modification. Nor does the discrepancy alone establish archive tampering or invalidate the package bytes. Record it as a publisher/archive metadata inconsistency requiring clarification, not as proof of non-authenticity.

Publisher reference:
- [Current pub.dev changelog](https://pub.dev/packages/syncfusion_flutter_pdf/changelog)

### 26.3 Exact source files inspected

The following files were extracted from the received archive and inspected:

| File | Archive bytes | Archive lines | Local Git-blob SHA-1 |
|---|---:|---:|---|
| `lib/src/pdf/implementation/pages/pdf_page.dart` | 42,555 | 1,126 | `2b790d9ef91bf63c503103e4337b4aac8a20a519` |
| `lib/src/pdf/implementation/exporting/pdf_text_extractor/pdf_text_extractor.dart` | 87,933 | 2,397 | `390736c92abc1ae28c868e32f4a45023827f7e5c` |
| `lib/src/pdf/implementation/exporting/pdf_text_extractor/xobject_element.dart` | 9,237 | 279 | `e5add6e1465be06e1bde398eca72b58607228d43` |

The local Git-blob hashes are content identifiers computed from the extracted file bytes using Git's blob hashing format. They are not publisher signatures.

### 26.4 Comparison baseline: public GitHub snapshot declaring 35.1.37

The corresponding files were fetched from the public `syncfusion/flutter-widgets` repository at commit:

`a84a529594d65613e91231778199d0d1c5de3bed`

At that commit, `packages/syncfusion_flutter_pdf/pubspec.yaml` declares version **35.1.37**. Therefore this is a source comparison baseline for 35.1.37, not a substitute for a 35.1.46 Git tag or publisher source snapshot.

| File | 35.1.37 GitHub blob SHA | 35.1.37 lines | Comparison result |
|---|---|---:|---|
| `pdf_page.dart` | `8d72c1fd66533d8e5b7bbf1f7cfdf10b232c32a4` | 1,126 | Different file bytes; inspected page geometry/rotation paths retain the same behavior |
| `pdf_text_extractor.dart` | `96ffc6e61ac5f52afdd1c78ae96bd7b0b274d533` | 2,397 | Different file bytes; inspected crop/media offset, rotated text-bound and XObject-dispatch paths retain the same behavior |
| `xobject_element.dart` | `2180a2e54196b18c5422eac6b0b57e76b1a68447` | 279 | Different file bytes; inspected Form-XObject parsing, resource, matrix and glyph-collection logic is materially the same |

The different blob hashes and line counts prove that these are not byte-identical files. The focused source review did not establish that every difference is formatting-only, and no claim of full-file semantic identity is made. The findings below are limited to the inspected code paths.

Source references:
- [35.1.37 pdf_page.dart at inspected commit](https://github.com/syncfusion/flutter-widgets/blob/a84a529594d65613e91231778199d0d1c5de3bed/packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/pages/pdf_page.dart)
- [35.1.37 pdf_text_extractor.dart at inspected commit](https://github.com/syncfusion/flutter-widgets/blob/a84a529594d65613e91231778199d0d1c5de3bed/packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/exporting/pdf_text_extractor/pdf_text_extractor.dart)
- [35.1.37 xobject_element.dart at inspected commit](https://github.com/syncfusion/flutter-widgets/blob/a84a529594d65613e91231778199d0d1c5de3bed/packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/exporting/pdf_text_extractor/xobject_element.dart)
- [35.1.37 pubspec.yaml at inspected commit](https://github.com/syncfusion/flutter-widgets/blob/a84a529594d65613e91231778199d0d1c5de3bed/packages/syncfusion_flutter_pdf/pubspec.yaml)

### 26.5 Page geometry and inherited attributes in the 35.1.46 archive

Direct inspection of the archive's `pdf_page.dart` established:

- `mediaBox` calls `dictionary.getValue(MediaBox, Parent)`; it therefore uses the page-tree Parent lookup when the key is not on the page dictionary.
- `cropBox` uses the same Parent-aware lookup.
- `size` prefers CropBox when present, otherwise MediaBox, and computes width/height from the four box coordinates.
- `_calculateBounds` converts the two coordinate endpoints into a Flutter `Rect` using `width - x` and, when non-equal, `height - y`.
- `_obtainRotation` searches the page dictionary and successive Parent dictionaries for `Rotate`, dereferences a reference holder, and defaults to zero when no value is found.
- The rotation mapping handles the four enum values through integer division by 90. The inspected getter does not apply a rotation transform to the returned `size`.
- A search across all 251 Dart files in the archive found no `UserUnit` or `User Unit` token.

The inspected geometry/rotation code paths match the behavior observed in the 35.1.37 comparison source. No direct implementation of UserUnit scaling was found in the archive's Dart source. This is a source-search finding, not proof about behavior hidden in external/native dependencies (none was identified in these inspected paths).

### 26.6 Text extraction and bounds in the 35.1.46 archive

Direct inspection of `pdf_text_extractor.dart` established:

- Glyph bounds are obtained from the renderer's glyph list and then passed through `_calculateBounds` when constructing `TextGlyph` and word bounds.
- When CropBox is non-empty and differs from MediaBox, `_calculateBounds` subtracts CropBox.left from the x coordinate and adds CropBox.top to the y coordinate.
- Otherwise, when MediaBox has a non-zero left or top origin, it subtracts MediaBox.left and adds MediaBox.top.
- The extractor has explicit branches for rotated glyph/text bounds at 90 and 270 degrees; line preparation also has dedicated 90/270 handling.
- Page rotation is read through the page object and used in glyph grouping and bound calculations. The inspected code does not show UserUnit being applied to glyph coordinates, word bounds or line bounds.

The corresponding inspected 35.1.37 methods contain the same CropBox/MediaBox offset strategy and the same rotation-specific branches. This establishes continuity of those inspected behaviors, not a complete semantic diff of the entire extractor file.

### 26.7 Form XObject extraction path

Direct inspection of `xobject_element.dart`, together with the archive's `image_renderer.dart` and `pdf_text_extractor.dart`, established the following path:

1. `XObjectElement.render` accepts a Form XObject whose dictionary is a stream, decompresses the stream and parses its content records.
2. `renderTextElement` parses the Form stream, obtains the Form's local resources, and loads font and nested Form resources.
3. If a Form `Matrix` array is present, the code reads its six coefficients and applies translation, scaling and a rotation estimate to the graphics object.
4. It composes the Form matrix with the parent current transformation matrix, runs an `ImageRenderer`, collects rendered glyphs and text elements, and restores the parent transformation matrix.
5. The main text extractor dispatches the PDF `Do` operator to `_getXObject`, which resolves the named resource and recursively extracts text from Form content.

The corresponding 35.1.37 source contains materially the same inspected flow. In particular, the inspected 35.1.46 methods do not show a new exception boundary around the Form-XObject extraction path. Examples of assumptions still visible in the code include:
- `element.render(pageResources)!` in the extractor's Form-XObject path;
- non-null assertions on graphics and the last graphics-object entry in `renderTextElement`;
- non-null assertions when collecting the returned XObject glyph list.

These are identifiable exception-sensitive operations, but static inspection alone does not establish that a particular valid or malformed PDF triggers them. More importantly, the three requested files do not reveal an obvious new defensive change that can be directly matched to the archive changelog's XObject-crash statement. The specific fix's implementation location and regression case therefore remain unresolved.

### 26.8 Evidence disposition and remaining work

| Question | Current evidence | Status |
|---|---|---|
| Was an archive supplied and readable? | User confirmed direct, unmodified download from the supplied pub.dev archive URL; 470 TAR members read | Verified as received |
| Received archive SHA-256 | Calculated from the received bytes | Verified |
| Does embedded pubspec identify 35.1.46? | `pubspec.yaml` says 35.1.46 | Verified |
| Why does embedded changelog differ from publisher page? | Archive assigns XObject fix to 35.1.46; publisher page assigns it to 34.2.4 and says 35.1.46 has no changes | Discrepancy confirmed; cause unresolved |
| Are the three 35.1.46 files byte-identical to 35.1.37? | Different content hashes and line counts | No |
| Are the inspected page geometry and text-bounds paths behaviorally different? | Focused source review found the same logic in inspected paths | No difference identified in reviewed paths; full-file semantic diff remains open |
| Is UserUnit implemented in Dart source? | No matches across 251 Dart files | No Dart implementation found |
| Is the XObject crash fix visible in the three requested files? | Inspected extraction paths remain materially the same; no new obvious exception boundary | Not located |
| Is exact 35.1.46 provenance cryptographically matched to a publisher digest? | No publisher checksum independently obtained | Open |

**Disposition:** The exact archive acquisition blocker from Section 24 is resolved for the file supplied by the user, and its received-byte SHA-256 is now recorded. The source investigation is partially advanced, but the Syncfusion 35.1.46 source gap is **not fully closed**: the embedded changelog discrepancy, lack of an independent publisher digest, incomplete full-file semantic diff, and unlocated XObject fix remain open. Do not infer that 35.1.46 is byte-identical to 35.1.37, and do not attribute uninspected 35.1.37 behavior to 35.1.46. No package selection or architecture approval follows. No production code, tests, CI workflows or dependencies were changed or run.


---

## 27. Syncfusion 35.1.46 — continued XObject-fix trace through extraction/resource pipeline — 2026-11-28

### 27.1 Scope of this round

This round continued from the received 35.1.46 archive. No re-download or re-upload was performed. The investigation followed the Form-XObject text-extraction path beyond the three originally named files, concentrating on:
- `image_renderer.dart`
- `page_resource_loader.dart`
- `text_element.dart`
- `parser/content_parser.dart`
- `parser/content_lexer.dart`
- the XObject-related call sites in `pdf_text_extractor.dart`
- supporting font and stream/decompression code.

The archive remains the same 924,624-byte file with SHA-256:
`8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.

### 27.2 Corrected line-count note in Section 26

The earlier comparison table counted the trailing empty element produced by splitting GitHub text on newline as a source line. This has been corrected. The actual line counts for the three corresponding files are equal in the inspected archive and 35.1.37 baseline:
- `pdf_page.dart`: 1,126 lines in each.
- `pdf_text_extractor.dart`: 2,397 lines in each.
- `xobject_element.dart`: 279 lines in each.

Their Git blob hashes remain different, so the files are not byte-identical. The prior statement that their line counts differed was incorrect and is withdrawn.

### 27.3 35.1.46 Form-XObject path, reconstructed from archive source

The inspected path is:

1. `PageResourceLoader.getPageResources` loads page fonts and Form XObject resources.
2. `getFormResources` resolves the XObject resource dictionary and constructs `XObjectElement` instances for Form resources.
3. In layout/text extraction, `PdfTextExtractor._getXObject` resolves the `Do` operand, calls `element.render(pageResources)!`, obtains the Form stream records, builds child resources, and recursively invokes `_renderTextAsLayout` or `_renderText`.
4. In glyph/layout rendering, `ImageRenderer.renderAsImage` dispatches the `Do` operator to `_getXObject`.
5. `ImageRenderer._getXObject` calls `XObjectElement.renderTextElement`, receives the returned graphics state/object stack and glyph list, and appends the glyphs.
6. `XObjectElement.renderTextElement` decompresses and parses the Form stream, builds child font/Form resources, applies the Form Matrix, constructs a nested `ImageRenderer`, renders the records, and restores the parent transformation matrix.

### 27.4 Exception-sensitive operations still present in the inspected 35.1.46 path

The archive source still contains the following operations without a local catch at the call site:

- `element.render(pageResources)!` in `PdfTextExtractor._getXObject`.
- `xobjects!` in `PageResourceLoader.getPageResources`.
- `xobjects.items!` while iterating XObject resources.
- `resourceReference.reference!` and `objNum!` while following resource references.
- `g!` while applying Form XObject translation, scaling and rotation.
- `isExtractTextLine!` and `objects!.last.currentTransformationMatrix!` in `XObjectElement.renderTextElement`.
- `objects.last` after the nested renderer has run.
- `xObjectGlyphs!` in `ImageRenderer._getXObject`.

The Form stream is decompressed and parsed in both `XObjectElement.render` and `renderTextElement`. Those operations are not wrapped by a Form-XObject-specific recovery boundary in the inspected methods.

These are static exception-risk observations only. They do not prove that any specific valid PDF crashes, and they do not identify the reported regression trigger.

### 27.5 Comparison with public 35.1.37 source

The corresponding public 35.1.37 implementations were checked for the Form-XObject resource-loading and rendering dispatch paths:
- `page_resource_loader.dart`
- `image_renderer.dart`
- `xobject_element.dart`
- `pdf_text_extractor.dart`

The inspected Form-XObject dispatch, resource construction, matrix application, nested rendering, and glyph collection code is materially the same in the paths reviewed. No new Form-XObject-specific catch/recovery guard was found in these paths in the 35.1.46 archive.

The GitHub source snapshot at commit `9be0f4d23da5fc4bd5413b8babd9bc29cffe90af` has the XObject-crash statement under **Unreleased** in its `CHANGELOG.md`. Its `image_renderer.dart` blob is the same as the 35.1.37 comparison snapshot. A commit comparison from `a84a529594d65613e91231778199d0d1c5de3bed` to `9be0f4d23da5fc4bd5413b8babd9bc29cffe90af` reports only `README.md` modified in the 12-commit range. Thus that public source interval does not expose the implementation of the changelog item; the changelog text alone is not implementation evidence.

### 27.6 Additional archive search: parser, font and stream paths

The archive contains 251 Dart files. The text-extraction subtree includes separate parser, font, glyph, matrix, resource-loader and renderer components. The Form-XObject stream path invokes `PdfStream.decompress` and `ContentParser.readContent`; font decoding is performed by `FontStructure` and the glyph/text rendering path.

No XObject-specific recovery boundary or obvious one-line fix was identified by the focused source search in:
- `parser/content_parser.dart`
- `parser/content_lexer.dart`
- `text_element.dart`
- the inspected Form-XObject methods in `font_structure.dart` and `font_file2.dart`
- the stream decompression entry points used by Form streams.

This is not an exhaustive semantic diff of those large files against 35.1.37. Their archive bytes differ from the public source blobs, and the remaining changes have not yet been localized to exact changed hunks. In particular, the large font source files contain extensive mapping tables, so file-size differences alone cannot be attributed to the XObject fix.

### 27.7 Current finding

The reported fix has **not yet been located in executable source**.

What is established:
- the archive changelog claims a 35.1.46 fix for crashes during extraction from certain PDF XObjects;
- the public repository snapshot places that same item under Unreleased;
- the reviewed Form-XObject dispatch/resource/render methods in the archive retain the same exception-sensitive structure seen in 35.1.37;
- no specific changed statement or regression condition has yet been tied to the fix.

What remains open:
1. Localize the semantic differences in `pdf_text_extractor.dart`, `image_renderer.dart`, `text_element.dart`, parser files, and font decoding files against the 35.1.37 blobs.
2. Identify whether the fix is in a changed font-decoding branch, parser behavior, stream decoding, or another package file.
3. Obtain the publisher's issue description or regression PDF/test case, if available, to tie the code change to the claimed crash.
4. Reconcile the embedded archive changelog and the current pub.dev changelog.

**Disposition:** This round extends the negative evidence but does not close the XObject-fix investigation. Do not claim the fix is absent from the entire archive; only that it has not been located in the paths and source regions reviewed. No production code, dependencies, tests, CI workflows or APK artifacts were changed or run.

---

## 28. Syncfusion 35.1.46 — exact font-structure comparison against 35.1.37 — 2026-11-28

### 28.1 Scope

This round closed the comparison of:

`lib/src/pdf/implementation/exporting/pdf_text_extractor/font_structure.dart`

The purpose was to determine whether changes in font decoding or character mapping could explain the reported Form-XObject text-extraction crash. No production source, dependency, test, CI workflow or APK was changed or run.

### 28.2 Source identity and comparison method

- 35.1.46 source: extracted directly from the previously supplied `syncfusion_flutter_pdf-35.1.46.tar.gz` archive. The archive SHA-256 remains `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.
- 35.1.37 baseline: Syncfusion Flutter Widgets repository, commit `a84a529594d65613e91231778199d0d1c5de3bed`, path `packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/exporting/pdf_text_extractor/font_structure.dart`.
- The archive file uses CRLF line endings. After normalizing line endings, its Git blob SHA-1 is `cdcc21f5bbf1362d9f924c667c49c7210541de90`, exactly matching the 35.1.37 source blob.
- A second content check compared 21 consecutive 250-line blocks after newline normalization; all 21 blocks matched.

### 28.3 Result

The two versions of `font_structure.dart` are content-identical after line-ending normalization. There are no source changes in this file between the inspected 35.1.37 baseline and the supplied 35.1.46 archive.

Accordingly, this file contains no 35.1.46 change that can be identified as the reported Form-XObject fix. This closes only the hypothesis that the fix was introduced in `font_structure.dart`; it does not establish that the fix is absent from other files or from the package as a whole.

### 28.4 Impact classification

| Investigated area | Difference between versions | Form-XObject relevance |
|---|---|---|
| Font object/descriptor structure and initialization | None | No new font-object handling attributable to Form XObjects |
| Encoding and Differences mapping | None | No new encoding fallback or mapping behavior |
| CMap and ToUnicode processing | None | No new character-code-to-Unicode behavior |
| CID/GID mapping | None | No new CID/GID resolution behavior |
| Glyph widths and default widths | None | No new glyph-width fallback behavior |
| Hexadecimal/character decoding and mapping tables | None | No new decoding path |
| Error handling and cleanup in this file | None | No new XObject-specific exception recovery or cleanup boundary |

### 28.5 Evidence disposition

**Closed:** the 35.1.37 and 35.1.46 `font_structure.dart` contents are identical after CRLF-to-LF normalization. The earlier hypothesis that this file contains the intervening font-structure change is rejected.

**Still open:** the executable location of the reported XObject crash fix. The investigation must continue through other source files; no package adoption or architecture approval follows from this result.

No production code, dependencies, tests, CI workflows or APK artifacts were changed or run.

---

## 29. Syncfusion 35.1.46 — exact text-element comparison against 35.1.37 — 2026-11-28

### 29.1 Scope

This round completed the file-level comparison of:

`lib/src/pdf/implementation/exporting/pdf_text_extractor/text_element.dart`

The review was restricted to the five requested areas:
1. creation of text elements and association with fonts;
2. handling of text extracted from Form XObjects;
3. conversion of glyphs into text;
4. transformation matrices and text/glyph positions;
5. unexpected values and exception handling.

No parser files were examined as part of this round. No production source, dependency, test, CI workflow or APK was changed or run.

### 29.2 Source identity and exact comparison

- 35.1.46 source: extracted from the previously supplied `syncfusion_flutter_pdf-35.1.46.tar.gz` archive. The archive SHA-256 remains `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.
- 35.1.37 baseline: Syncfusion Flutter Widgets repository, commit `a84a529594d65613e91231778199d0d1c5de3bed`, path `packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/exporting/pdf_text_extractor/text_element.dart`.
- The extracted 35.1.46 file is 1,214 lines and uses CRLF line endings. Its raw-file SHA-256 is `14d45ee05471a4c3008007117a69081bc55145fe373cade7012fbe006f9672c7`.
- After normalizing CRLF to LF, its Git blob SHA-1 is `3a0008f69d376810cab5bde70a18f0ff7c726f7d`, exactly matching the 35.1.37 source blob returned for the baseline commit.
- As an independent content check, the normalized files were divided into thirteen consecutive 100-line blocks (the final block contains the remaining 14 lines). All 13/13 block hashes matched.

**Result:** the complete `text_element.dart` content is identical between 35.1.46 and 35.1.37 after line-ending normalization. There are no code differences in this file between the two versions.

### 29.3 Findings by requested area

| Area | Observed implementation | Version difference | Form-XObject significance |
|---|---|---|---|
| Text-element creation and font association | `TextElement` initializes its glyph list, font state, mapping tables, spacing and transformation state; rendering uses the associated `FontStructure` and font metadata. | None | No new font association, initialization or resource-binding behavior |
| Text extracted from Form XObjects | The class receives text, graphics state, font/mapping state and matrices from its caller; it does not resolve Form XObject resources or parse Form streams itself. | None | No new Form-XObject-specific handling in this file |
| Glyph-to-text conversion | `drawGlyphs` and `drawSystemFontGlyphShape` map character codes through the existing character/CID/GID/Differences and MacRoman paths, then populate glyph Unicode text and the rendered-text accumulator. | None | No new glyph mapping, Unicode conversion or fallback path |
| Transformation matrices and positions | `_getTextRenderingMatrix`, glyph bounding-rectangle calculations, rotation handling, `_updateTextMatrix` and `_calculateTextMatrix` retain the same operations. | None | No new Form-matrix composition, coordinate conversion or glyph-position correction |
| Unexpected values and exceptions | The same nullable assertions and assumptions remain in the rendering/mapping path; no new local `try/catch`, recovery branch or Form-XObject-specific guard appears. | None | No new defensive handling that could account for the reported XObject crash |

### 29.4 Existing exception-sensitive operations — not version changes

The unchanged source still contains non-null assertions in paths that depend on caller-provided graphics, font, mapping and geometry state. Examples include:
- `g!` and `g.transformMatrix!` in text rendering;
- `structure.font!` and `structure.fontType!.name` in font-specific branches;
- `glyphChar!`, `glyphwidth!` and `structure.macEncodeTable![b]!` in glyph mapping;
- `zoomFactor!`, `textHorizontalScaling!`, `characterSpacing!`, `wordSpacing!` and `textLineMatrix!` in glyph geometry and text advancement.

The file uses `double.tryParse` and `int.tryParse` for parsing values, but the inspected file contains no `try/catch` exception boundary. These are static observations about the unchanged code, not proof that a particular PDF causes a crash.

### 29.5 Evidence disposition

**Closed:** the exact 35.1.37/35.1.46 comparison for `text_element.dart`. All five requested areas have no source delta. This file does not contain the intervening code change responsible for the reported XObject fix.

**Still open:** the location of the reported fix elsewhere in the package. The result does not prove that the fix is absent from the archive; it excludes this file as the location of a version-to-version implementation change. The next investigation may proceed to the parser files only after this recorded comparison.

No package selection or architecture approval follows from this result. No production code, dependencies, tests, CI workflows or APK artifacts were changed or run.

---

## 30. Syncfusion 35.1.46 — exact Glyph model comparison against 35.1.37 — 2026-11-28

### 30.1 Scope

This round compared the Glyph data model used by the PDF text-extraction path:

`lib/src/pdf/implementation/exporting/pdf_text_extractor/glyph.dart`

The purpose was to determine whether the Glyph representation, Unicode payload, font metrics, or per-glyph transform/rotation state changed between the supplied 35.1.46 archive and the 35.1.37 baseline. This is the first file in the Glyph/model stage after closing `font_structure.dart` and `text_element.dart`.

### 30.2 Source identity and exact comparison

- 35.1.46 source: extracted from `syncfusion_flutter_pdf-35.1.46.tar.gz`, previously verified archive SHA-256 `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.
- Raw extracted file size: 1,497 bytes.
- Raw extracted file SHA-256: `9dd1b088fc73e04a3b594bae20a0f57ccded4dc4aaefc8e0c271904a343fc899`.
- The archive file has CRLF line endings (84 line endings). After normalizing CRLF to LF, the computed Git blob SHA-1 is `77963726153572134698f5fce72a7079875aba55`.
- 35.1.37 baseline: Syncfusion Flutter Widgets repository, commit `a84a529594d65613e91231778199d0d1c5de3bed`, path `packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/exporting/pdf_text_extractor/glyph.dart`. Its Git blob SHA-1 is also `77963726153572134698f5fce72a7079875aba55`.

**Result:** the normalized 35.1.46 file Git blob exactly matches the 35.1.37 baseline blob. The complete file content is identical; there is no source delta.

### 30.3 Functional classification

| Glyph-model area | Observed behavior | Version difference | Form-XObject relevance |
|---|---|---|---|
| Glyph construction and initialization | Initializes rotation, ascent/descent, transform matrix, spacing, horizontal scaling, font size and width | None | No new glyph initialization behavior |
| Font association | Stores font family and font style | None | No new font metadata propagation |
| Character identity and Unicode | Stores glyph name, character ID and `toUnicode` | None | No new character/Glyph-to-Unicode representation |
| Metrics | Stores width, ascent and normalized descent | None | No new metric fallback or glyph geometry input |
| Transform and position | Stores the glyph transform matrix and bounding rectangle | None | No new matrix or bounding-box representation |
| Rotation | Stores `isRotated` and `rotationAngle`, initialized to false and zero | None | No new rotation-state behavior |

### 30.4 Evidence disposition

**Closed:** `glyph.dart` is content-identical between 35.1.46 and 35.1.37 after line-ending normalization. The Glyph model itself contains no intervening change that explains the reported Form-XObject text-extraction fix.

**Still open:** changes in callers and adjacent transformation logic may alter how these unchanged Glyph fields are populated or consumed. The next file must be compared independently; this result does not establish package-wide absence of the fix.

No production code, dependency, test, CI workflow or APK artifact was changed or run.

---

## 31. Syncfusion 35.1.46 — exact text-extraction matrix helper comparison against 35.1.37 — 2026-11-28

### 31.1 Scope

This round compared the matrix implementation used by the text-extraction Glyph path:

`lib/src/pdf/implementation/exporting/pdf_text_extractor/matrix_helper.dart`

The review focused on matrix composition, translation, scaling, rotation, point transformation, cloning, matrix-type classification, and invalid-value/error behavior. This file is relevant to Form XObjects because their transformation matrix must be composed with the current graphics/text transforms before glyph positions and bounds can be interpreted. This comparison does not by itself establish where Form XObject matrices are loaded or applied.

### 31.2 Source identity and exact comparison

- 35.1.46 source: extracted from the supplied `syncfusion_flutter_pdf-35.1.46.tar.gz` archive, whose SHA-256 was previously verified as `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.
- Raw extracted file size: 5,319 bytes.
- Raw extracted file SHA-256: `8cd8af686dc37066f1d63687e5da75c9dcd5429748f86050017d861bf492a42d`.
- The archive file uses CRLF line endings. After CRLF-to-LF normalization, the computed Git blob SHA-1 is `00a3816c1e89dee541527603ca1720235f609a24`.
- 35.1.37 baseline: Syncfusion Flutter Widgets repository, commit `a84a529594d65613e91231778199d0d1c5de3bed`, path `packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/exporting/pdf_text_extractor/matrix_helper.dart`. Its Git blob SHA-1 is also `00a3816c1e89dee541527603ca1720235f609a24`.

**Result:** exact Git blob match after line-ending normalization. The complete file content is identical between the inspected versions.

### 31.3 Functional classification

| Matrix area | Observed implementation | Version difference | Form-XObject relevance |
|---|---|---|---|
| Matrix composition | `operator *` composes the six affine components and returns a new `MatrixHelper` | None | No changed composition order or arithmetic |
| Translation | `translate` updates offsets and matrix type | None | No new translation handling |
| Scaling | `scale` builds a scale matrix, composes it with the current matrix, and copies the result back | None | No new scaling or origin handling |
| Rotation | `rotate` calculates sine/cosine, builds a rotation matrix around a center, composes it, and updates the instance | None | No new rotation handling |
| Point mapping | `transform` maps an `Offset` through the affine components | None | No new coordinate mapping behavior |
| Cloning and type state | `clone` copies all six components and the matrix type; `_checkMatrixType` classifies identity/scaling/translation/unknown | None | No new transform-state preservation |
| Invalid values and errors | `_getType` throws `ArgumentError.value` for an unsupported type index; the file has no local `try/catch` or finite-number validation | None | No new defensive recovery for malformed matrix state |

### 31.4 Evidence disposition

**Closed:** `matrix_helper.dart` is content-identical between 35.1.46 and 35.1.37 after line-ending normalization. No matrix arithmetic, transformation, cloning, classification or error-handling change in this file explains the reported Form-XObject fix.

**Still open:** the caller-side matrix acquisition and composition path, including how a Form XObject's Matrix is combined with the invoking graphics state and how that result reaches text extraction and glyph geometry. This file-level match excludes only a version delta in the matrix helper itself.

No production code, dependency, test, CI workflow or APK artifact was changed or run.

---

## 32. Syncfusion 35.1.46 — exact ContentParser comparison against 35.1.37 — 2026-11-28

### 32.1 Scope

This round compared the content-stream parser:

`lib/src/pdf/implementation/exporting/pdf_text_extractor/parser/content_parser.dart`

The review covered operator recognition and record creation, operand collection, array handling, inline-image `BI/ID/EI` handling, the `Do` and `cm` operator records, text-extraction disposal, and unexpected-input/error behavior. The purpose was to determine whether the parser's content-token-to-record layer changed in a way that could explain the Form-XObject issue.

### 32.2 Source identity and exact comparison

- 35.1.46 source: extracted from the supplied `syncfusion_flutter_pdf-35.1.46.tar.gz` archive, previously verified with SHA-256 `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.
- Raw extracted file size: 11,688 bytes.
- Raw extracted file SHA-256: `88b109e396793928a69013f867a00847ad7650c2aa7dc7c487c1f8743daf2306`.
- After CRLF-to-LF normalization, the computed Git blob SHA-1 is `324f1468a4cd11d27d32d583cd2dc86fec373829`.
- 35.1.37 baseline: Syncfusion Flutter Widgets repository, commit `a84a529594d65613e91231778199d0d1c5de3bed`, path `packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/exporting/pdf_text_extractor/parser/content_parser.dart`. Its Git blob SHA-1 is also `324f1468a4cd11d27d32d583cd2dc86fec373829`.

**Result:** exact Git blob match after line-ending normalization; no source delta exists in `content_parser.dart` between the inspected versions.

### 32.3 Functional classification

| Parser area | Observed implementation | Version difference | Form-XObject relevance |
|---|---|---|---|
| Operator recognition | The operator table includes `Do`, `cm`, graphics-state `q/Q`, text operators, and inline-image operators | None | No new recognition or dispatch semantics |
| Operand collection | `_parseObject` accumulates numeric, string, name and selected operator operands before creating records | None | No new operand validation or Form-resource resolution |
| Form invocation | `Do` is recognized as an operator and represented as a `PdfRecord`; this parser does not resolve the named XObject resource or execute the Form stream | None | No Form-XObject resource lookup or nested Form processing added here |
| Matrix operators | `cm` is recognized and recorded; matrix application is left to downstream consumers | None | No new Form Matrix composition in this parser |
| Inline images | `BI`, `ID` and `EI` paths collect inline-image bytes and create image records | None | No change to inline-image termination or byte capture |
| Arrays and malformed operators | Array delimiters are handled separately; unsupported operator and end-array paths construct `ArgumentError.value` objects without an explicit `throw` in these branches | None | No new malformed-content recovery behavior |
| Lifecycle and disposal | `readContent` disposes the lexer only when `isTextExtractionProcess` is true | None | No new resource-lifecycle behavior for nested Form streams |
| Exceptions and conversion | Inline-image scanning uses `int.parse`; no local `try/catch` boundary is present in this file | None | No new exception containment for malformed inline-image data |

### 32.4 Evidence interpretation

The parser's responsibility at this layer is lexical-token collection and conversion into operator records. In particular, it records `Do` and `cm`; the inspected implementation does not itself load the XObject named by `Do`, decode a Form XObject stream, inherit the Form's resource dictionary, or apply the Form Matrix to the invoking graphics state.

The noted `ArgumentError.value` calls are observations of the source text. Since these branches do not explicitly throw the constructed object, they must not be described as active exception handling or as a confirmed crash cause. Likewise, the presence of `int.parse` is a static exception-surface observation, not proof that a valid input reaches a failing conversion.

### 32.5 Evidence disposition

**Closed:** `content_parser.dart` is content-identical between 35.1.46 and 35.1.37 after line-ending normalization. No parser-layer code delta in this file accounts for the reported Form-XObject fix.

**Still open:** tokenization details in `content_lexer.dart`, stream decoding, downstream interpretation of the `Do`/`cm` records, and the caller path that loads and processes Form XObjects. These remain separate investigation targets.

No production code, dependency, test, CI workflow or APK artifact was changed or run.

---

## 33. Syncfusion 35.1.46 — exact ContentLexer comparison against 35.1.37 — 2026-11-28

### 33.1 Scope

This round compared the content-stream lexer:

`lib/src/pdf/implementation/exporting/pdf_text_extractor/parser/content_lexer.dart`

The review covered token dispatch, byte-pointer advancement, whitespace and delimiter handling, names, numbers, literal and hexadecimal strings, operators, inline-image byte traversal, EOF behavior, disposal, and exception-sensitive conversions. The purpose was to determine whether the lexical layer changed between 35.1.37 and 35.1.46 in a way that could affect parsing of a Form XObject content stream.

### 33.2 Source identity and exact comparison

- 35.1.46 source: extracted from the supplied `syncfusion_flutter_pdf-35.1.46.tar.gz` archive, previously verified with SHA-256 `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.
- Raw extracted file size: 11,073 bytes.
- Raw extracted file SHA-256: `46bc56ec89f77549081d4f50402deff10e2ae45b0dedc6b4c6b858436265c57b`.
- After CRLF-to-LF normalization, the computed Git blob SHA-1 is `14f639543115f429ece8720b084a3a8a89a3c462`.
- 35.1.37 baseline: Syncfusion Flutter Widgets repository, commit `a84a529594d65613e91231778199d0d1c5de3bed`, path `packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/exporting/pdf_text_extractor/parser/content_lexer.dart`. Its Git blob SHA-1 is also `14f639543115f429ece8720b084a3a8a89a3c462`.

**Result:** exact Git blob match after line-ending normalization; no source delta exists in `content_lexer.dart` between the inspected versions.

### 33.3 Functional classification

| Lexer area | Observed implementation | Version difference | Form-XObject relevance |
|---|---|---|---|
| Token dispatch | Converts the next byte to a character and dispatches comments, names, numbers, strings, hex strings, operators and EOF | None | No new tokenization behavior |
| Byte advancement | Maintains current/next character state and a byte pointer; handles CR/LF transitions | None | No new stream-boundary or nested-stream behavior |
| Names and operands | Reads names until whitespace/delimiters; parses numeric and operator tokens | None | No new operand boundary validation |
| Literal strings | Tracks nested parentheses and escaped characters | None | No new handling of malformed or unterminated literal strings |
| Hexadecimal strings | Tracks nested angle-bracket levels and has special handling for ActualText/artifact content | None | No new handling of text strings inside Form content streams |
| Inline image scanning | Provides separate byte-reading methods and pointer reset for inline-image processing | None | No new inline-image byte-boundary logic |
| EOF and null input | Uses the `65535` sentinel for EOF; byte access relies on `_contentStream!` | None | No new null-stream or truncated-stream recovery |
| Conversion and exceptions | Repeated `int.parse` calls convert byte strings; no local `try/catch` boundary is present | None | No new containment of malformed-byte conversion failures |
| Disposal | `dispose` nulls the retained content-stream reference | None | No new nested Form-stream lifecycle behavior |

### 33.4 Evidence interpretation

The lexer consumes a byte list and produces tokens for the parser. It does not identify or resolve an XObject resource, decode a Form stream, inherit a Form resource dictionary, or apply a Form Matrix. Those operations must be located in callers and downstream processing.

The unchanged implementation has static exception-sensitive assumptions: nullable stream access through `_contentStream!`, and byte-to-string conversions through `int.parse`. The EOF sentinel and the loops that consume names/strings/hex strings are also part of the malformed/truncated-input review surface. These are observations of the source, not proof that a particular valid Form XObject triggers an exception or non-terminating path.

### 33.5 Evidence disposition

**Closed:** `content_lexer.dart` is content-identical between 35.1.46 and 35.1.37 after line-ending normalization. No lexer-layer change in this file accounts for the reported Form-XObject fix.

**Still open:** stream decoding and the caller that supplies decoded Form content to this lexer, plus downstream interpretation of `Do` and `cm`. These are distinct from lexical tokenization and must be examined separately.

No production code, dependency, test, CI workflow or APK artifact was changed or run.

---

## 34. Syncfusion 35.1.46 — exact PdfStream comparison against 35.1.37 — 2026-11-28

### 34.1 Scope

This round compared the PDF stream primitive:

`lib/src/pdf/implementation/primitives/pdf_stream.dart`

The review focused on filter resolution and application, Flate/ASCII85/ASCIIHex/RunLength handling, DecodeParms and predictors, decryption, stream data access, and error recovery. This is relevant to Form XObjects because a Form is represented by a stream whose encoded bytes must be made available to the content parser. This class is generic stream infrastructure; it does not by itself establish the complete Form-XObject loading path.

### 34.2 Source identity and exact comparison

- 35.1.46 source: extracted from the supplied `syncfusion_flutter_pdf-35.1.46.tar.gz` archive, previously verified with SHA-256 `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.
- Raw extracted file size: 19,201 bytes.
- Raw extracted file SHA-256: `35d8464fc0d1d7fb8df6de4f6f3457a9f27163aa02c5956158754965b59978c6`.
- After CRLF-to-LF normalization, the computed Git blob SHA-1 is `6338cc4f9af1a809bcc221b70e7fc966c9858d9a`.
- 35.1.37 baseline: Syncfusion Flutter Widgets repository, commit `a84a529594d65613e91231778199d0d1c5de3bed`, path `packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/primitives/pdf_stream.dart`. Its Git blob SHA-1 is also `6338cc4f9af1a809bcc221b70e7fc966c9858d9a`.

**Result:** exact Git blob match after line-ending normalization; no source delta exists in `pdf_stream.dart` between the inspected versions.

### 34.3 Functional classification

| Stream area | Observed implementation | Version difference | Form-XObject relevance |
|---|---|---|---|
| Stream bytes and decryption | `dataStream` may decrypt the stored bytes through the cross-table encryptor; `decrypt` replaces data with decrypted bytes | None | No new encrypted Form-stream handling |
| Filter resolution | `getDecompressedData` resolves a reference holder for the Filter entry and handles a single PdfName or a PdfArray of filters | None | No new filter-chain resolution |
| FlateDecode | Calls `PdfZlibCompressor.decompress`; catches any exception and continues with the current data, then applies post-processing | None | No new Flate failure policy or recovery |
| ASCII85Decode | Calls `PdfAscii85Compressor.decompress` and post-processes the result | None | No new ASCII85 behavior |
| ASCIIHexDecode and RunLengthDecode | `_decode` and the RunLength branch return the input data unchanged in this implementation | None | No new decoding implementation |
| DecodeParms/predictors | Handles Flate DecodeParms and PNG predictors; explicitly rejects TIFF predictor 2 and invalid predictor formats | None | No new predictor support or error handling |
| Crypt filter | The decompression path returns data unchanged for the Crypt filter | None | No new Crypt-filter behavior |
| Error handling | Flate decompression exceptions are swallowed; other paths can throw argument errors; no new Form-specific recovery boundary exists | None | No new Form-stream exception containment |

### 34.4 Evidence interpretation and risk notes

The generic stream class does not distinguish a Form XObject from other stream-bearing objects. It returns decoded bytes for downstream consumers; the resource lookup, Form subtype validation, resource inheritance, Form Matrix application and content-parser invocation must be traced in the caller path.

The unchanged implementation exposes several behaviors that warrant caller/format-path review but are not proof of the reported crash:
- Flate decompression exceptions are caught without reporting failure, and the current byte list is returned through the remaining path.
- The ASCIIHex helper and RunLength branch return their input unchanged in this file; this is a source observation, not a conclusion about all filter support elsewhere in the package.
- The predictor branch can reach a non-null assertion on `decodeParams` after predictor information was obtained from an array-form DecodeParms path. This is a static risk requiring call/data-shape verification.
- ASCII85 and predictor paths may throw without a local catch in this class.

None of these behaviors changed between the two inspected versions.

### 34.5 Evidence disposition

**Closed:** `pdf_stream.dart` is content-identical between 35.1.46 and 35.1.37 after line-ending normalization. This file contains no intervening stream-filter or error-handling change that explains the reported Form-XObject fix.

**Still open:** the exact stream-decoding path used by the PDF text extractor when it resolves a Form XObject, including which decompression API is called, how DecodeParms and filter arrays are represented, and how decoding failures propagate to the content parser. The next comparison must follow that caller path rather than assume every Form stream passes through this primitive in the same way.

No production code, dependency, test, CI workflow or APK artifact was changed or run.

---

## 35. Syncfusion 35.1.46 — exact PdfTextExtractor orchestration comparison against 35.1.37 — 2026-11-28

### 35.1 Scope

This round compared the main text-extraction orchestrator:

`lib/src/pdf/implementation/exporting/pdf_text_extractor/pdf_text_extractor.dart`

The review focused on:
1. conversion of page/layer content streams into parser records;
2. dispatch of the `Do` operator into Form-XObject processing;
3. Form resource loading and fallback/inheritance behavior;
4. recursive rendering of records returned by a Form;
5. transformation-matrix flow and error containment around the XObject path.

### 35.2 Source identity and exact comparison

- 35.1.46 source: extracted from the supplied `syncfusion_flutter_pdf-35.1.46.tar.gz` archive, previously verified with SHA-256 `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.
- Raw extracted file size: 87,933 bytes.
- Raw extracted file SHA-256: `2f6a63951300d07d44acebb6359cb6809f9ca44a8e91ed236d3e07552d198865`.
- After CRLF-to-LF normalization, the computed Git blob SHA-1 is `96ffc6e61ac5f52afdd1c78ae96bd7b0b274d533`.
- 35.1.37 baseline: Syncfusion Flutter Widgets repository, commit `a84a529594d65613e91231778199d0d1c5de3bed`, path `packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/exporting/pdf_text_extractor/pdf_text_extractor.dart`. Its Git blob SHA-1 is also `96ffc6e61ac5f52afdd1c78ae96bd7b0b274d533`.

**Result:** exact Git blob match after line-ending normalization. The complete extractor file is identical between the inspected versions; there is no version delta in this orchestration layer.

### 35.3 Confirmed Form-XObject execution path in the unchanged source

The following behavior is present in both versions:

1. `_getRecordCollection` combines page-layer content with `combineContent(true)`, constructs `ContentParser`, marks it as a text-extraction process, reads the records, then clears the combined byte list.
2. Both `_renderText` and `_renderTextAsLayout` dispatch a `Do` record to `_getXObject`.
3. `_getXObject` takes the first operand as the resource key, removes the leading slash, looks it up in `pageResources`, and proceeds only when the resolved object is an `XObjectElement` whose `objectType` is `Form`.
4. It calls `element.render(pageResources)!` to obtain the Form's `PdfRecordCollection`, then reads `element.dictionary!`.
5. If the Form dictionary contains `Resources`, it resolves a direct dictionary or a `PdfReferenceHolder` whose object is a dictionary, then loads Form resources and font resources through `PageResourceLoader`.
6. If the Form has no `Resources` entry, `_updateFontResources` copies only parent entries whose values are `FontStructure`; it does not copy all parent resource categories.
7. It recursively passes the Form records and child resources to `_renderText` or `_renderTextAsLayout`, then clears the returned record collection.

### 35.4 Classification of the requested risk areas

| Area | Observed implementation | Version difference | Form-XObject significance |
|---|---|---|---|
| Page content to parser | Combines layer content and parses it into `PdfRecord` objects | None | No changed page-content/parser handoff |
| `Do` operator dispatch | Both render paths call the same `_getXObject` routine | None | No new XObject dispatch logic |
| Form stream execution | Delegates stream handling and record creation to `XObjectElement.render` | None | No change in the extractor's call contract |
| Form resources | Loads Form resources/font resources when the Form dictionary contains `Resources`; otherwise copies only parent font structures | None | No new resource inheritance or fallback behavior |
| Recursive extraction | Recursively renders the Form record collection with the child resource set | None | No new nested Form handling in this file |
| Matrix flow | This file does not itself compose the Form Matrix in `_getXObject`; that behavior is delegated to the XObject element/render path | None | No new matrix application at this orchestration boundary |
| Error handling | `_getXObject` contains no local `try/catch` around `element.render(pageResources)!`, `element.dictionary!`, resource loading, or recursive rendering | None | No new XObject-specific exception containment |

### 35.5 Evidence interpretation

This comparison establishes that the principal extractor-side Form dispatch and recursive extraction code is unchanged between 35.1.37 and 35.1.46. It also narrows the next source target: the implementation behind `XObjectElement.render`, including Form stream decoding, Form dictionary validation, and Matrix/graphics-state handling.

The null assertions and absence of a local catch in `_getXObject` are static observations. They do not prove that the reported crash occurs on a valid Form XObject. Likewise, the parent-resource fallback copying only `FontStructure` objects is a confirmed behavior in both versions; whether that is correct depends on the PDF resource-inheritance rules and the caller's resource model, which must be assessed separately.

### 35.6 Evidence disposition

**Closed:** `pdf_text_extractor.dart` is content-identical between 35.1.46 and 35.1.37 after line-ending normalization. The extractor's page-to-record handoff, `Do` dispatch, Form resource fallback, and recursive text extraction do not contain the intervening code change.

**Next target:** `xobject_element.dart`, because the extractor delegates Form stream decoding and Matrix/render behavior to `XObjectElement.render`. This is the next file required to trace the reported fix to its implementation.

No production code, dependency, test, CI workflow or APK artifact was changed or run.

---

## 36. Syncfusion 35.1.46 — exact XObjectElement comparison against 35.1.37 — 2026-11-28

### 36.1 Scope

This round compared the Form-XObject implementation:

`lib/src/pdf/implementation/exporting/pdf_text_extractor/xobject_element.dart`

The review focused on Form stream decoding and parsing, resource loading, Form Matrix parsing/application, composition with the parent CTM, renderer invocation, graphics-object stack cleanup, and exception safety. This is the first direct comparison of the class that owns the Form-XObject stream/render path.

### 36.2 Source identity and exact comparison

- 35.1.46 source: extracted from the supplied `syncfusion_flutter_pdf-35.1.46.tar.gz` archive, previously verified with SHA-256 `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.
- Raw extracted file size: 9,237 bytes.
- Raw extracted file SHA-256: `8777e6ec8b55dfaed8c1bceaf3806ef4f92b937661aa8dfa50c8fdd23a7356bd`.
- After CRLF-to-LF normalization, the computed Git blob SHA-1 is `2180a2e54196b18c5422eac6b0b57e76b1a68447`.
- 35.1.37 baseline: Syncfusion Flutter Widgets repository, commit `a84a529594d65613e91231778199d0d1c5de3bed`, path `packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/exporting/pdf_text_extractor/xobject_element.dart`. Its Git blob SHA-1 is also `2180a2e54196b18c5422eac6b0b57e76b1a68447`.

**Result:** exact Git blob match after line-ending normalization. The complete `xobject_element.dart` file is identical between the inspected versions. There is no implementation delta in this direct Form-XObject class.

### 36.3 Confirmed Form stream and rendering behavior

The unchanged source contains two distinct paths:

**A. `render(PdfPageResources? resources)` — used by `PdfTextExtractor._getXObject`:**
1. Checks that the object subtype is `Form` and that the dictionary is a `PdfStream`.
2. Calls `stream.decompress()`.
3. Constructs `ContentParser(stream.dataStream)` and returns `parser.readContent()`.
4. The `resources` argument is not used in this method.
5. It does not set `parser.isTextExtractionProcess = true`; therefore the parser's conditional lexer-disposal path is not enabled by this call.

**B. `renderTextElement(...)` — used by the graphics renderer path:**
1. Decompresses the Form stream and parses it into a content record collection.
2. Creates a child resource set. If the Form dictionary contains `Resources`, it resolves a direct dictionary or reference holder and loads font and Form resources. This method does not copy parent resources when the Form has no `Resources` entry.
3. If the Form dictionary contains `Matrix` as a `PdfArray`, it reads six entries as `PdfNumber` values and constructs `xFormsMatrix`.
4. It applies translation, scaling and a rotation heuristic to the graphics object, then composes `xFormsMatrix * parentMatrix` and assigns the result to the current graphics object.
5. It creates an `ImageRenderer`, renders the Form records, pops entries according to `xobjectGraphicsCount`, and restores `objects.last.currentTransformationMatrix` to the saved parent matrix after rendering.

### 36.4 Classification of the requested risk areas

| Area | Observed implementation | Version difference | Form-XObject significance |
|---|---|---|---|
| Form stream decoding | Calls `PdfStream.decompress()` before parsing | None | No new stream-decode behavior |
| Form content parsing | Passes decompressed bytes to `ContentParser` | None | No new parser setup or error recovery |
| Form resource loading | Loads Form/font resources only when a Form `Resources` entry is present in this renderer path | None | No new resource fallback/inheritance |
| Form Matrix parsing | Reads six array elements using non-null assertions and direct `PdfNumber` casts | None | No new validation for missing, short, or wrongly typed Matrix arrays |
| Matrix composition | Builds `xFormsMatrix` and composes it with the parent CTM in `renderTextElement` | None | No new composition-order or coordinate behavior |
| Graphics-state mutation | Applies translation, scaling and a rotation heuristic to `g` before rendering | None | No new transform handling |
| Stack cleanup and restoration | Pops XObject graphics entries and restores the parent CTM after `renderAsImage()` returns | None | No new guaranteed cleanup if rendering throws before the cleanup statements |
| Exception handling | No local `try/finally` or Form-specific catch surrounds decompression, parsing, Matrix reads, renderer invocation, or stack restoration | None | No new XObject exception containment |

### 36.5 Important path distinction

The extractor-side text path calls `XObjectElement.render()`, which decompresses and parses the Form stream but does not apply the Form Matrix in that method. The graphics-rendering path applies the Form Matrix in `renderTextElement()`. This is a confirmed distinction between two methods in the same unchanged file; it is not yet a conclusion that text extraction is required to use the same transform path or that this distinction caused the reported crash.

The direct Matrix array reads, null assertions, renderer cleanup sequence, and missing local `try/finally` are static risk observations. They do not establish that a valid Form causes an exception. Any causal claim requires tracing the actual failing PDF's dictionary/resource shape and the caller's state.

### 36.6 Evidence disposition

**Closed:** `xobject_element.dart` is content-identical between 35.1.46 and 35.1.37 after line-ending normalization. The Form stream decoding, parser invocation, Matrix handling, and renderer cleanup in this class contain no intervening version change.

**Still open:** the actual fix location remains unidentified. The current comparisons have now excluded the Glyph model, matrix helper, content parser, content lexer, generic `PdfStream`, extractor orchestration, and direct `XObjectElement` implementation as locations of a 35.1.37-to-35.1.46 code delta. The next step is to inspect the caller/resource-loading/page-content path and compare the remaining candidate files, especially `page_resource_loader.dart`, `pdf_page.dart`, and any stream-decoding helper actually used by Form XObjects.

No production code, dependency, test, CI workflow or APK artifact was changed or run.

---

## 37. Syncfusion 35.1.46 — exact PageResourceLoader comparison against 35.1.37 — 2026-11-28

### 37.1 Scope

This round compared the page/Form resource resolver:

`lib/src/pdf/implementation/exporting/pdf_text_extractor/page_resource_loader.dart`

The review focused on page resource acquisition, nested XObject resource traversal, Form XObject registration, font resource construction, inherited parent-page fonts, reference-holder resolution, and resource-map merging. This file is directly relevant because the extractor's `Do` dispatch and the XObject renderer both depend on the resource objects it creates.

### 37.2 Source identity and exact comparison

- 35.1.46 source: extracted from the supplied `syncfusion_flutter_pdf-35.1.46.tar.gz` archive, previously verified with SHA-256 `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.
- Raw extracted file size: 12,060 bytes.
- Raw extracted file SHA-256: `a39b89f97852bcddeba65b5efd70dca126dc81dd2c5e94ca9b6f8f445009c0a9`.
- After CRLF-to-LF normalization, the computed Git blob SHA-1 is `fdb118a08756880e43a41cec1a1d6334166bf9a4`.
- 35.1.37 baseline: Syncfusion Flutter Widgets repository, commit `a84a529594d65613e91231778199d0d1c5de3bed`, path `packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/exporting/pdf_text_extractor/page_resource_loader.dart`. Its Git blob SHA-1 is also `fdb118a08756880e43a41cec1a1d6334166bf9a4`.

**Result:** exact Git blob match after line-ending normalization. There is no source delta in `page_resource_loader.dart` between the inspected versions.

### 37.3 Functional classification

| Resource area | Observed implementation | Version difference | Form-XObject significance |
|---|---|---|---|
| Page resources | Loads page fonts and Form/XObject resources, then traverses nested XObject resource dictionaries | None | No new page resource resolution |
| Nested XObject resources | Iterates XObject entries and follows nested `Resources` dictionaries, using a reference-number guard to avoid repeated traversal | None | No new nested-resource traversal behavior |
| Form registration | `getFormResources` resolves the XObject dictionary and registers Form entries as `XObjectElement` instances | None | No new Form detection or registration |
| Font resources | Builds `FontStructure` values from direct dictionaries and reference holders | None | No new font resource normalization |
| Parent-page font inheritance | When a page is supplied, separately inspects the parent page's resources and adds parent font entries | None | No new inherited-font behavior |
| Reference-holder handling | Several paths resolve `PdfReferenceHolder.object`; other paths use direct casts and non-null assertions | None | No new defensive reference resolution |
| Resource merging | `updatePageResources` delegates to `PdfPageResources.add`, which keeps the first entry for a resource key and ignores `ProcSet` | None | No new collision/override policy |
| Unexpected resource shapes | Direct casts and assertions remain in traversal and font collection; no local `try/catch` recovery is added | None | No new malformed-resource recovery |

### 37.4 Evidence interpretation and risk notes

The loader confirms that Form resources are registered as `XObjectElement` values and that nested XObject resource dictionaries are traversed. It also confirms that the page-level loader and the Form renderer have distinct resource-building paths: `getPageResources` traverses nested resources, while the Form-specific paths in `PdfTextExtractor` and `XObjectElement` construct child resource maps separately.

The unchanged code contains direct casts and non-null assertions when reading nested resource dictionaries, font dictionaries, reference holders, cross-table entries and parent-page structures. These are static assumptions that warrant shape-specific review. They are not evidence that a valid PDF resource structure necessarily causes a failure.

The `PdfPageResources.add` implementation preserves the first value for a key rather than overwriting an existing resource. This behavior is present in both versions; whether it produces the intended precedence for nested Form resources depends on the order in which the caller merges resource maps.

### 37.5 Evidence disposition

**Closed:** `page_resource_loader.dart` is content-identical between 35.1.46 and 35.1.37 after line-ending normalization. The page/Form resource lookup and registration layer contains no intervening code change that explains the reported XObject fix.

**Still open:** the page-content acquisition path and page dictionary/resource resolution, including inherited page attributes and the actual stream source passed into the parser. The next comparison target is `pdf_page.dart`, followed by any remaining stream-reader/decompression helper that the Form path demonstrably invokes.

No production code, dependency, test, CI workflow or APK artifact was changed or run.

---

## 38. Syncfusion 35.1.46 — exact PdfPage comparison against 35.1.37 — 2026-11-28

### 38.1 Scope

This round compared the page implementation and helper:

`lib/src/pdf/implementation/pages/pdf_page.dart`

The review focused on loaded-page MediaBox/CropBox sizing, inherited page attributes, Rotate resolution, page resource inheritance, content-stream decompression during resource recovery, and mutations of the page dictionary/resource state that may affect later extraction.

### 38.2 Source identity and exact comparison

- 35.1.46 source: extracted from the supplied `syncfusion_flutter_pdf-35.1.46.tar.gz` archive, previously verified with SHA-256 `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.
- Raw extracted file size: 42,555 bytes.
- Raw extracted file SHA-256: `19c5c517d6877b2aeee58cb8bdcb8e2e5beabf840f0ab21c50032ca5c14ee556`.
- After CRLF-to-LF normalization, the computed Git blob SHA-1 is `8d72c1fd66533d8e5b7bbf1f7cfdf10b232c32a4`.
- 35.1.37 baseline: Syncfusion Flutter Widgets repository, commit `a84a529594d65613e91231778199d0d1c5de3bed`, path `packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/pages/pdf_page.dart`. Its Git blob SHA-1 is also `8d72c1fd66533d8e5b7bbf1f7cfdf10b232c32a4`.

**Result:** exact Git blob match after line-ending normalization. No page implementation change exists in this file between the inspected versions.

### 38.3 Relevant page geometry and inheritance behavior in both versions

- For a loaded page, `PdfPage.size` obtains CropBox and MediaBox through `dictionary.getValue(property, parent)`; CropBox takes precedence when it is an array. It computes width/height from the first four array entries using direct index access and `PdfNumber` casts.
- Page rotation is resolved separately by `_obtainRotation`, which walks the page dictionary and parent dictionaries for `/Rotate`, dereferences a reference holder when present, adjusts negative values by adding 360, then maps the integer quotient by 90 to the supported 0/90/180/270 enum values.
- `PdfPageHelper.getResources` handles loaded-page resource dictionaries. When resources are missing or need rechecking, it constructs a `PdfResources` object and attempts to recover resources from the parent page dictionary.
- In one parent-resource recovery branch, when an XObject resource dictionary is present, it dereferences the page Contents entry and calls `decompress()` on each content stream in a Contents array, or on the single Contents stream, before replacing the XObject entry with a new empty dictionary and calling `setResources`.
- In another branch, the helper resolves the page resource dictionary through the cross table and checks whether its reference matches the parent resource reference before reusing it.

### 38.4 Classification

| Page area | Observed implementation | Version difference | Form-XObject significance |
|---|---|---|---|
| MediaBox/CropBox | CropBox is preferred when available; otherwise MediaBox is used; coordinates are read from array entries | None | No new page-box parsing or geometry behavior |
| Rotate inheritance | Walks page/parent dictionaries and resolves Rotate references | None | No new inherited rotation behavior |
| Rotation normalization | Negative angle adjustment and integer division by 90 map to supported quarter-turn values | None | No new handling of unusual rotation values |
| Resource inheritance | Attempts to recover missing/empty page resources from the parent page | None | No new page-resource inheritance behavior |
| Content stream decompression | In the specified parent-resource recovery branch, decompresses page Contents streams before resetting the XObject resource entry | None | No new content-stream recovery or decompression order |
| Dictionary/resource mutation | Replaces or reuses resource dictionaries and calls `setResources` in the existing branches | None | No new mutation/restore behavior |
| Unexpected values | Direct array indexing, casts and non-null assertions remain in page-box/resource paths; no new local recovery boundary | None | No new defensive handling of malformed page geometry/resources |

### 38.5 Evidence interpretation

This file does not contain a 35.1.46 change to page geometry, Rotate inheritance, or page-resource recovery. The resource-recovery branch that decompresses page Contents is present in both versions. Its effect on the Form-XObject failure must be evaluated only in the actual branch conditions and with the page/resource dictionary shape of the affected document.

The geometry observations do not establish conformance to every ISO 32000 page-box/rotation case. They record the behavior of this implementation only. In particular, the use of direct array indices/casts and the integer division used for rotation mapping are unchanged source behaviors, not proof of a failure on valid input.

### 38.6 Evidence disposition

**Closed:** `pdf_page.dart` is content-identical between 35.1.46 and 35.1.37 after line-ending normalization. The page-box, rotation-inheritance and page-resource recovery implementation contains no intervening version delta.

**Still open:** the precise caller and conditions under which the page-resource recovery branch runs, and the remaining stream-reader/decompression helper used by Form streams. The investigation must now follow the actual resource and stream call chain rather than infer a fix from unchanged page-level code.

No production code, dependency, test, CI workflow or APK artifact was changed or run.

---

## 39. Syncfusion 35.1.46 — exact PdfZlibCompressor comparison against 35.1.37 — 2026-11-28

### 39.1 Scope

This round compared the decompression helpers used by `PdfStream`:

`lib/src/pdf/implementation/compression/pdf_zlib_compressor.dart`

The review focused on Flate/Zlib decompression, checksum-failure fallback to raw Deflate, exception handling, partial/empty output behavior, and the adjacent ASCII85 decoder contained in the same file.

### 39.2 Source identity and exact comparison

- 35.1.46 source: extracted from the supplied `syncfusion_flutter_pdf-35.1.46.tar.gz` archive, previously verified with SHA-256 `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.
- Raw extracted file size: 4,302 bytes.
- Raw extracted file SHA-256: `0461a7b09d1d2a7adfe8c707b490b59d48382ed13327869ae494b7a3ee518773`.
- After CRLF-to-LF normalization, the computed Git blob SHA-1 is `ab2dc822c2c0c3ef90e007ca0295ee68267b1686`.
- 35.1.37 baseline: Syncfusion Flutter Widgets repository, commit `a84a529594d65613e91231778199d0d1c5de3bed`, path `packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/compression/pdf_zlib_compressor.dart`. Its Git blob SHA-1 is also `ab2dc822c2c0c3ef90e007ca0295ee68267b1686`.

**Result:** exact Git blob match after line-ending normalization. There is no source delta in `pdf_zlib_compressor.dart` between the inspected versions.

### 39.3 Functional classification

| Decoder area | Observed implementation | Version difference | Form-XObject relevance |
|---|---|---|---|
| Zlib/Flate path | Reads through `CompressedStreamReader` into a growable output list until the reported read length is zero | None | No new Flate decoding behavior |
| Checksum fallback | On a `FormatException` whose message contains `Checksum check failed.`, retries using `DeflateStream(data, 2, true)` | None | No new checksum recovery behavior |
| Other exceptions | A broad catch silently suppresses other exceptions and returns the output accumulated so far | None | No new failure reporting or recovery semantics |
| Empty/partial output | The output list begins empty; if a failure occurs before output is appended, the method returns an empty list | None | No new distinction between invalid data and valid empty content |
| ASCII85 | Decodes blocks of five input characters into four bytes, handles whitespace and the `z` shorthand, and throws for `z` inside a partial block | None | No new ASCII85 behavior |
| Decoder state | ASCII85 tuple/block state is held on the compressor instance while the per-call character count is local | None | No new state-isolation behavior |

### 39.4 Evidence interpretation

The Form stream path identified in `XObjectElement.render` calls `PdfStream.decompress()`; for FlateDecode, `PdfStream._decompressData` calls `PdfZlibCompressor.decompress`. The helper therefore sits on the concrete Flate path used by Form streams when their filter resolves to FlateDecode.

The decoder's broad catch can suppress failures and return partial or empty output. The surrounding `PdfStream` implementation also catches exceptions around Flate decompression. This establishes the error-propagation behavior of the inspected code, but it does not prove that the reported crash is caused here; a swallowed decode failure may instead surface later as malformed or empty content.

### 39.5 Evidence disposition

**Closed:** `pdf_zlib_compressor.dart` is content-identical between 35.1.46 and 35.1.37 after line-ending normalization. The Flate/Zlib decoder and its checksum fallback contain no intervening code change that explains the reported fix.

**Still open:** the lower-level `CompressedStreamReader` and Deflate implementation used by this helper, plus the exact filter/DecodeParms combinations of the failing Form stream. Those components must be compared independently before drawing conclusions about decoder correctness or failure propagation.

No production code, dependency, test, CI workflow or APK artifact was changed or run.

---

## 40. Syncfusion 35.1.46 — exact CompressedStreamReader comparison against 35.1.37 — 2026-11-28

### 40.1 Scope

This round compared the lower-level Zlib/Deflate reader:

`lib/src/pdf/implementation/compression/compressed_stream_reader.dart`

The review focused on Zlib header validation, block-type dispatch, stored/fixed/dynamic Deflate blocks, Huffman decoding, output buffering, Adler/checksum verification, truncated-input handling, and exception propagation. This is the lower-level reader used by `PdfZlibCompressor` on the FlateDecode path.

### 40.2 Source identity and exact comparison

- 35.1.46 source: extracted from the supplied `syncfusion_flutter_pdf-35.1.46.tar.gz` archive, previously verified with SHA-256 `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.
- Raw extracted file size: 19,885 bytes.
- Raw extracted file SHA-256: `af08351a3f4f761b1c9a2cbb2ec9c6cbf5c4d658c88b36bd1258a050ec0e44ff`.
- After CRLF-to-LF normalization, the computed Git blob SHA-1 is `48c9f5b550c5a5e5b5b55c329232b1e3375aae2f`.
- 35.1.37 baseline: Syncfusion Flutter Widgets repository, commit `a84a529594d65613e91231778199d0d1c5de3bed`, path `packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/compression/compressed_stream_reader.dart`. Its Git blob SHA-1 is also `48c9f5b550c5a5e5b5b55c329232b1e3375aae2f`.

**Result:** exact Git blob match after line-ending normalization. No lower-level reader code changed between the inspected versions.

### 40.3 Functional classification

| Decoder area | Observed implementation | Version difference | Form-XObject relevance |
|---|---|---|---|
| Zlib header | Validates header availability, modulo-31 checksum, Deflate method, window size and preset-dictionary flag | None | No new header validation or compatibility behavior |
| Block dispatch | Supports stored, fixed-Huffman and dynamic-Huffman blocks; rejects the reserved block type | None | No new Deflate block support |
| Dynamic Huffman tables | Reads code-length counts, repeat symbols and builds length/distance trees | None | No new dynamic-tree handling |
| Huffman output | Decodes literals, end-of-block markers and length/distance repetitions into a circular block buffer | None | No new output reconstruction behavior |
| Stored blocks | Validates stored length/complement and requires the requested bytes to be present | None | No new truncated stored-block recovery |
| Checksum | Updates the checksum as decoded bytes are produced and verifies the trailing checksum when wrapped mode reaches stream end | None | No new checksum behavior |
| Truncated/invalid input | Uses `-1` from bit/byte reads and throws argument/format errors in several invalid states | None | No new malformed-stream recovery |
| Exception containment | No local `try/catch` is present in the reader; exceptions propagate to `PdfZlibCompressor` | None | No new exception boundary |

### 40.4 Evidence interpretation and risk notes

The reader is a general-purpose Zlib/Deflate implementation, not a Form-XObject-specific decoder. The inspected source validates Zlib headers and block structure, then exposes decoded bytes through its `read` method. Form-specific behavior remains in the caller that selects filters and supplies the stream bytes.

The unchanged implementation contains bounds-sensitive table/index operations and non-null assertions for the active Huffman trees. For example, distance-code values are checked before indexing the distance base/extension arrays; the exact upper-bound condition should be treated as part of static review. These observations do not demonstrate that a valid compressed stream reaches an invalid index. Truncated or invalid stream exceptions propagate from this reader and are subsequently subject to the broad catch in `PdfZlibCompressor.decompress`.

### 40.5 Evidence disposition

**Closed:** `compressed_stream_reader.dart` is content-identical between 35.1.46 and 35.1.37 after line-ending normalization. No change in Zlib header handling, Deflate block parsing, Huffman decoding, output buffering or checksum verification explains the reported Form-XObject fix.

**Still open:** the raw-Deflate fallback path (`DeflateStream`) and its Huffman implementation, plus any alternate stream decoder used by non-Flate filters. The next comparison should follow the fallback dependency actually invoked by `PdfZlibCompressor`.

No production code, dependency, test, CI workflow or APK artifact was changed or run.

---

## 41. Syncfusion 35.1.46 — exact DeflateStream fallback comparison against 35.1.37 — 2026-11-28

### 41.1 Scope

This round compared the raw-Deflate fallback stream wrapper:

`lib/src/pdf/implementation/compression/deflate/deflate_stream.dart`

This wrapper is invoked by `PdfZlibCompressor` when the Zlib reader reports the specific checksum-failure condition. The review covered the starting offset, input buffering, Inflater interaction, read termination, and exception propagation.

### 41.2 Source identity and exact comparison

- 35.1.46 source: extracted from the supplied `syncfusion_flutter_pdf-35.1.46.tar.gz` archive, previously verified with SHA-256 `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.
- Raw extracted file size: 1,824 bytes.
- Raw extracted file SHA-256: `cc8de55c0893a9d03ac01bd54bec18e5758b9467343fb488a1894ee9c5ff175f`.
- After CRLF-to-LF normalization, the computed Git blob SHA-1 is `55f58bf4ae03fdd5cc394b29be5bee1e0a6b4ad7`.
- 35.1.37 baseline: Syncfusion Flutter Widgets repository, commit `a84a529594d65613e91231778199d0d1c5de3bed`, path `packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/compression/deflate/deflate_stream.dart`. Its Git blob SHA-1 is also `55f58bf4ae03fdd5cc394b29be5bee1e0a6b4ad7`.

**Result:** exact Git blob match after line-ending normalization. No source delta exists in `deflate_stream.dart` between the inspected versions.

### 41.3 Functional classification

| Area | Observed implementation | Version difference | Form-XObject relevance |
|---|---|---|---|
| Fallback input offset | Constructor stores the supplied offset; the caller passes offset 2 to skip the two-byte Zlib header | None | No new raw-Deflate fallback offset behavior |
| Inflater setup | Creates an `Inflater` and an 8,192-byte input buffer | None | No new fallback decoder configuration |
| Read loop | Calls `inflate`, advances output offsets, and stops when the requested output is filled, the inflater is finished, or no more input bytes are available | None | No new completion/truncation policy |
| Input buffering | Copies input bytes from the stored stream into the reusable buffer and calls `setInput` | None | No new stream-buffering behavior |
| Exception handling | No local `try/catch` exists in this wrapper | None | No new fallback exception containment |

### 41.4 Evidence interpretation

This class is a thin input/output wrapper around `Inflater`; the decompression algorithm itself resides in `in_flatter.dart`. The fallback path is entered only after the Zlib reader reports the checksum-failure message checked by `PdfZlibCompressor`. The wrapper does not independently validate that the supplied bytes form a complete raw-Deflate stream.

The absence of local exception handling means errors from `Inflater.inflate` can propagate to the caller, where the broad catch in `PdfZlibCompressor.decompress` may suppress them. This behavior is unchanged between the inspected versions.

### 41.5 Evidence disposition

**Closed:** `deflate_stream.dart` is content-identical between 35.1.46 and 35.1.37 after line-ending normalization. The raw-Deflate fallback wrapper contains no intervening change.

**Still open:** the `Inflater` implementation in `in_flatter.dart`, which owns the actual fallback decompression algorithm. That file is the next required comparison in this stream-decoding branch.

No production code, dependency, test, CI workflow or APK artifact was changed or run.

---

## 42. Syncfusion 35.1.46 — exact Inflater comparison against 35.1.37 — 2026-11-28

### 42.1 Scope

This round compared the raw-Deflate fallback algorithm:

`lib/src/pdf/implementation/compression/deflate/in_flatter.dart`

The review focused on block-state transitions, stored/fixed/dynamic block decoding, dynamic Huffman code construction, literal/length/distance decoding, output buffering, invalid/truncated input, and exception propagation. This is the algorithm used by `DeflateStream` when the Zlib checksum fallback is entered.

### 42.2 Source identity and exact comparison

- 35.1.46 source: extracted from the supplied `syncfusion_flutter_pdf-35.1.46.tar.gz` archive, previously verified with SHA-256 `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.
- Raw extracted file size: 21,745 bytes.
- Raw extracted file SHA-256: `823bbade3c50e307d1e877ceafd28d4e5a6aafc42fe4f98ac7cd3fb637b71b3e`.
- After CRLF-to-LF normalization, the computed Git blob SHA-1 is `db85496287c841e5bc09c8e3f0528eff599186b3`.
- 35.1.37 baseline: Syncfusion Flutter Widgets repository, commit `a84a529594d65613e91231778199d0d1c5de3bed`, path `packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/compression/deflate/in_flatter.dart`. Its Git blob SHA-1 is also `db85496287c841e5bc09c8e3f0528eff599186b3`.

**Result:** exact Git blob match after line-ending normalization. No raw-Deflate algorithm change exists in this file between the inspected versions.

### 42.3 Functional classification

| Decoder area | Observed implementation | Version difference | Form-XObject relevance |
|---|---|---|---|
| State machine | Tracks final-block, block type, dynamic-header, decode and uncompressed-block states | None | No new state-transition behavior |
| Block types | Decodes stored, fixed-Huffman and dynamic-Huffman blocks | None | No new block-format support |
| Dynamic Huffman tables | Reads literal/length, distance and code-length counts; expands repeat codes and builds Huffman trees | None | No new dynamic-table handling |
| Literal/length decoding | Emits literal bytes, recognizes end-of-block and derives repeat lengths/extra bits | None | No new literal/length behavior |
| Distance decoding | Resolves distance codes and copies prior output through `DecompressedOutput.writeLD` | None | No new back-reference behavior |
| Stored blocks | Aligns to byte boundaries, reads LEN/NLEN and validates the complement before copying bytes | None | No new stored-block validation |
| Truncated input | Returns incomplete/false progress when required bits or input bytes are unavailable; invalid structures throw argument errors | None | No new truncated-input recovery |
| Exception containment | No local `try/catch` exists in `Inflater`; exceptions propagate to `DeflateStream` and then the outer compressor catch | None | No new fallback exception boundary |

### 42.4 Evidence interpretation and risk notes

This file implements the raw-Deflate fallback only; it is not the primary Zlib-wrapped reader. The inspected code has a block-type mapping in which stored and fixed values are selected explicitly and other values map to the dynamic type. That mapping, along with the Huffman-table/index operations and output back-reference handling, is unchanged between versions.

The code contains bounds-sensitive array lookups and state-dependent non-null assumptions. Those are static review points for invalid or truncated compressed data; they do not prove that a valid Form stream reaches an invalid state. Exceptions from this implementation may be suppressed by the broad catch in `PdfZlibCompressor.decompress` when the fallback is invoked.

### 42.5 Evidence disposition

**Closed:** `in_flatter.dart` is content-identical between 35.1.46 and 35.1.37 after line-ending normalization. The raw-Deflate fallback algorithm contains no intervening code change that explains the reported Form-XObject fix.

**Still open:** the Huffman tree and input/output buffer primitives used by the fallback algorithm, as well as any non-Flate filter decoder that a Form stream may select. The next comparison should inspect `huffman_tree.dart` and the directly used input/output helpers before closing the fallback branch.

No production code, dependency, test, CI workflow or APK artifact was changed or run.

---

## 43. Syncfusion 35.1.46 — exact HuffmanTree comparison against 35.1.37 — 2026-11-28

### 43.1 Scope

This round compared the Huffman decoding-table implementation used by the raw-Deflate fallback and the lower-level Zlib/Deflate reader:

`lib/src/pdf/implementation/compression/deflate/huffman_tree.dart`

The review covered fixed literal/length and distance trees, canonical-code generation and bit reversal, lookup-table construction, secondary left/right tables for longer codes, symbol lookup, incomplete-bit handling, and invalid-code behavior.

### 43.2 Source identity and exact comparison

- 35.1.46 source: extracted from the supplied `syncfusion_flutter_pdf-35.1.46.tar.gz` archive, previously verified with SHA-256 `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.
- Raw extracted file size: 4,722 bytes.
- Raw extracted file SHA-256: `1540ffd97b7c5c6bcf960950da075a697b2fbe0e2dc7cf39c2ee0ae00bd3a556`.
- After CRLF-to-LF normalization, the computed Git blob SHA-1 is `1e31f91e717eeeb471eee631c49571bafd9cedf6`.
- 35.1.37 baseline: Syncfusion Flutter Widgets repository, commit `a84a529594d65613e91231778199d0d1c5de3bed`, path `packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/compression/deflate/huffman_tree.dart`. Its Git blob SHA-1 is also `1e31f91e717eeeb471eee631c49571bafd9cedf6`.

**Result:** exact Git blob match after line-ending normalization. No source delta exists in `huffman_tree.dart` between the inspected versions.

### 43.3 Functional classification

| Huffman area | Observed implementation | Version difference | Form-XObject relevance |
|---|---|---|---|
| Fixed trees | Builds the fixed literal/length and distance code-length arrays using the Deflate-defined ranges | None | No new fixed-tree behavior |
| Canonical codes | Counts code lengths, computes next canonical codes, then reverses code bits for Deflate bit order | None | No new code-generation behavior |
| Primary lookup table | Allocates a table sized by the selected root-bit width and fills entries for codes no longer than that width | None | No new primary lookup behavior |
| Long-code lookup | Builds secondary left/right lookup arrays for codes longer than the root width | None | No new long-code traversal behavior |
| Symbol decoding | Loads up to 16 bits, resolves a primary or secondary table entry, checks the decoded code length, then skips the consumed bits | None | No new symbol-decoding behavior |
| Incomplete input | Returns `-1` when no bits are available or when the decoded code length exceeds the available bit count | None | No new incomplete-input policy |
| Invalid code/table state | Throws `ArgumentError.value('Invalid Data.')` for selected invalid table/code conditions; uses non-null assertions while traversing secondary tables | None | No new invalid-data recovery or exception containment |

### 43.4 Evidence interpretation and risk notes

`HuffmanTree` constructs and traverses Deflate Huffman lookup tables. It is a lower-level decoding primitive, not a PDF object or Form-XObject interpreter. Its relevance is indirect but concrete: it participates in decoding compressed streams when the selected stream filter reaches the Zlib/Deflate implementation.

The source contains bounds- and state-sensitive operations, including indexing the code-length count array using values from `_clArray`, indexing the primary and secondary lookup tables, and non-null assertions for the secondary tables. The inspected implementation also relies on its callers to interpret a `-1` symbol result as incomplete input. These are static review observations; they do not establish that a valid compressed Form stream triggers an out-of-range access or that this code caused the reported failure.

### 43.5 Evidence disposition

**Closed:** `huffman_tree.dart` is content-identical between 35.1.46 and 35.1.37 after line-ending normalization. The Huffman code construction and symbol lookup implementation contains no intervening change that explains the reported Form-XObject fix.

**Still open:** the directly used `InBuffer` input-bit reader and `DecompressedOutput` output/back-reference buffer. These helpers determine how compressed input bits are supplied and how decoded literals/back-references are materialized; they should be compared independently before closing the Deflate helper branch.

No production code, dependency, test, CI workflow or APK artifact was changed or run.

---

## 44. Syncfusion 35.1.46 — exact InBuffer comparison against 35.1.37 — 2026-11-28

### 44.1 Scope

This round compared the bit/byte input buffer consumed by `HuffmanTree` and the Deflate inflater:

`lib/src/pdf/implementation/compression/deflate/in_buffer.dart`

The review covered input-window setup, bit availability and loading, bit extraction, copying buffered bytes to output, input exhaustion, bit skipping, and byte-boundary alignment.

### 44.2 Source identity and exact comparison

- 35.1.46 source: extracted from the supplied `syncfusion_flutter_pdf-35.1.46.tar.gz` archive, previously verified with SHA-256 `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.
- Raw extracted file size: 2,967 bytes.
- Raw extracted file SHA-256: `2ae50c41f6e76a12d944071c5047c95d84992a1671f51e54e1505c4f1cc820e6`.
- After CRLF-to-LF normalization, the computed Git blob SHA-1 is `1556447df8b38fd96f261f02bd260799b4f90f64`.
- 35.1.37 baseline: Syncfusion Flutter Widgets repository, commit `a84a529594d65613e91231778199d0d1c5de3bed`, path `packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/compression/deflate/in_buffer.dart`. Its Git blob SHA-1 is also `1556447df8b38fd96f261f02bd260799b4f90f64`.

**Result:** exact Git blob match after line-ending normalization. No source delta exists in `in_buffer.dart` between the inspected versions.

### 44.3 Functional classification

| Buffer area | Observed implementation | Version difference | Form-XObject relevance |
|---|---|---|---|
| Input window | `setInput` stores the supplied list and sets the begin/end offsets from the caller's offset and length | None | No new input-window validation or ownership behavior |
| Bit availability | `availableBits` loads up to two bytes when the current bit count is below the requested count, then reports whether enough bits are available | None | No new bit-refill behavior |
| 16-bit lookahead | `load16Bits` fills the bit buffer up to 16 bits when input bytes remain and returns the current buffer | None | No new lookahead behavior |
| Bit extraction | `getBits` applies a generated mask, shifts the bit buffer, and reduces the buffered-bit count; returns `-1` when refill cannot satisfy the request | None | No new incomplete-input result |
| Output copy | `copyTo` first drains buffered bits as bytes, then copies directly from the remaining input window subject to loop bounds | None | No new copy or output-boundary behavior |
| Input exhaustion | `_needsInput` compares begin and end offsets | None | No new end-of-input semantics |
| Bit alignment | `skipBits` removes a requested number of bits; `skipByteBoundary` discards the remainder to the next byte boundary | None | No new alignment behavior |
| Validation and exception surface | The class uses nullable-buffer non-null assertions and does not validate the supplied offset/length or every requested bit count locally | None | No new defensive checks or local exception boundary |

### 44.4 Evidence interpretation and risk notes

`InBuffer` is the bit-oriented input adapter used by the Deflate decoder. It supplies bytes to Huffman symbol decoding and exposes the available-bit count that determines whether a symbol can be completed. It does not inspect PDF dictionaries, select stream filters, or interpret Form XObject semantics.

The implementation has caller-dependent assumptions: the supplied buffer and offsets must be coherent, bit requests must fit the refill strategy, and output capacity must be sufficient for the buffered-byte copy path. The first loop in `copyTo` writes through `output!` without the later direct-copy loop's explicit output-length condition. These are static boundary observations, not evidence that the Form-XObject failure is triggered by valid input. All observed behavior is unchanged between the inspected versions.

### 44.5 Evidence disposition

**Closed:** `in_buffer.dart` is content-identical between 35.1.46 and 35.1.37 after line-ending normalization. The Deflate input-bit buffer contains no intervening change that explains the reported Form-XObject fix.

**Still open:** `DecompressedOutput`, which owns the output buffer and Deflate back-reference copying. It is the remaining directly coupled helper identified by the current Huffman/Inflater call chain and should be compared next.

No production code, dependency, test, CI workflow or APK artifact was changed or run.

---

## 45. Syncfusion 35.1.46 — exact DecompressedOutput comparison against 35.1.37 — 2026-11-28

### 45.1 Scope

This round compared the 32 KiB Deflate sliding-window output buffer:

`lib/src/pdf/implementation/compression/deflate/decompressed_output.dart`

The review covered literal-byte writes, length/distance back-reference copying, ring-buffer wraparound, copying raw input into the output window, draining decoded bytes to the caller, and output-capacity handling.

### 45.2 Source identity and exact comparison

- 35.1.46 source: extracted from the supplied `syncfusion_flutter_pdf-35.1.46.tar.gz` archive, previously verified with SHA-256 `8cf8b990ad2ffc1e590c2ce4f0b3ef8f425213abd53d4c14cc2587d178d1fd87`.
- Raw extracted file size: 3,170 bytes.
- Raw extracted file SHA-256: `f8a34a8024ba4a945609e255c58287ac0d3177a58fda822fa48b1d509006f004`.
- After CRLF-to-LF normalization, the computed Git blob SHA-1 is `d7b4a90704410baa2d88a15dcf294a2d76ccccb6`.
- 35.1.37 baseline: Syncfusion Flutter Widgets repository, commit `a84a529594d65613e91231778199d0d1c5de3bed`, path `packages/syncfusion_flutter_pdf/lib/src/pdf/implementation/compression/deflate/decompressed_output.dart`. Its Git blob SHA-1 is also `d7b4a90704410baa2d88a15dcf294a2d76ccccb6`.

**Result:** exact Git blob match after line-ending normalization. No source delta exists in `decompressed_output.dart` between the inspected versions.

### 45.3 Functional classification

| Output-buffer area | Observed implementation | Version difference | Form-XObject relevance |
|---|---|---|---|
| Window allocation | Allocates a 32,768-byte circular output window and tracks the write end and used-byte count | None | No new output-window sizing or state behavior |
| Literal writes | Writes one byte at the current end, wraps the index with the 32 KiB mask, and increments used bytes | None | No new literal-output behavior |
| Back-references | `writeLD` copies prior output using a distance-derived source index; it handles non-wrapping and wrapping cases, including overlapping copies | None | No new LZ77 length/distance reconstruction |
| Raw input copy | `copyFrom` limits the transfer by requested length, remaining window capacity and available input bytes, then handles ring-buffer wraparound | None | No new stored-block/input-copy behavior |
| Output drain | `copyTo` calculates the readable tail and copies the requested available bytes into the caller's output list | None | No new decoded-output delivery behavior |
| Capacity accounting | Tracks `_usedBytes` and exposes remaining window capacity through `unusedBytes` | None | No new output-capacity policy |
| Boundary assumptions | Uses non-null assertions and `List.copyRange`; caller-provided output offset/capacity and valid length/distance values are assumed at several operations | None | No new local validation or recovery boundary |

### 45.4 Evidence interpretation and risk notes

`DecompressedOutput` is the Deflate sliding-window/output materialization layer. It reconstructs bytes from literals, stored input and LZ77 back-references. It has no PDF-level knowledge and cannot itself identify whether the decoded bytes belong to a page content stream or a Form XObject.

The source includes ring-buffer index arithmetic and copy operations whose safety depends on valid Deflate length/distance values and sufficient destination capacity. In `copyTo`, a bounded element-copy loop is followed by a `List.copyRange` for the same tail segment; this is the observed implementation in both versions. These are static code observations, not proof of an invalid access for valid compressed input or of causation for the reported XObject issue.

### 45.5 Evidence disposition

**Closed:** `decompressed_output.dart` is content-identical between 35.1.46 and 35.1.37 after line-ending normalization. The Deflate output window and back-reference reconstruction contain no intervening change that explains the reported Form-XObject fix.

**Still open:** the core Deflate helper files compared in sections 42–45 show no version delta. The next step is to inspect the remaining stream-filter path actually reachable from Form XObject streams—especially non-Flate filters and DecodeParms handling—rather than continue expanding the unchanged Deflate branch without a caller-level reason.

No production code, dependency, test, CI workflow or APK artifact was changed or run.

---

## 46. Syncfusion 35.1.46 — PdfStream filter-dispatch inventory and Form-XObject call-chain trace — 2026-11-28

### 46.1 Architectural scope

This round does not treat filter enumeration as an independent library feature audit. It follows the concrete Form-XObject path to establish the boundary between:
- PDF stream dictionary interpretation (`Filter` and `DecodeParms`);
- byte-stream filter decoding and predictor reversal;
- Form content parsing after decoding; and
- higher-level Form resource, Matrix and graphics-state processing.

The target architectural question remains: which of these responsibilities belong inside the PDF engine's stream/import boundary, and which must be exposed through a stable contract rather than leaking into the other engine modules?

### 46.2 Confirmed Form-XObject call chain

The inspected 35.1.46 source establishes this path:

1. `XObjectElement.render` verifies that the XObject subtype is `Form` and that the object is a `PdfStream`.
2. It calls `stream.decompress()`.
3. `PdfStream.decompress()` calls `getDecompressedData(true)`.
4. `getDecompressedData` reads the stream dictionary's `Filter` entry, resolves a top-level `PdfReferenceHolder` when present, and dispatches a single `PdfName` or iterates a `PdfArray`.
5. The resulting byte list is assigned back to the stream; `decompress()` then removes the `Filter` entry and sets `_compress = true`.
6. `XObjectElement.render` passes `stream.dataStream` to `ContentParser`.

This proves that Form content parsing is downstream of the generic `PdfStream` filter path. It does not prove which filter a particular Form stream uses: that requires inspecting the actual Form stream dictionary and encoded bytes in the PDF fixture being investigated. No failing PDF or extracted Form stream was part of this comparison, so the concrete filter chain for the reported failure remains unknown.

### 46.3 Source-level filter dispatch inventory

The dispatch below is taken from `PdfStream.getDecompressedData`, `_decode`, `_decompressData` and `_postProcess` in the inspected archive.

| Filter name/path | Selected implementation | Actual behavior observed in source | Form-stream consequence |
|---|---|---|---|
| `ASCIIHexDecode` | Special branch to `_decode` | `_decode` returns the input list unchanged | The filter marker is later removed although this branch does not decode ASCII-hex bytes |
| `FlateDecode` | `PdfZlibCompressor.decompress`, then `_postProcess` | Zlib/Deflate decode; post-processes supported predictor parameters | Concrete decoded bytes are passed onward when decoding succeeds; decoder exceptions may be swallowed and partial/empty output may result |
| `Fl` | Same Flate decoder branch | Zlib/Deflate decode; `_postProcess` only enters its predictor logic when the filter string equals the full `FlateDecode` name | The abbreviation is decoded, but its `DecodeParms` predictor is not processed by the current full-name-only condition |
| `ASCII85Decode` / `A85` | `PdfAscii85Compressor.decompress` | ASCII85 block decoding; then `_postProcess`, which has no ASCII85-specific operation | ASCII85 bytes are decoded before content parsing |
| `RunLengthDecode` | Explicit branch in `_decompressData` | Returns the input list unchanged | RunLength-encoded bytes remain encoded while the outer `decompress()` path removes `Filter` |
| `Crypt` | Explicit pass-through branch | Returns the input list unchanged in this filter dispatcher; `dataStream` has a separate object-decryption path tied to the cross-table encryptor | This branch does not itself implement a Crypt filter stage or inspect its DecodeParms |
| Any other filter name | Default fall-through | Returns the input list unchanged | Unsupported/unknown encoded bytes can reach `ContentParser` after the filter marker is removed |
| Any filter with input length 0 or 1 | Early return before dispatch | Returns the input list unchanged for every filter name | No filter decoding is attempted for these lengths |

**Important distinction:** this table describes the behavior of this `PdfStream` decoder, not the entire package's image-decoding subsystem. For example, the package contains a JPEG/DCT image decoder elsewhere; that does not establish DCT support in this Form content-stream path.

### 46.4 Filter-array and DecodeParms observations

The source also establishes the following dispatch semantics and limitations:

- For a `Filter` array, the implementation iterates entries in array order and applies each selected operation to the output of the preceding operation.
- The local `filterName` starts as an empty string and is updated only when the current array entry is a `PdfName`. A null or non-name entry does not produce a dedicated validation error in that loop; the previous name can remain in effect.
- `DecodeParms` post-processing is entered only for the full `FlateDecode` name, not the `Fl` abbreviation.
- When `DecodeParms` is an array, the Flate post-processor reads element zero. It does not receive the current filter-array index, so the code shown does not pair each filter stage with its corresponding DecodeParms entry.
- For PNG predictors, `PdfPngFilter` is invoked for predictor values greater than 2 and less than 16. Predictor 2 (TIFF) is explicitly rejected in this path. Other predictor values outside the handled ranges are rejected as invalid format.
- The `PdfPngFilter` source in 35.1.46 is 6,855 bytes, raw SHA-256 `c8d693fd8dfa9c6112bf1c7ffa3af8290cefc720440ed2b0dc1086d9b671121f`; its normalized Git blob is `e1a5ebe4bca4c19dbccbe8afebcacc6ec155f9d2`, matching the 35.1.37 baseline at commit `a84a529594d65613e91231778199d0d1c5de3bed` exactly.

These are source-level behavior findings. Their impact on a particular Form XObject depends on its actual `Filter` and `DecodeParms` objects and must not be inferred without the fixture.

### 46.5 Version-difference disposition

- `pdf_stream.dart` was already compared in section 34. The archive's normalized Git blob is `6338cc4f9af1a809bcc221b70e7fc966c9858d9a`, matching the 35.1.37 baseline exactly.
- `pdf_zlib_compressor.dart` and its adjacent ASCII85 implementation were compared in section 39 and are content-identical.
- The Deflate reader, fallback, Huffman and input/output helpers were compared in sections 40–45 and are content-identical.
- `pdf_png_filter.dart` is content-identical as recorded above.

**Result:** the inspected filter-dispatch and decoder files provide no code delta between 35.1.46 and 35.1.37 that explains the Form-XObject fix. The source does, however, show that the current `PdfStream` Form path has incomplete/pass-through handling for several filter names and important DecodeParms edge cases. This is an implementation capability finding, not proof that one of those paths caused the reported incident.

### 46.6 Architectural interpretation — not yet an approved design decision

The Form-XObject call chain supports a clear candidate boundary for the PDF engine:

- The PDF import/stream layer owns reading the stream dictionary, resolving `Filter` and `DecodeParms`, applying the declared filter chain in the required order, and reporting decode success, unsupported filters, malformed parameters and decode failure distinctly.
- The content parser should receive decoded content bytes plus an explicit outcome/diagnostic context; it should not be expected to recognize or repair compressed stream encodings.
- Form-specific interpretation remains above generic stream decoding: subtype validation, Form `Resources`, Form `Matrix`, invocation context and graphics-state composition are not responsibilities of the generic `PdfStream` filter dispatcher.
- The seven-engine architecture should consume a stable PDF-engine result/contract rather than depend directly on Syncfusion's `PdfStream`, compression classes, or mutable dictionary internals.

This is a research-derived boundary proposal only. It does not freeze an API, assign final ownership among the seven engines, or authorize implementation. Those decisions remain subject to the Document Core/source-of-truth contract and the broader PDF engine responsibility matrix.

### 46.7 Evidence still required

1. Obtain or identify the exact failing PDF and inspect the failing Form XObject's `Filter`, `DecodeParms`, `Length`, stream bytes and resource dictionary.
2. Record the actual filter chain for that Form stream; do not infer it from the list of possible filters.
3. Trace whether each filter stage is selected, decoded, passed through or fails, and capture the exact bytes delivered to `ContentParser`.
4. Compare the observed behavior against ISO 32000 filter-chain and DecodeParms requirements, including array alignment and filter ordering.
5. Only after the actual failing chain is known, inspect any additional decoder implementation that is demonstrably selected by that chain.

No production code, dependency, test, CI workflow or APK artifact was changed or run.

---

## 47. ISO 32000-2:2020 filter requirements versus the observed Form-XObject stream path — 2026-11-28

### 47.1 Normative source basis

This comparison uses ISO 32000-2:2020:
- 7.3.8.2, Table 5 — common stream dictionary entries (`Length`, `Filter`, `DecodeParms`);
- 7.4.1 — general filter processing and cascaded filters;
- Table 6 — standard filter set.

The PDF Association's published ISO 32000-2 errata for clause 7 was also consulted for the revised wording in 7.4.1. This is a specification comparison, not a claim that every Table 6 filter is appropriate for every kind of stream.

### 47.2 Requirements relevant to this call chain

The inspected normative text establishes these requirements:

1. When a stream is filtered, `Length` denotes the number of encoded bytes, not the decoded output length.
2. `Filter` may be one name or an array of filter names. Multiple filters are applied in the order specified by that array.
3. `DecodeParms` corresponds to the filter or filters. When multiple filters have non-default parameters, the array has one entry for each filter in the same order as `Filter`; a filter with no non-default parameters is represented by `null`.
4. A PDF reader shall invoke the corresponding decoding filter or filters to recover the original stream data.
5. Table 6 identifies the standard filters: `ASCIIHexDecode`, `ASCII85Decode`, `LZWDecode`, `FlateDecode`, `RunLengthDecode`, `CCITTFaxDecode`, `JBIG2Decode`, `DCTDecode`, `JPXDecode`, and `Crypt`.

### 47.3 Direct comparison with PdfStream 35.1.46

| ISO requirement/standard filter | Observed PdfStream behavior | Assessment for the generic stream path |
|---|---|---|
| Apply ASCIIHexDecode to recover binary bytes | `_decode` returns the input unchanged | Does not implement the required transformation |
| Apply ASCII85Decode | Uses `PdfAscii85Compressor` | A decoding implementation exists |
| Apply LZWDecode | No dedicated branch; falls through and returns input unchanged | No LZW decoder is selected by this path |
| Apply FlateDecode | Uses `PdfZlibCompressor` | A decoding implementation exists, with the failure behavior documented in sections 34 and 39–45 |
| Apply RunLengthDecode | Explicit branch returns input unchanged | Does not implement the required transformation |
| Apply CCITTFaxDecode | No dedicated branch; falls through | No CCITT decoder is selected by this path |
| Apply JBIG2Decode | No dedicated branch; falls through | No JBIG2 decoder is selected by this path |
| Apply DCTDecode | No dedicated branch in PdfStream; a separate JPEG image decoder exists elsewhere | No DCT decoding is selected by this Form content-stream path |
| Apply JPXDecode | No dedicated branch in PdfStream | No JPX decoding is selected by this Form content-stream path |
| Apply Crypt | The filter dispatcher returns input unchanged; object decryption is handled separately through `dataStream` and the cross-table encryptor | This branch is not a general implementation of the Crypt filter and its parameters |

The distinction between a filter's existence elsewhere in the package and its reachability from this exact Form content-stream call path is material. A separate image decoder does not automatically satisfy the generic `PdfStream.decompress()` contract used before `ContentParser`.

### 47.4 Filter-chain and DecodeParms conformance observations

The source's iteration order for a `Filter` array is consistent with the specified application order when each array entry is a valid name and the selected decoder actually performs the required transformation.

The following source behaviors do not implement the full Table 5 parameter association:
- The Flate post-processor always reads the first entry of an array-form `DecodeParms`; it is not passed the index of the currently processed filter.
- Predictor processing is gated on the full `FlateDecode` name, although the dispatch also recognizes the `Fl` abbreviation.
- The array loop does not validate every filter entry as a name before dispatch; a non-name entry can leave the prior `filterName` in place.

Consequently, the implementation does not establish correct per-filter DecodeParms pairing for a multi-filter chain. The impact must still be tested against a concrete stream dictionary, but the mismatch between the source algorithm and the normative array association is directly observable.

### 47.5 Architectural consequence — evidence, not implementation approval

This comparison strengthens the separation required by the seven-engine architecture:

- **PDF engine / stream-import boundary:** owns generic PDF stream semantics, including filter-chain parsing, ordered decoding, DecodeParms association, unsupported-filter reporting, and preserving the distinction between decoded bytes and undecoded bytes.
- **Content parser:** accepts a content stream only after the stream layer has produced decoded bytes or an explicit unsupported/error result. It must not be used as a fallback parser for still-encoded bytes.
- **Form-XObject interpreter:** handles Form subtype, resources, Matrix, invocation context and graphics semantics after the generic stream layer has delivered the decoded Form program.
- **Other engines:** must not depend on Syncfusion's internal filter classes or be forced to duplicate PDF stream decoding.

The current library's silent pass-through behavior is particularly important architecturally: `XObjectElement.render` calls `decompress()`, and `decompress()` removes `Filter` after `getDecompressedData` returns, even where the selected filter branch returned the original bytes unchanged. The downstream parser therefore receives bytes without an explicit indication that the filter was not decoded. This is a concrete source-level boundary leak; it is not yet evidence that this was the particular reported XObject failure.

### 47.6 Evidence disposition and next gate

**Confirmed:** the current `PdfStream` path is not a complete implementation of the ISO standard filter set, and its array-form DecodeParms handling does not maintain per-filter index association. The relevant source files are unchanged between 35.1.37 and 35.1.46, so these findings do not explain a version-to-version fix by themselves.

**Still required:** inspect the exact failing Form XObject's stream dictionary and bytes. Until that evidence is available, do not attribute the incident to ASCIIHex, RunLength, LZW, a predictor, or any other particular filter. The next investigation must bind the source-level gaps to the actual Form stream and then determine whether the fix is in another layer or whether the reported change was documentation/release-note-only.

No production code, dependency, test, CI workflow or APK artifact was changed or run.
