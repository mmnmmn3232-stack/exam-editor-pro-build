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
