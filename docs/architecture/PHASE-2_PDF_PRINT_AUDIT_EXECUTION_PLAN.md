# PDF & PRINT — FUNCTIONAL AUDIT EXECUTION PLAN

> **Document class:** Bounded functional architecture audit and engineering-readiness plan  
> **Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
> **Branch:** `phase-2-engine-map`  
> **Opened:** 2026-12-02  
> **System ID:** CS-04  
> **Status:** ROUND 1 COMPLETE / 5 — audit open; no technical acceptance implied.

## 1. Purpose

Determine the exact ownership, scope, workflows, interfaces, evidence, maturity and future acceptance requirements of PDF & Print. The audit is a planning/readiness activity, not implementation approval.

## 2. Authorization boundary

This audit authorizes read-only source/document inspection and updates to audit records only. It does not authorize contracts, API/schema freezes, OER issuance, implementation, refactoring, tests, CI, builds, runtime/device checks, generated PDF inspection, physical printing, or phase transition.

## 3. Five-round route

| Round | Focus | Required output |
|---|---|---|
| 1 | Baseline discovery and scope | Source-backed inventory, current workflow, exclusions, initial unknowns |
| 2 | L1 ownership and boundaries | Responsibility map, inputs/outputs, canonical ownership, L1 verdict |
| 3 | L2 workflows and cross-system contracts | Export/print lifecycle, failure/recovery, revision and resource hand-offs, L2 verdict |
| 4 | L3, evidence and acceptance architecture | Output fidelity, determinism, environment/device requirements, evidence matrix, L3 verdict |
| 5 | Reconciliation and bounded closure adjudication | Cross-level separation, carry-forward register, closure conditions, final audit disposition |

Each round updates this plan and the shared five-system audit register. A round is complete only after the update is read back and verified on the target branch.

## 4. Scope

In scope:
- PDF document construction and page composition.
- Mapping of canonical document/page structure and Page Flow layout to output pages.
- Visual rendering fidelity for text, math, geometry, images, imported PDF backgrounds, headers, watermarks and page settings.
- Page boxes, orientation, size, margins, scaling, clipping and multi-page order.
- Portable/editable project payload and embedded assets.
- Export file creation, naming, storage, sharing and error behavior.
- Print hand-off, layout callback behavior, printer capabilities, and user-facing outcomes.
- Accepted document revision/snapshot consistency and stale-output prevention.
- Ownership boundaries with Core, Page Flow, E1–E7, Command & History and Persistence.
- Evidence and future acceptance criteria across L1/L2/L3.

Out of scope:
- Re-auditing Document Core, Command & History, Persistence or Page Flow.
- Redefining engine semantics or asset ownership.
- Authoring contracts, OERs, schemas or implementation plans beyond audit-level carry-forward.
- Running tests/builds, generating PDFs, opening printer dialogs, connecting devices or physical print trials.
- Declaring production readiness without approved criteria and evidence.

## 5. Initial source-backed baseline

Inspected:
- `lib/features/editor/exam_editor_page.dart`
- `lib/data/exam_pdf_export_service.dart`
- `lib/models/exam_document.dart`
- `test/exam_pdf_export_integration_test.dart`
- Shared systems audit register, engine integration edge ledger and remaining-systems definition.

Observed implementation path:
1. The editor iterates through its current `_pages`, selects each page in the UI, waits for the end of frame, and captures the `RepaintBoundary` as PNG at a nominal capture width of 2480 pixels, with a clamped pixel ratio.
2. It passes `_document()` and the captured `pageImages` to `ExamPdfExportService.export`.
3. The service creates one A4 PDF page per supplied image, with zero margins and `BoxFit.contain`.
4. It embeds `exam_editor_project.json` containing the serialized document and any locally readable image/pdf-background/logo assets discovered by file path.
5. The editor reads the PDF bytes. It either sends them to `Printing.layoutPdf` or shares the generated file using `Share.shareXFiles`.
6. The authored integration test constructs a two-page document, calls the export service with two PNGs, checks the PDF signature/page count/embedded project payload and asset bytes, and restores the document payload.

Initial boundaries:
- The service receives a document plus separately captured images; no explicit accepted-revision identifier or Page Flow layout-projection parameter is visible in its signature.
- The current visual export is raster-page based; the editable project is an embedded JSON attachment, not the visual page content itself.
- The service hard-codes A4 output pages. The model permits per-page width/height, but the export service does not visibly map those dimensions to PDF page boxes.
- Asset embedding is best-effort for local paths that exist; missing paths are skipped rather than surfaced as an export failure in the inspected payload builder.
- The print path hands the generated PDF bytes to the printing plugin; the inspected source does not establish physical printer output, printer-specific media negotiation, or post-dialog completion.
- The test is authored evidence only. It was not executed as part of this audit.

These are baseline observations, not final findings about all source paths or the full product scope.

## 6. Initial unknowns to resolve

- Whether export must be tied to a Core-admitted immutable candidate and exact Persistence revision.
- Whether Page Flow output is a required input or the captured editor frame is authoritative.
- Whether page dimensions/orientation/margins are canonical in Core/E1, editor settings, or the PDF output layer.
- Whether PDF & Print owns visual fidelity or merely packages an already-authoritative renderer.
- Whether vector/text-selectable output is required, or raster pages plus editable payload are the approved product behavior.
- Whether imported PDF backgrounds are retained as source PDFs, rasterized, or flattened into page captures.
- Asset omission, missing/corrupt resource, font/math rendering and memory-pressure policies.
- Print scaling, fit-to-page, duplex, color, paper-size negotiation and platform behavior.
- Export consistency while the document is dirty or a save is in flight.
- Output naming, overwrite, cancellation, partial-file cleanup and recovery behavior.
- Approved L1/L2/L3 criteria and output-quality thresholds.

## 7. Preliminary maturity stance

No final level verdict is issued in Round 1. Existing source shows a narrow implemented visual export and print hand-off path, but it does not establish fidelity, revision consistency, cross-system output contracts, or production printer acceptance. L1/L2/L3 will be adjudicated in later rounds with explicit evidence grades.

## 8. Round 1 completion

- Baseline source inventory: complete for the identified export path.
- Scope and exclusions: recorded.
- Initial unknowns: recorded without converting them into contracts or tasks.
- No tests/build/runtime/PDF/print actions performed.
- Next: Round 2 — ownership and L1 boundary analysis.

**Progress: 1/5 rounds = 20%.**


## 9. Round 2 — L1 ownership and responsibility boundaries

**Status: ROUND 2 COMPLETE / 5. L1 verdict: PARTIAL.**

### 9.1 L1 system authority

PDF & Print is the sole owner of the canonical output projection/composition boundary and output-specific mechanics:
- PDF page composition, page boxes, output coordinate mapping and page ordering as consumed from canonical Page Flow output.
- Font/resource resolution for output, font embedding/fallback and output diagnostics.
- Export artifact construction, serialization/attachment policy, file creation and output lifecycle.
- Print document hand-off and output-specific print configuration/behavior.
- Preview/export/print fidelity and output acceptance evidence.

This ownership does not confer authority over the canonical source document, semantic engine payloads, pagination decisions, asset catalog lifecycle, or durable document revisions.

### 9.2 L1 ownership allocation

| Concern | Accountable owner | PDF & Print boundary |
|---|---|---|
| Candidate admission, document graph and canonical document identity | Document Core | Consume only the exact admitted candidate/state reference; never admit or mutate source |
| Durable accepted revision, commit/recovery and revision identity | Persistence | Consume a known committed revision or explicitly authorized immutable accepted snapshot; never assign document revisions |
| Logical export/print user intent and operation lifecycle, cancellation/history where applicable | Command & History | Participate as the output operation consumer; output is not a source mutation and must not create a document edit |
| Page assignment, pagination, fragmentation and continuation mapping | Page Flow | Consume the authoritative page/layout result; do not recalculate pagination from editor viewport |
| Page coordinate frame, dimensions and placement | E1 | Consume canonical page-space geometry; exclude viewport/camera/zoom/pan/selection/overlays |
| Text source, shaping semantics, RTL/bidi and text measurement/projection | E2 | Consume renderer-neutral semantic projection; own PDF composition and font embedding, not text semantics |
| Math/matrix source and semantic structure | E3 | Consume typed renderer-neutral projection; own output representation/fallback diagnostics |
| Geometry paths and vector semantics | E4 | Consume canonical vector/geometry projection; own PDF vector composition |
| Chemistry source/structure and domain semantics | E5 | Consume typed renderer-neutral projection; own output representation and diagnostics |
| Asset identity, bytes, metadata, variants and lifecycle | E6 | Resolve/use assets for output; own output embedding/rasterization/composition, not asset catalog or source-byte lifecycle. Edge remains conditional pending concrete resolver |
| Question/Part/content hierarchy, marks, numbering and semantic order | E7 | Consume accepted semantic graph; do not infer order from screen/list index |
| Export destination, artifact naming, sharing/printing platform adapters | PDF & Print | Own output mechanics and outcome/diagnostic contract; platform plugin is an adapter, not the source of document truth |
| Editor UI, preview interaction and toolbar invocation | Editor/UI | May initiate user intent and display progress/results; must not be canonical renderer or own semantic capture pipeline |

### 9.3 Current implementation versus target ownership

**Source-observed current path:**
- `exam_editor_page.dart` owns the export orchestration: it iterates through editor pages, changes the selected page, waits for a frame, locates `_paperKey` as a `RenderRepaintBoundary`, captures PNGs and passes those images with `_document()` to the export service.
- `ExamPdfExportService` owns PDF file assembly, fixed A4 page creation, attachment of the editable JSON payload and best-effort local asset collection.
- The editor invokes `Printing.layoutPdf` or `Share.shareXFiles` and presents success/failure messages.
- The inspected path does not pass a Core admission receipt, Persistence revision, Page Flow layout projection or engine-owned semantic output projections.

**Architectural target:**
PDF & Print owns a renderer/output pipeline consuming the exact accepted document state/revision, Page Flow's authoritative layout and E1–E7 projections. The editor is an intent/UI adapter only. This target is documented in the shared integration edge ledger §3.5 and is not yet established by the inspected production path.

### 9.4 Explicit non-ownership rules

PDF & Print must not:
- create, admit, canonicalize or mutate the source document;
- assign document/page/question/part/asset identities;
- decide semantic question/part order, marks, text, math, chemistry or geometry meaning;
- recalculate Page Flow pagination from screenshots or viewport state;
- own E6 asset catalog, managed bytes or asset lifecycle;
- commit document state, assign Persistence revisions or bypass Core/Persistence;
- treat a successful PDF byte/file creation or print-dialog hand-off as proof of visual/semantic/physical output acceptance.

Output failure must be non-destructive to accepted source state and managed assets. Output artifact retention is distinct from editable-project retention and from Persistence backup/recovery.

### 9.5 L1 adequacy and verdict

**L1 = PARTIAL.**

Rationale:
- System-level authority and the intended E1–E7 / shared-system ownership boundaries are explicitly documented in the integration edge ledger and Core definition matrix.
- The current implementation does not honor the intended boundary: editor UI owns page capture and export orchestration; PDF service consumes raster captures; no accepted-revision or Page Flow projection binding is evidenced.
- Page boxes/units, canonical geometry mapping, semantic projection adapters, font/resource resolution and the conditional E6 resolver are not yet concretely established.
- No owner should be reassigned by implication. These are implementation/integration gaps against the target ownership, not permission to transfer authority to the editor or PDF library.

No L2 or L3 verdict is issued in this round. Those levels remain for Rounds 3 and 4.

### 9.6 Round 2 completion and next

- L1 ownership map: documented.
- Current-versus-target responsibility divergence: documented.
- Non-ownership and source-state protection boundaries: documented.
- L1 verdict: PARTIAL.
- L2 workflows and lifecycle remain unadjudicated.

**Progress: 2/5 rounds = 40%.**


## 10. Round 3 — L2 export/print workflows, lifecycle, failure and hand-offs

**Status: ROUND 3 COMPLETE / 5. L2 verdict: NOT MET.**

### 10.1 Source-observed current workflow

**Shared export/print entry path**
1. `_exportPdf` returns immediately if `_saving` is true; it does not reject merely because `_dirty` is true.
2. It records the current page index and iterates through the editor's in-memory `_pages`.
3. For each page it changes the selected page, waits for frame completion, captures the current `RenderRepaintBoundary` to PNG, and accumulates the images in memory.
4. It calls `_document()` only after all page captures, then passes that current editor model and the separately accumulated PNGs to `ExamPdfExportService.export`.
5. The service creates an output directory, builds a fixed-A4 raster PDF, adds an embedded editable-project JSON attachment, and writes a timestamp-named PDF file.
6. The editor reads the entire file back into memory.
7. Print path: calls `Printing.layoutPdf` with an `onLayout` callback that returns the already-generated bytes, ignoring the callback's requested page format; the file has already been written to the Exports directory.
8. Share path: calls `Share.shareXFiles` with the generated file and a fixed Arabic message.
9. The editor displays a generic error on caught exceptions and restores the original selected page in `finally` if still mounted.

### 10.2 L2 lifecycle and hand-off assessment

| Lifecycle boundary | Current evidence | L2 assessment / unresolved obligation |
|---|---|---|
| Request admission / source revision | Export is blocked while `_saving`; no Core receipt, accepted immutable candidate or Persistence revision is passed | No exact accepted-state binding; dirty in-memory state can be exported; save-in-flight race beyond the initial guard is not resolved |
| Page layout / page enumeration | Editor's `_pages` list and current UI render tree drive page capture | No Page Flow layout/projection hand-off; no explicit continuation/fragment mapping |
| Render content | Whole-page UI frame captured to PNG | Raster screenshot path is not semantic renderer hand-off; output is coupled to editor widget lifecycle |
| PDF assembly | Service accepts `ExamDocument` and `List<Uint8List>`; fixed A4 and `BoxFit.contain` | Document and page images are independently supplied without a shared revision/projection token; consistency between them is not established |
| Asset resolution | Payload builder reads local image/pdf-background/logo paths when files exist; absent paths are silently omitted | No AssetId resolver, integrity/hash verification, missing/corrupt diagnostics or guaranteed asset completeness |
| Artifact write | Creates directory and writes timestamp-named file with `flush: true` | No visible temp-file/atomic-rename protocol, collision/overwrite policy, cleanup of partial or abandoned artifacts, or export retention policy |
| Print hand-off | Existing PDF bytes returned from callback; callback argument is ignored | No evidenced page-format negotiation, scaling/fit policy, printer capability mapping or completion receipt |
| Share hand-off | File path passed to share plugin | No explicit cancellation/success distinction or post-share lifecycle/cleanup policy in inspected path |
| Failure and recovery | One catch reports error; finally restores page index | No typed stage-specific error/result, retry/idempotency, cleanup/compensation or recovery reconciliation |
| Source protection | Export path does not intentionally mutate document data; page index is restored | No evidence that export/print failure mutates accepted source; non-destructive invariant remains an acceptance obligation |
| Memory/resource lifecycle | Captures all page PNGs in a list, then creates PDF and reads final bytes | Peak-memory behavior, large-document limits, streaming/chunking and resource-pressure recovery are not established |

### 10.3 Cross-system hand-off gaps

- **Document Core:** no exact admitted candidate or admission decision/receipt reaches export.
- **Persistence:** no committed revision, snapshot token or dirty/save reconciliation reaches export.
- **Command & History:** no explicit export/print operation lifecycle, cancellation, progress, or result association is visible in this path. This is an output action, not a source mutation; do not infer a document-edit command.
- **Page Flow:** no authoritative layout result, page assignment, fragment/continuation map or layout revision is passed.
- **E1–E5/E7:** no typed renderer-neutral semantic projections are passed; current output consumes pixels from editor rendering.
- **E6:** raw local paths are read directly by the PDF payload builder; managed AssetId resolution/integrity ownership is not evidenced.
- **Platform adapters:** Printing and Share plugins are invoked, but platform-specific outcomes and physical print completion are not evidenced.

### 10.4 Authored test coverage (not executed)

The inspected integration test constructs a two-page document and two PNG inputs, invokes the export service, then checks file existence, PDF signature, two-page count, one JSON attachment, document round-trip and one local asset's Base64 bytes. It does not exercise the editor capture orchestration, Core/Persistence/Page Flow/engine hand-offs, dirty/save races, missing/corrupt assets, write failure/partial cleanup, cancellation, callback page-format negotiation, platform sharing/printing or physical output. The audit did not execute this test.

### 10.5 L2 verdict

**L2 = NOT MET.**

The source shows a narrow happy-path export/print sequence, but the integrated lifecycle and cross-system hand-offs are not established. In particular, the path lacks revision-bound accepted input, authoritative Page Flow output, semantic engine projections, typed asset resolution, stage-specific recovery, artifact atomicity/cleanup, print-format negotiation and outcome evidence. An authored service-level round-trip test is not proof of these workflows.

No L3 verdict is issued in Round 3. Round 4 will assess operational/output acceptance architecture, evidence classes and thresholds. No tests/builds/runtime/PDF generation/print dialogs/device actions were performed.

**Progress: 3/5 rounds = 60%.**


## 11. Round 4 — L3 operational evidence, output quality and acceptance architecture

**Status: ROUND 4 COMPLETE / 5. L3 verdict: NOT ASSESSABLE — approved acceptance baseline and operational evidence are absent.**

### 11.1 Evidence boundary and inspected sources

Read-only inspection on `phase-2-engine-map` covered:
- `lib/features/editor/exam_editor_page.dart` — capture orchestration, page presentation, element rendering and print/share hand-off.
- `lib/data/exam_pdf_export_service.dart` — PDF composition, image placement, project attachment and file publication.
- `lib/models/exam_document.dart` — page dimensions and output-related document settings.
- `lib/widgets/exam_paper_template.dart` — fixed template, typography, text-slot fitting/clipping and logo rendering.
- `test/exam_pdf_export_integration_test.dart` — authored service-level output/round-trip assertions.
- Existing L1/L2 findings in this plan and the shared-system register.

No generated PDF was produced or inspected; no tests, builds, runtime sessions, printer dialogs, device checks or physical print trials were run. Source observations below therefore do not claim measured output defects or successful operational behavior.

### 11.2 Source-backed output-quality observations

| Quality dimension | Source evidence | L3 implication |
|---|---|---|
| Page geometry and media | Editor preview is fixed at a 595×842 logical frame; `ExamPage` stores width/height, but the export service creates every output page as A4 with zero margins | Mixed/custom page size, orientation and page-box fidelity are not established |
| Raster fidelity | Each visible page is captured as PNG from a `RepaintBoundary`; capture targets 2480 px width with a pixel-ratio clamp of 1–10; PDF places each image with `BoxFit.contain` | A nominal capture target exists, but effective DPI, sharpness, scaling, whitespace and parity have not been measured |
| Text, RTL and fonts | Template text uses `NotoKufiArabic`, RTL direction, adaptive font shrinking and clipping to fixed slots; page content is rasterized with the widget tree | Glyph coverage, shaping, bidi, diacritics, line breaks, minimum readable size and clipping outcomes are unverified |
| Math/chemistry/matrix/geometry | Editor renders these through widget/custom-paint paths; math has a textual fallback; chemistry/matrix parse failures also fall back to text | Semantic fidelity, fallback visibility, formula correctness and vector quality lack output-level proof |
| Images, logos and PDF backgrounds | Preview uses local file/image widgets; payload collection embeds only locally existing paths and silently skips missing paths | Missing/corrupt asset behavior, color/orientation fidelity, source-PDF retention and output completeness are unverified |
| Headers, watermark and template | Fixed background artwork and text slots are composed in the editor; watermark is conditionally rendered in the page widget | Preview/export parity and template positioning across devices and output media are unverified |
| Page order and completeness | Editor iterates the current page list and captures one image per page; the authored test uses two supplied PNGs | Correctness under maximum page count, empty/overflowing content, long content and page-boundary cases is not evidenced |
| Portable/editable payload | PDF receives a JSON attachment with document data and best-effort asset bytes; test checks one asset round-trip | Attachment interoperability, schema evolution, complete asset restoration and external-reader compatibility are not established |
| Print behavior | Print callback returns the already-created bytes and ignores its requested page format | Paper-size negotiation, fit/scaling, orientation, duplex/color and printer-specific parity are unverified |
| Reliability and resource limits | All page PNGs are accumulated, PDF bytes are materialized and read back; direct timestamped file write is used | Large-document memory ceiling, interrupted-write behavior, artifact integrity and recovery are unmeasured |
| Diagnostics and user outcome | Generic catch presents an error string; share/print completion is not classified in the inspected path | Actionable diagnostics, cancellation distinction, completion receipts and support traceability are not established |

### 11.3 L3 evidence matrix

| Evidence class | Required proof before technical acceptance | Current status |
|---|---|---|
| Output correctness | Independently inspectable output proving page count/order, page boxes, no missing/duplicated content and no unintended clipping | NOT PROVIDED |
| Visual fidelity | Preview-to-PDF comparison across representative content: Arabic/RTL, long text, math, chemistry, matrices, geometry, images, logos, watermarks and imported backgrounds | NOT PROVIDED |
| Typography/accessibility | Font/glyph coverage, shaping, fallback visibility, readable-size and contrast criteria; text extraction/selectability only if required by approved product scope | NOT DEFINED / NOT PROVIDED |
| Determinism/revision | Repeated output from the same accepted revision yields equivalent content; stale/dirty candidate rejection and exact revision traceability are proven | NOT PROVIDED |
| Print acceptance | Defined media/scaling policy plus representative platform/printer evidence; physical print parity where required by approved scope | NOT DEFINED / NOT PROVIDED |
| Resource/performance | Approved maximum document/page/resource profile, peak-memory and duration limits, and evidence at the declared boundary | NOT DEFINED / NOT PROVIDED |
| Failure/recovery | Evidence for missing/corrupt resources, render failure, disk-full/partial write, cancellation, share/print failure and non-destructive source preservation | NOT PROVIDED |
| Portability/interoperability | Attachment extraction/restoration, asset integrity, schema/version handling and behavior in supported PDF readers | PARTIAL AUTHORED TEST ONLY; NOT EXECUTED |
| Diagnostics/traceability | Stage-specific outcome/error records correlated to exact source revision and output artifact | NOT PROVIDED |

### 11.4 Acceptance architecture — unresolved authority, not invented thresholds

L3 acceptance must be expressed as measurable criteria with an accountable approving authority and reproducible evidence. The audit does **not** invent numeric thresholds or assume that raster output, selectable text, physical printing, supported device matrix or maximum document size has already been approved.

The later acceptance baseline must explicitly decide:
1. Supported page sizes/orientations and whether mixed-size documents are in scope.
2. Required visual parity and permissible clipping, scaling, whitespace and raster-resolution tolerances.
3. Required Arabic/RTL, font, glyph, math, chemistry, matrix, geometry and asset fidelity.
4. Whether PDF text/vector selectability is required or raster pages plus the editable attachment are acceptable.
5. Supported PDF readers, operating systems, printer/media capabilities and whether physical print trials are mandatory.
6. Maximum pages, content density, asset sizes, memory/time budgets and behavior at the declared limits.
7. Repeatability, accepted-revision traceability, cancellation, failure recovery, artifact cleanup and source non-destruction.
8. Required diagnostic detail, evidence retention and acceptance sign-off authority.

These are acceptance questions and evidence obligations only. They are not contracts, OERs, implementation tasks or approval to execute verification.

### 11.5 L3 verdict

**L3 = NOT ASSESSABLE.** The source shows a raster capture route and a narrow portable-PDF service test design, but there is no approved quantitative output/operational acceptance baseline and no executed or independently inspected output, platform or printer evidence. The authored test is unexecuted and does not cover visual fidelity, operational limits or print outcomes. Accordingly, production/output acceptance is **NOT ESTABLISHED**; no measured defect is asserted solely from the absence of evidence.

### 11.6 Round 4 boundary and next

- L3 quality dimensions and evidence classes: mapped.
- Source-backed observations: recorded separately from unmeasured outcomes.
- Quantitative thresholds and acceptance authority: explicitly unresolved.
- L3 verdict: NOT ASSESSABLE.
- Next: Round 5 — reconcile L1/L2/L3, classify carry-forward obligations and adjudicate bounded audit closure.

No contracts, OERs, schemas, implementation, refactoring, tests, CI, builds, runtime/device checks, PDF generation/inspection, printer dialogs or physical print trials were authorized or performed.

**Progress: 4/5 rounds = 80%.**


## 12. Round 5 — L1/L2/L3 reconciliation and bounded audit adjudication

**Status: ROUND 5 COMPLETE / 5. Bounded audit disposition: CLOSED WITH OPEN TECHNICAL FINDINGS. Technical/system closure: NOT GRANTED.**

### 12.1 Reconciled level verdicts

| Level | Question answered | Final verdict | Meaning |
|---|---|---|---|
| L1 — ownership/boundaries | Who owns output responsibilities and who supplies authoritative inputs? | **PARTIAL** | Target ownership is identified, but implementation boundaries and required authority hand-offs are not established |
| L2 — workflows/integration | Are accepted source, revision, layout, semantic projections, assets and output lifecycle integrated end to end? | **NOT MET** | Inspected path is editor-coupled raster capture with missing authoritative cross-system hand-offs and lifecycle guarantees |
| L3 — operational/output acceptance | Is output quality and operational fitness proven against an approved measurable baseline? | **NOT ASSESSABLE** | Baseline and independent runtime/output/print evidence are absent |

These are independent verdicts, not a maturity score. L2 does not inherit L1's partial status; L3 does not turn into a failure verdict merely because evidence is absent. The aggregate technical status is **NOT READY / NOT ACCEPTED**.

### 12.2 Boundary reconciliation — no level leakage

- L1 owns the allocation of authority and responsibility: PDF & Print owns canonical output composition, output artifact lifecycle, page-box/output mapping, output resource/font handling, print hand-off and output fidelity acceptance. It consumes upstream authorities; it does not replace them.
- L2 owns the correctness of hand-offs and lifecycle sequencing: exact admitted Document Core candidate, exact Persistence revision, Page Flow layout/continuation result, E1–E5/E7 semantic projections, E6 managed asset resolution, and coherent artifact/print/share/failure lifecycle.
- L3 owns proof and acceptance: approved criteria, measurable limits, reproducible evidence and sign-off. L3 does not define upstream ownership or invent implementation contracts.
- UI initiates and presents; it is not source-of-truth renderer. Platform print/share adapters execute hand-offs; they do not define document semantics.
- Export/print is an output action. Do not silently model it as a document mutation command. Command & History involvement is limited to the applicable user-intent/operation lifecycle, if its approved architecture requires it.

### 12.3 Consolidated obligation register by accountable owner

| Accountable owner | Carry-forward obligation | Evidence/closure condition |
|---|---|---|
| Document Core | Supply an exact admitted immutable candidate and admission decision/receipt to output | Output source is demonstrably the admitted candidate; no editor-local substitute |
| Persistence | Supply the exact committed revision/snapshot and reconcile dirty or in-flight save state | Candidate and revision are bound and traceable; stale/uncommitted source cannot be silently exported |
| Page Flow | Supply authoritative page assignment, geometry, fragmentation and continuation mapping | Exported page sequence and placement correspond to the authoritative layout result |
| E1 | Supply canonical page-space geometry/placement projection and units | Geometry mapping to output page boxes is explicit and evidenced |
| E2 | Supply text, shaping, RTL/bidi and font requirements/projection | Arabic and multilingual rendering evidence meets approved criteria |
| E3 | Supply typed math/matrix projection | Representative formulas/matrices render correctly or fail visibly under approved policy |
| E4 | Supply canonical geometry/vector projection | Geometry fidelity and scaling are demonstrated |
| E5 | Supply typed chemistry projection | Formula, symbols and layout fidelity are demonstrated |
| E6 | Supply managed asset identity, bytes and metadata through an authoritative resolver | Missing/corrupt assets are detected and handled by explicit policy; integrity is verifiable |
| E7 | Supply question/part/content hierarchy, marks, numbering and semantic order | Output ordering and semantic completeness match the authoritative structure |
| PDF & Print | Own composition, page boxes, renderer/resource strategy, artifact construction/publication, output diagnostics, print policy and fidelity acceptance | Coherent revision-bound output path, artifact lifecycle and approved acceptance evidence |
| Command & History | Preserve applicable user intent/operation lifecycle without taking ownership of output composition or treating export as document mutation | Export/print lifecycle association is explicit only to the extent required by approved architecture |
| Editor/UI | Initiate output request and present progress/result/cancellation without supplying canonical content semantics | UI is not a hidden source of output truth |
| Platform adapters | Execute print/share request and expose supported outcomes/capabilities | Adapter outcomes are reconciled; physical print claims require actual evidence |
| Product/acceptance authority (to be designated/confirmed) | Approve supported formats, devices, quality thresholds, resource budgets, required PDF semantics and sign-off criteria | A versioned, approved and measurable acceptance baseline exists |

This table assigns responsibility at the architectural boundary; it does not create or approve contracts, schemas, OERs or implementation work.

### 12.4 Cross-level dependency and non-substitution rules

1. L1 ownership statements do not prove L2 integration.
2. L2 happy-path execution does not prove L3 output quality or operational acceptance.
3. A service-level PDF signature/page-count/attachment test cannot substitute for editor orchestration, exact-revision binding, Page Flow or semantic projection evidence.
4. A successful visual sample cannot substitute for artifact atomicity, missing-resource policy, failure recovery or print adapter evidence.
5. A print dialog opening cannot prove physical print fidelity or completion.
6. The editable JSON attachment is not a substitute for canonical PDF page correctness or semantic/vector output unless the product acceptance authority explicitly approves that output model.
7. Missing evidence is classified as NOT PROVIDED/NOT ASSESSABLE, not as a measured defect. Source-level divergences remain recorded as findings.

### 12.5 Closure blockers versus deferred implementation/verification obligations

**Prevent technical/system closure now:**
- L1 remains PARTIAL: implementation-level ownership hand-offs and concrete output boundary are not established.
- L2 is NOT MET: accepted revision, Page Flow, semantic engine projections, managed assets and robust artifact/print lifecycle are not integrated/evidenced.
- L3 is NOT ASSESSABLE: acceptance baseline and independent evidence do not exist.

**Permitted to carry forward after bounded audit closure:**
- Contract/OER/schema design and implementation of each owner hand-off.
- Renderer strategy decision (raster/vector/hybrid) and semantic projection adapters.
- Managed asset resolver and missing/corrupt resource policy.
- Atomic publication, cleanup, cancellation, retries, diagnostics and resource limits.
- Execution and expansion of tests, CI/build/runtime checks, PDF inspection, cross-platform/PDF-reader checks and physical print trials.
- Product decisions and quantitative thresholds listed in §11.4.

These are not optional in the sense of being technically satisfied; they are deferred obligations that must be placed into their owners' future authorized workstreams. No obligation is marked done by this audit.

### 12.6 Final adjudication

**PDF & Print bounded functional audit: CLOSED.** All five planned audit rounds are complete, source evidence and limitations are recorded, level verdicts are explicit, ownership/carry-forward obligations are mapped, and no further audit-only question remains necessary to state the current disposition.

**PDF & Print technical/system status: OPEN — NOT READY / NOT ACCEPTED.** L1 PARTIAL, L2 NOT MET, L3 NOT ASSESSABLE. The audit closure must not be represented as implementation completion, production readiness, output quality approval or print certification.

The audit can be reopened only if new source evidence changes a finding, a material scope/authority decision changes, or an authorized verification result requires adjudication. Future implementation and verification belong to separately authorized workstreams; they are not part of this audit closure.

### 12.7 Authorization boundary and final progress

No contracts, OERs, schemas, implementation, refactoring, tests, CI, builds, runtime/device checks, PDF generation/inspection, printer dialogs or physical printing were performed or authorized.

**CS-04 audit progress: 5/5 rounds = 100%.**
**Track disposition: bounded audit CLOSED; technical/system closure NOT GRANTED.**
