# Phase 2 — Cross-Engine Coordinate, Unit & Angle Contract Review

**Date:** 2026-11-19  
**Branch:** `phase-2-engine-map`  
**Status:** Cross-engine review draft; proposals are not approved decisions. No production code or schema migration is authorized.

## 1. Review scope and source evidence

This review reconciles the current research in:
- `PHASE-2_PAGE_CANVAS_ENGINE_RESEARCH.md`
- `PHASE-2_ENGINE_MAP_RESEARCH.md`
- `PHASE-2_GEOMETRY_ENGINE_RESEARCH.md`
- `PHASE-2_GEOMETRY_INTERSECTION_TEST_MATRIX.md`
- `PHASE-2_TEXT_ENGINE_RESEARCH.md`
- `PHASE-2_TEXT_ENGINE_RTL_PDF_SHAPING_RESEARCH.md`

Verified legacy constraints from the repository audit:
- `ExamPage` defaults to 595 × 842 logical units.
- `ExamElement` stores page-local x/y/width/height values; a model comment describes these as logical A4 points.
- Existing documents serialize page and element values into JSON with a schema version.
- The inspected generic PDF-import path normalizes imported pages around 595 × 842 points.
- Existing values must not be silently reinterpreted or rescaled on load/save.

The research does not yet establish one approved canonical origin/axis/unit/angle contract shared by all engines.

## 2. Proposed canonical page frame — pending approval

**Proposal P1:** Use a finite page-local frame with:
- origin at the top-left of the page;
- +X to the right;
- +Y downward;
- coordinates stored in page-space, independent of viewport, device density, zoom, UI directionality and page placement in a multi-page workspace.

Rationale: this aligns the page frame with the existing Flutter screen-oriented geometry PoC and makes page element bounds intuitive. It does not make Flutter's screen coordinates canonical: the page frame remains independent and is mapped through an explicit camera transform.

**Not approved:** This is a review proposal only. Document Core and PDF & Print must confirm it before implementation.

## 3. Proposed canonical units and precision — pending approval

**Proposal P2:** Use PDF points as the canonical persisted page-space unit (72 points per inch), represented as finite IEEE-754 double values. Define physical paper presets from exact millimeter dimensions and convert once using:

`points = millimeters × 72 / 25.4`

For ISO A4 portrait, the resulting dimensions are approximately 595.2755906 × 841.8897638 points (commonly displayed as 595.28 × 841.89). Text font sizes remain typographic points; they are not element geometry or viewport pixels, even though the numeric unit name is also “point”.

Rules proposed:
- retain full double values in memory and during calculations;
- do not round during pointer movement, camera transforms or intermediate layout;
- define serialization rounding/precision only after round-trip and PDF MediaBox tests;
- reject non-finite geometry at the document/engine boundary;
- distinguish page-space values, viewport logical pixels and physical screen pixels in APIs/types.

**Not approved:** The Page & Canvas paper-unit note recommends PDF points but explicitly leaves approval to cross-engine review.

## 4. Legacy compatibility and migration

**Proposal P3:** Treat legacy 595 × 842 page dimensions and all existing element x/y/width/height values as a legacy coordinate profile. Loading and saving an unmodified legacy document must preserve those values exactly (or preserve their serialized representation) and must not silently rescale them to exact A4.

A future explicit migration may map the legacy profile to exact physical A4, but only after:
- the migration is versioned and reversible or backed by a preserved source snapshot;
- element positions, sizes, page backgrounds and imported PDF placement are compared before/after;
- PDF MediaBox and printed output are validated;
- old documents remain readable through a compatibility adapter.

Imported PDF pages currently normalized around 595 × 842 require a separate compatibility case; do not assume every legacy page was authored as ISO A4.

## 5. Mathematical construction frame and angle conventions

A single coordinate frame should not be forced on every algorithm. Use explicit transforms:

- **Canonical page frame:** proposed top-left origin, +X right, +Y down.
- **Local mathematical construction frame:** proposed +X right, +Y up, used only inside algorithms whose definitions assume standard Cartesian orientation.
- **Viewport frame:** Flutter local logical pixels after camera/workspace transforms; never persisted.
- **Physical device frame:** device pixels; renderer concern only.

For a page of height H, the proposed page-to-math reflection is:
`x_math = x_page`
`y_math = H - y_page`

The inverse is the same reflection. A reflection reverses orientation. Therefore:
- unoriented topology classifications (none/point/twoPoints/overlap) must remain unchanged;
- signed orientation, cross-product sign, polygon winding, left/right and signed angles reverse sign under this transform;
- an arc that is counter-clockwise in the Y-up mathematical frame appears clockwise when viewed in the Y-down page frame;
- conversion must be performed by one shared adapter, not ad hoc sign flips in each renderer.

**Proposal P4:** Define mathematical positive angle as counter-clockwise in the Y-up local frame; define page-space positive visual sweep separately as clockwise. Store an arc's semantic center/radius/start/sweep in a documented frame, and include that frame in the type/API contract. Never serialize an ambiguous angle with no frame/unit declaration.

Angle units:
- radians internally for geometry algorithms;
- degrees only at explicit UI/input/output boundaries;
- conversion functions must be named and tested;
- Dart typedef aliases such as `Rad` and `Deg` do not provide runtime type safety, so wrappers/value types or strict API naming should be considered.

**Not approved:** Geometry PoC currently uses +Y-down screen coordinates for positive arc sweep, while geometry_kit Arc documents mathematical counter-clockwise sweep. These are incompatible without the explicit reflection adapter above.

## 6. Cross-engine responsibilities

| Concern | Owner | Contract boundary |
|---|---|---|
| Page dimensions, physical preset, legacy profile | Document Core | canonical page metadata and migration version |
| Page origin/axes and page-space geometry | Document Core + Geometry | shared coordinate definitions; Geometry consumes typed page/local frame |
| Camera, viewport and pointer conversion | Page & Canvas | page↔viewport transform; never changes persisted page geometry |
| Shape construction/intersection | Geometry | pure geometry in declared frame; no viewport state |
| Text runs, paragraph direction and text metrics | Text | receives page-space constraints and explicit paragraph direction; does not own page coordinates |
| PDF page boxes and vector/text output | PDF & Print | maps canonical page frame to PDF user space and sets MediaBox from physical page dimensions |
| Asset placement and resolution | Assets + Document Core | stable asset ID and page-space placement; no temporary path as canonical identity |

RTL UI directionality and paragraph direction must not mirror page geometry. Text layout receives an explicit paragraph direction and width; it returns measured layout in the declared geometry unit. Font size, line height and baseline metrics require a documented conversion into page-space dimensions.

## 7. Transform pipeline proposal

The intended conceptual pipeline is:

1. Engine-local mathematical geometry ↔ canonical page-space (explicit local-frame transform).
2. Canonical page-space ↔ workspace scene (page offset only; separate from page-local coordinates).
3. Workspace scene ↔ viewport logical pixels (camera scale/translation).
4. Viewport logical pixels ↔ device pixels (Flutter/device density).

PDF output consumes canonical page-space directly through its own output adapter. It must not consume camera or device transforms. PDF page MediaBox must represent physical page dimensions.

## 8. Required contract decisions and owners

| ID | Decision | Proposed direction | Required reviewers | Status |
|---|---|---|---|---|
| P1 | Page origin and axes | top-left, +X right, +Y down | Document Core, Page & Canvas, PDF | open |
| P2 | Canonical page unit | PDF points, double precision | Document Core, Page & Canvas, PDF, Text | open |
| P3 | Legacy 595×842 handling | preserve exact legacy values; explicit migration only | Document Core, PDF | open |
| P4 | Mathematical angle frame | Y-up local frame, CCW radians; explicit reflection adapter | Geometry, Page & Canvas, PDF | open |
| P5 | Arc serialization frame | frame-declared semantic values; no ambiguous raw sweep | Geometry, Document Core | open |
| P6 | Numeric precision/rounding | no intermediate rounding; define serialization precision from tests | Document Core, Geometry, PDF, Text | open |
| P7 | Text metrics conversion | explicit font/line metric mapping into page units | Text, Page & Canvas, PDF | open |
| P8 | PDF page mapping | PDF MediaBox from physical page dimensions, independent of viewport | PDF & Print, Document Core | open |

## 9. Required acceptance tests before approval

- Page origin/axis fixtures for all four corners and center; RTL locale must not mirror page axes.
- Page↔math reflection round-trip and sign reversal for orientation, winding and signed angles.
- Intersection classification invariance under reflection.
- Camera round-trip at multiple scales/translations and multi-page offsets; no document mutation.
- Physical-unit conversion for A3/A4/A5 and landscape swaps with bounded conversion residual.
- Legacy 595×842 load/save exact preservation and explicit migration comparison.
- PDF MediaBox matches physical page dimensions and is independent of viewport zoom/pan.
- TextPainter measurement, line metrics and PDF text output map to the same page-space constraints; Arabic/bidi direction remains explicit and independent of UI direction.
- Serialization round-trip preserves geometry within a declared bound and never changes topology classification.

All tests above are requirements only; none are represented as executed by this review.

## 10. Gate status

This review has reconciled the existing engine documents and made conflicts explicit. It has **not** approved P1–P8. Approval requires named cross-engine review and legacy/PDF/Text evidence. Until then:
- no canonical coordinate migration;
- no package selection based on angle conventions;
- no production geometry implementation;
- no Phase 2 closure and no Phase 3 start.


## 11. Legacy Document Core and PDF & Print cross-check

The engine-map audit adds important constraints to the proposed contract:

### Document Core
- Current `ExamDocument` carries a schema version and stores page data/settings in a JSON payload in SQLite.
- `ExamPage` stores width/height, imported-PDF marker and flat element list; `ExamElement` stores type/content, x/y/width/height and style/group metadata.
- The legacy page defaults are 595 × 842 logical units; a model comment calls them logical A4 points, but they are rounded approximations.
- A typed question model and page-fragment model are research/PoC directions, not an approved replacement schema. Existing flat elements and grouped segments must remain readable and preserved.
- Consequently P2/P3 cannot be applied by simply changing the page dimensions or rewriting x/y values. A versioned compatibility adapter is required.

### PDF & Print
- The current export captures the rendered page as an image and embeds it in a PDF, while also carrying an editable project payload. It is a functional visual raster export, not proof of vector/text PDF fidelity.
- The proposed PDF PoC explicitly calls for Arabic RTL text, selectable text, math, geometry, image and multiple pages; compare text extraction, font embedding, vector sharpness, page dimensions, image handling, file size, memory and physical print.
- The current research does not yet establish that PDF MediaBox exactly follows physical A4 dimensions, nor that PDF text shaping/metrics match the Flutter TextPainter preview.
- The PDF engine must render from canonical document data and must not depend on a captured editor viewport, zoom or pan. This is a target contract, not the current implementation.

### Cross-engine implications
- P2 (PDF-point canonical units) remains a proposal because existing persisted values are legacy logical units and current PDF output is raster-based.
- P3 (legacy preservation) is mandatory before any coordinate migration.
- P7 (Text metrics) remains open until the same Arabic/mixed-script corpus is measured in Flutter and exported through the selected PDF shaping path.
- P8 (PDF mapping) remains open until MediaBox, vector/text output, font embedding, extraction and print checks are evidenced.
- No existing raster export or TextPainter measurement should be described as proof that these gates pass.


## 12. Source-backed disposition of P1–P8 (2026-11-19)

This section supersedes any reading of the earlier proposals as near-approved. It is based on direct inspection of `lib/models/exam_document.dart`, `lib/features/editor/exam_editor_page.dart`, `test/exam_document_test.dart`, `test/engine_poc/text_rtl_poc_test.dart`, the Text Engine research notes, and `pubspec.yaml`. Static inspection only; no test command or Android/PDF runtime was executed.

### Directly verified implementation facts

1. `ExamPage` stores `width` and `height` as doubles, defaults to 595.0 × 842.0, and serializes those numbers directly. `ExamElement` stores x/y/width/height as doubles. Neither model stores an explicit coordinate-unit ID, origin, axis direction, or coordinate-frame version.
2. `ExamDocument` has `schemaVersion` default 1 and stores pages/sheet settings as JSON in `document_json`. `fromMap` reads page dimensions and element coordinates directly (with defaults for missing page dimensions); `toMap` JSON-encodes the values. Existing tests cover ordinary model round-trip and one imported-page case, but do not cover arbitrary fractional values, old page dimension variants, numeric boundary values, migration, or byte-identical JSON preservation.
3. The current export iterates the on-screen page, captures its `RenderRepaintBoundary` as PNG, then adds that image to a `pw.Page(pageFormat: PdfPageFormat.a4)` using `BoxFit.contain`. The output is a fixed-A4 raster page, not a vector/text renderer derived directly from canonical page dimensions. The PDF also carries an editable project JSON attachment, which preserves a recovery payload but does not change the visual page into vector output.
4. Generic PDF import computes `scaleX = 595 / sourcePage.width` and `scaleY = 842 / sourcePage.height`, then maps extracted text bounds into that legacy-sized frame. This is explicit normalization to the legacy 595×842 coordinate space, not exact physical-page preservation. Imported visual page backgrounds are handled separately.
5. The text RTL PoC sets `TextDirection.rtl` and `TextAlign.right` in test widgets and TextPainter. Current `ExamElement` has text alignment but no persisted paragraph direction, text-run model, font family, line-height, baseline or shaping metadata. The Text Engine notes identify these as product-owned model/contract work. The current PDF export rasterizes the page, so it does not validate PDF text shaping or selectable text.
6. Project SDK constraint is Dart `>=3.4.0 <4.0.0`; any future shaping/camera dependency must be checked against that actual constraint rather than assuming a newer SDK.

### P1–P8 decision register

| ID | Source-backed disposition | What can be settled now | Remaining evidence / owner |
|---|---|---|---|
| P1 Page origin and axes | **OPEN — do not approve yet** | Existing element coordinates are page-local in usage, but model data does not encode origin or axis direction. | Inspect every placement, paint, hit-test and import path; Document Core + Page & Canvas must approve top-left/+X-right/+Y-down and add contract tests. |
| P2 Canonical page unit | **OPEN — PDF points not approved** | Legacy values are persisted as untyped doubles; 595×842 is the active default and import normalization target. | Compare legacy documents, physical mm presets, renderer and PDF output; decide whether to keep legacy logical units or introduce a versioned canonical unit. Document Core + PDF + Text sign-off. |
| P3 Legacy preservation | **APPROVE AS A NON-DESTRUCTIVE REQUIREMENT ONLY** | Never silently reinterpret or rescale existing width/height/x/y/width/height values. Current schema v1 values must remain readable. | This is not approval of a migration. Add fractional-value and representative legacy fixture round-trips; specify schema-version adapter and explicit opt-in migration before any conversion. |
| P4 Mathematical angle frame | **OPEN — defer implementation contract** | No persisted geometry/arc model currently establishes an angle convention. | Geometry must specify local frame, signed-angle and reflection behavior; Page & Canvas/PDF approve adapters and tests before arc tools. |
| P5 Arc serialization frame | **DEFERRED — no current document field to approve** | Current ExamElement schema has no typed arc/angle payload. | Define only when typed geometry entities are designed; serialize frame and angle unit explicitly, with schema version. |
| P6 Precision and rounding | **OPEN — double is storage representation, not a precision policy** | Values are represented as Dart doubles and JSON numbers; there is no finite-value validation or documented rounding bound in the model. | Define finite/range validation, calculation precision, JSON round-trip bound and PDF conversion error from tests. Do not round during interaction. |
| P7 Text metrics and direction | **OPEN — partial PoC only** | RTL TextPainter/TextField examples explicitly set RTL direction; this is not a persisted text contract and does not prove PDF parity. | Define paragraph direction, run/style model, font resolution, line metrics and page-unit mapping; run same corpus through preview and PDF shaping/export. Text + Document Core + PDF. |
| P8 PDF page mapping | **BLOCKED BY CURRENT EXPORT DESIGN** | Current visual export is fixed A4 and rasterized from the widget; embedded project payload is a separate recovery channel. | PoC must render from canonical document data, use page-specific physical dimensions/MediaBox, and test vector/text, fonts, extraction, images, file size and physical print. PDF & Print + Document Core. |

### Updated architectural conclusion

- Do not adopt PDF points as canonical persisted units in this phase. The legacy model and current PDF output do not yet establish a safe conversion path.
- Treat P3 as a preservation invariant, not as a migration approval.
- Keep P1/P2/P4/P6/P7 open; defer P5 until a typed geometry schema exists; P8 is blocked until the PDF renderer is redesigned and evidenced.
- The fixed-A4 raster export is an existing behavior that must be preserved as a compatibility path until a separately validated replacement exists; it is not the target architecture.
- No production code, schema, dependency, migration or PDF export behavior was changed by this review.


## 13. Required source-backed fixtures before any P1–P8 approval

These tests are the minimum evidence gap revealed by the source audit. They are specifications only and have not been implemented or executed.

### Document Core / P2 / P3 / P6
- Load representative schemaVersion 1 fixtures with page sizes 595×842, fractional custom dimensions, imported-PDF dimensions, and missing width/height fields.
- Round-trip fractional positive and negative element positions, fractional dimensions, and fontSize through ExamDocument.toMap/fromMap and SQLite save/reopen; compare numeric values and serialized output under an explicitly chosen equivalence rule.
- Confirm no silent conversion from 595×842 to 595.2755906×841.8897638.
- Confirm non-finite values are rejected at the correct boundary before persistence; determine explicit policy for negative width/height and out-of-page elements.
- Test explicit migration on a copy of a legacy fixture only; compare all element bounds, grouped question fragments, logos/assets and imported backgrounds.

### Page & Canvas / P1 / P4 / P6
- Trace all creation, paint, hit-test, drag, resize, snapping and import coordinate paths; assert they use the same page-local frame.
- Verify page↔viewport↔page round-trip over representative scales/translations and multi-page offsets.
- Verify RTL locale changes text direction only and never mirrors page geometry.
- Verify reflection changes signed orientation/winding as specified but preserves unoriented intersection classification.
- Do not set numeric tolerances until the page unit and precision policy are approved.

### Text / P7
- Persist and restore explicit paragraph direction for RTL, LTR and mixed-script cases.
- Compare TextPainter line count, line metrics, baseline, wrapping and bounds using the actual bundled font against exported PDF output.
- Test Arabic diacritics, punctuation, neutral-leading text, nested Latin runs, Arabic/Latin numerals, equations, caret/selection and IME composition.
- Verify font fallback and license/embedding behavior.

### PDF & Print / P8
- Inspect generated PDF page boxes for A4, custom, imported and landscape pages; compare MediaBox to physical dimensions.
- Verify output independent of editor zoom, pan, device pixel ratio and viewport size.
- Compare raster compatibility output with a canonical renderer; measure vector sharpness, selectable/searchable text, embedded fonts, extraction order, image resolution, page breaks, file size and memory.
- Print physical samples at 100% scale and check page dimensions, clipping, margins and line placement.

**Gate:** P2/P6/P7/P8 cannot be approved by source inspection alone. They require executed model, Android, PDF and print evidence. P1/P4 require source trace plus transform/reflection tests. P3's preservation invariant remains in force immediately, while any migration remains separately gated.


## 14. Legacy fixture suite added (2026-11-19)

Added source-shaped schema-v1 fixture files under `test/fixtures/legacy_documents/`:
- default dimensions omitted (model fallback 595×842);
- custom page dimensions and fractional element geometry/font size;
- one imported PDF page normalized to 595×842 with background path and extracted text;
- two imported PDF pages with order and per-page elements preserved.

Added `test/legacy_document_fixtures_test.dart` with model round-trip, repeated JSON round-trip, imported page and multipage assertions. Added PDF format baselines: create an A4 page with the same `pdf` package A4 page format used by the editor export and inspect the saved page bounds with Syncfusion; separately save/reopen a custom-size PDF page and inspect dimensions.

**Provenance limitation:** These are synthetic, source-shaped regression fixtures, not extracted historical SQLite rows. No actual production database backup was available. The fixture README states this explicitly.

**Coverage limitation:** The map round-trip test is not a real SQLite integration test. The A4 baseline test reproduces the current PDF page-format behavior but does not invoke the private editor export method, capture a Flutter RenderRepaintBoundary, compare rendered page pixels, or exercise the platform print dialog. Imported-PDF source extraction/normalization is also not run end-to-end. These remain unverified integration gates.

The Flutter CI workflow now includes `phase-2-engine-map` in push and pull-request branch filters. A workflow run has not yet been observed for this branch; no test pass is claimed.