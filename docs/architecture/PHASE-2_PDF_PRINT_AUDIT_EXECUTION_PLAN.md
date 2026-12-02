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
