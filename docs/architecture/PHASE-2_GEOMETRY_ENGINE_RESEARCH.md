# Phase 2 — Geometry Engine (E4) Candidate Research

**Updated:** 2026-11-29  
**Status:** Research retained; owner-approved functional scope and L1/L2/L3 boundaries appended below. Candidate evaluation remains open; no package selected or installed.  
**Scope:** A product-owned, dynamic 2D educational Geometry Engine for exam diagrams, geometric construction, constraints, dependent objects, measurement, editing and deterministic vector rendering. This is not a CAD product or a theorem/proof automation system. 3D is architectural preparation only before launch; operational 3D capabilities are post-launch work.

## 1. Purpose and scope

Geometry Engine owns the semantic representation and math of geometric content in exam papers:
- points, point labels, lines, line segments, rays, vectors (if required), angles and angle arcs;
- circles, arcs, ellipses, triangles, quadrilaterals, polygons and polylines;
- construction helpers: midpoint, perpendicular/parallel, bisectors, projections, intersections, triangle centers and similar derived calculations when needed by educational diagrams;
- measurement values and units, shape-specific bounds, containment, hit-test geometry and precise path generation;
- shape styling (stroke/fill/dash/opacity), mathematical annotations and rendering data;
- validity and degeneracy handling (coincident points, zero-length segments, collinear triples, invalid intersections).

Geometry Engine does not own:
- page viewport, zoom/pan, page coordinates, gesture arbitration, selection chrome or workspace (Page & Canvas);
- canonical document persistence/schema authority, command history or backup (Document Core);
- text shaping/label editing (Text Engine);
- generic asset storage/import lifecycle (Assets Engine);
- page-flow/question numbering/marks (Exam & Question Engine);
- PDF page export orchestration (PDF & Print), although it must provide vector paths/semantic geometry to renderers.

Canvas routes interactions and applies user gestures. Geometry Engine receives semantic geometry commands, calculates valid results, and supplies geometry/renderer adapters. Geometry data must remain semantic/vector—not flattened to screenshots.

## 2. Geometry diagram use cases

### Essential (first product scope)
- Create/edit points and point labels.
- Draw segment, line, ray, circle, arc, triangle, quadrilateral, polygon, and polyline.
- Set exact coordinates/lengths/radii/angles where useful.
- Move, delete, duplicate, style and reorder objects.
- Calculate length, angle, area, perimeter and basic intersection/containment.
- Snap to existing points/edges and show guides through Canvas integration.
- Render crisply at any zoom and in print/export.

### Approved current 2D capabilities
- Parallel/perpendicular construction tools.
- Midpoint, perpendicular foot, angle bisector, heights, medians and relevant triangle centers.
- Constrained points (on line/circle), dependent constructions and relation graphs.
- Dynamic diagrams where moving source points recomputes dependent objects while preserving applicable constraints and branch identity.
- Core 2D snapping, alignment, geometric validation, measurements, transformations, layers and groups.

### Explicitly excluded from the pre-launch product scope
- Loci and theorem/proof automation.
- CAD workflows and CAD document semantics.
- Projective/non-Euclidean geometry systems.
- Operational 3D construction, rendering, measurement, transformation or interaction.

Do not turn the exam editor into a full GeoGebra/CAD clone. The approved target is a complete dynamic 2D educational geometry editor for exam authoring, not a general-purpose mathematics or CAD suite.

## 3. Semantic model and contracts

Suggested conceptual model:
- **Point:** stable ID, document-space coordinates, label/style, optional constraint/source definition.
- **Line/Segment/Ray:** references to endpoints or a defining point/direction; distinction between finite and infinite extent must be explicit.
- **Circle:** center and radius or defining points; canonical representation avoids storing redundant contradictory values.
- **Angle:** vertex and two rays/arms or a stable defining triple; measurement convention (directed/undirected, reflex/non-reflex) explicit.
- **Polygon/Triangle:** stable vertex IDs/order; validate degeneracy/self-intersection policy.
- **Arc:** center/radius/start/end angle and sweep direction; angle units and normalized conventions explicit.
- **Derived construction:** typed operation + stable source IDs + parameters, not only a snapshot of resulting coordinates, if dynamic construction is approved.
- **Style:** independent from geometry and semantic type.
- **Label:** Text Engine-owned content/typography, Geometry-owned anchor and association.

Use stable IDs and references. Avoid duplicating point coordinates into every dependent object when dependency semantics are desired. For static diagrams, storing explicit geometric values is acceptable; the product must distinguish static objects from derived/constraint-based objects.

## 4. Numerical robustness

Geometry must be deterministic and robust near degeneracy:
- Define tolerances based on document units and scale of the geometry, not arbitrary screen pixels.
- Avoid exact floating-point equality for collinearity, parallelism, zero-length vectors and tangency.
- Use stable algorithms for line-line, line-circle, circle-circle intersections and polygon containment.
- Clearly represent no intersection, one tangent intersection, two intersections and degenerate inputs.
- Keep calculations in document coordinates. Canvas transforms are for rendering/hit testing and must not change geometry.
- Handle angle normalization, clockwise/counter-clockwise, wraparound and radians/degrees at typed boundaries.
- Preserve branch identity for two-point intersections if dependent constructions are supported, so dragging does not cause a point to jump between intersection branches.
- Include finite-value checks; reject NaN/infinite coordinates and unreasonable values before serialization/rendering.

## 5. Candidate libraries

### geometry_kit (Dart)
Current pub.dev documentation advertises immutable point/line/circle/ellipse/rectangle/triangle/polygon/quadrilateral/arc/ray/ring/capsule/polyline/Bezier/spline types, transformations, containment, intersections and triangle centers. The 1.x rewrite is a breaking redesign, and its documentation describes a MIT license.
**Strengths:** broad useful 2D primitive coverage; immutable value models; potentially reusable calculations; pure Dart and Flutter-compatible.
**Risks:** verify edge-case numerical behavior, intersection semantics/tolerances, angle convention and API stability; its shape model may not represent our semantic constraints/derived constructions; tests in package do not establish product correctness.
**Disposition:** source-audited but not approved as correctness authority. No dependency installed; isolated helpers only remain a future possibility behind product-owned validation and tests.

### Ramanujan (Dart)
Documentation describes a pure-Dart vector geometry library with points, rectangles, circles, ellipses, affine transforms, line/arc/Bezier segments, analytical intersection operations, splitting, and overlap analysis.
**Strengths:** analytical methods and segment operations may be useful for precise vector rendering and geometry queries.
**Risks:** package maturity, API/version/license, required subset and robustness of intersection cases need verification; not an exam semantic model.
**Disposition:** excluded from the adoption shortlist pending verifiable source provenance and maintainer identity; retain only as a documented unverified reference, not an active challenger.

### Jet CAD 2D
The package describes a pure-Dart CAD document model with scene tree, entities, geometry stores, spatial index, picking/snapping, command-based undo, and a deterministic file format.
**Strengths:** potentially valuable algorithms for spatial picking, snapping and scene management.
**Risks:** CAD-oriented scene/document model may be too broad and could duplicate Canvas/Document Core ownership; package is very recent (0.7.x in research snapshot); investigate license, schema, migration and dependencies before prototype.
**Disposition:** reference/challenger for spatial algorithms; not a direct geometry engine fit.

### industrial_drawing_flutter / drawing_engine
Advertises 2D shapes, selection/move/resize/rotate, measurements, snapping, shape recognition, JSON and undo/redo.
**Strengths:** broad interactive drawing feature reference.
**Risks:** industrial drawing semantics and interaction model may not match school geometry; generic shape model; Canvas may duplicate selection/history ownership; package styling/architecture may be opinionated.
**Disposition:** feature reference only; do not adopt as primary Geometry Engine without a reversible prototype.

### mafs_flutter
Port of Mafs math visualization: graphing, functions, points, circles, ellipses, vectors, polygons, draggable points, transforms, pan/zoom and LaTeX labels.
**Strengths:** useful for coordinate graphing, function plots and visual math examples.
**Risks:** visualization-oriented rather than general exam geometry semantic model; package API/release maturity and compatibility to verify.
**Disposition:** potential specialized graph/plot renderer; not the core Geometry Engine.

### regula2 dynamic geometry
A Flutter dynamic-geometry app with construction dependencies, reversible commands, geometric constructions and advanced projective/non-Euclidean kernel.
**Strengths:** illustrates sophisticated construction graphs, reversible editing and branch-preserving intersection behavior.
**Risks:** scope is far beyond the current exam editor; complex projective kernel and theorem/proof capabilities are unnecessary for current product; integrating its document and interaction architecture would likely create ownership conflicts.
**Disposition:** architectural reference for future constraint/dependency concepts only; not a direct dependency candidate.

## 6. Recommended architecture

Keep Geometry Engine product-owned at the semantic/model boundary; selectively use vetted pure-Dart math utilities behind adapters.

Suggested conceptual components:
1. Geometry Schema — semantic types and stable references, versioned independently or via Document Core.
2. Geometry Kernel — calculations, intersections, measurements, validity, tolerance policy.
3. Construction Resolver — dependency graph for derived objects, if approved.
4. Geometry Hit-Test Adapter — shape-aware hit tests in document coordinates, called by Canvas.
5. Geometry Path Adapter — deterministic vector paths for Flutter Canvas and PDF renderer.
6. Geometry Label Anchors — positions/association only; text content and typography delegated to Text Engine.
7. Validation/Diagnostics — degenerate input warnings, invalid references, non-finite values, unsupported operations.

Avoid package-specific types in the canonical model. Use a thin adapter layer; if a package is replaced, stored exams and semantic geometry must not change.

## 7. Renderer and print requirements

- Every shape must have deterministic path/geometry output independent of camera zoom.
- Stroke widths, dash lengths and label offsets must have explicit semantics: page-space physical styling vs screen-space interaction styling.
- Canvas handles and selection outlines are not part of PDF output.
- Text labels use Text Engine and must be Arabic/RTL capable without geometry coordinate mirroring.
- Geometry PDF rendering should be vector where the PDF backend permits; raster fallback must be explicit and quality-tested.
- Angle arcs, arrows, point markers and labels must preserve their intended relative size/print behavior.
- Bounding boxes should be computed from semantic geometry; curved shapes require accurate or conservative bounds.
- Page clipping/export bounds are owned by Canvas/PDF integration.

## 8. Cross-engine integration

| Concern | Owner | Geometry Engine contract |
|---|---|---|
| Page and camera transform | Page & Canvas | Receives page/document coordinates, never viewport state |
| Selection and gestures | Page & Canvas | Supplies bounds and shape-specific hit-test/query methods; receives semantic edit commands |
| Text labels | Text Engine | Supplies anchor, association, label placement metadata; Text Engine owns content/shape/layout |
| Math labels | Math Engine | Supplies stable anchor/association; formula renderer owns math expression |
| Persistence/history | Document Core | Emits typed geometry mutations; no direct DB writes |
| PDF/print | PDF & Print | Supplies vector paths and physical dimensions, not screen-painted snapshots |
| Assets | Assets Engine | Only referenced images/markers if needed; geometry remains native vectors |
| Exam semantics | Exam & Question | Geometry objects can be embedded/referenced within question content without owning marks/question structure |

## 9. PoC corpus and test matrix (not executed)

### Primitive/measurement
- Point distance, vector arithmetic, segment length/midpoint.
- Angle between lines/rays and normalization across 0/360 wrap.
- Triangle area/perimeter/angles and classification.
- Circle circumference/area and radius/diameter consistency.
- Polygon area/centroid/convexity and self-intersection policy.
- Arc length and sector area, orientation/sweep.

### Intersections and degeneracies
- Parallel and coincident lines; vertical/horizontal lines; zero-length segment.
- Line-circle: zero, tangent, two intersections; segment/ray restrictions.
- Circle-circle: disjoint, tangent, two intersections, coincident circles.
- Collinear triangle points; repeated vertices; extremely small/large coordinates.
- NaN/Infinity rejection; numeric stability near tolerance boundary.
- Branch continuity of dependent intersections during point dragging, if dynamic constructions are supported.

### Editing/integration
- Drag source point and recompute dependent construction graph, if enabled.
- Shape-aware hit tests at multiple zoom levels using inverse camera transform.
- Snap to point/line/grid and stable snap behavior; Canvas owns screen threshold policy.
- Undo/redo preserves exact semantic object IDs and relations.
- Labels remain anchored and editable through Text Engine.
- RTL labels and PDF/vector export; renderer consistency between preview and print.
- Legacy generic shape/line/question content migration and round-trip.

### Performance
- Many primitives, labels and intersection queries on multi-page exams.
- Recompute only affected dependents after a source mutation.
- Spatial index candidate performance only when object counts justify it.
- Profile Android low/mid-tier devices; record frame time and memory.

No test has been executed. This corpus is a test plan for a later PoC.

## 10. Licensing and package risk

- Verify exact version license and transitive licenses using package metadata, repository license file and lockfile before adoption.
- Check API stability and maintainer/release history; recent major rewrites/new packages increase migration risk.
- Compare Flutter/Dart SDK requirements to the actual project toolchain.
- Audit dependency size, platform support and transitive packages.
- Adopt only through an isolated prototype and adapter; keep canonical data package-independent.
- Package availability/metadata and advertised feature descriptions are not runtime correctness evidence.

## 11. Preliminary decision

**Recommendation:** keep Geometry Engine's semantic model, validation, construction relationships, educational labels and export contracts product-owned. Do not select a geometry package at this stage. geometry_kit has completed a static source/test audit and is not approved as correctness authority. Ramanujan is excluded from the adoption shortlist because its published source repository cannot currently be verified. Any future package use must be isolated behind product-owned validation and tests. Do not import generic drawing or CAD document models as the canonical exam schema.

The initial product scope is a complete dynamic 2D educational geometry editor with the approved construction, constraint, dependency, measurement, transformation, validation, interaction and vector-rendering capabilities. Loci, theorem/proof automation, projective/non-Euclidean systems, CAD and operational 3D are excluded from the pre-launch scope. The only pre-launch 3D work is the non-operational architectural foundation assigned to L3 in the owner-approved scope below.

## 12. Source references
- geometry_kit: https://pub.dev/packages/geometry_kit
- geometry_kit API: https://pub.dev/documentation/geometry_kit/latest/
- Ramanujan: https://pub.dev/documentation/ramanujan/latest/
- Jet CAD 2D: https://pub.dev/packages/jet_cad_2d
- industrial_drawing_flutter: https://pub.dev/documentation/industrial_drawing_flutter/latest/drawing_engine/
- Mafs Flutter: https://pub.dev/documentation/mafs_flutter/latest/
- regula2: https://github.com/steveSuave/regula2

## 13. Open gates
- Confirm use cases with representative school geometry question corpus.
- Audit package license, maintenance, dependency tree, SDK constraints and algorithm tests.
- Select canonical static/dynamic construction boundary.
- Define shape schema, stable point/shape IDs, constraints/dependency graph and migration semantics.
- Verify numeric tolerances and edge cases through property/unit tests.
- Test vector output and Arabic label placement in PDF.
- Geometry research remains open until these are addressed or deferred with explicit reasons.


## 9. Numerical robustness policy — refined research

The kernel must distinguish **predicates** (decisions such as orientation, collinearity, intersection existence, inside/outside) from **constructions** (coordinates, distances, angles and intersection points). A predicate that controls topology must not silently rely on an arbitrary fixed epsilon or a raw floating-point equality check.


### 9.1 Practical policy
- Use double-precision floating point for document-space coordinates and ordinary measurement/construction values.
- Centralize tolerances by operation and document-unit scale; do not scatter literal epsilons across tools.
- Where feasible, make grid/entered decimal coordinates preserve exact input intent (e.g. decimal/quantized representation at input boundaries), but convert to doubles for rendering and ordinary calculations.
- Use robust/adaptive predicates for high-impact orientation/collinearity/intersection decisions if the normal floating estimate is near its error bound; exact arithmetic is not required for every measurement.
- Separate tolerance used for geometric equality/selection from mathematical classification tolerance. Viewport hit tolerance is screen-space and must be converted through Canvas scale; it must never redefine the actual geometry.
- Ensure a consistent boundary policy for point-on-edge and polygon containment.
- Explicitly model intersection outcomes: none, one point (including tangent), two points, overlap/coincident, or invalid/degenerate. Avoid bool-only APIs where the caller needs the result geometry.
- Reject or diagnose NaN/infinity and invalid dimensions at model boundaries.

### 9.2 Required degeneracy fixtures

The PoC test corpus must cover: coincident points; zero-length segments; parallel and coincident lines; near-parallel lines; collinear overlapping segments; endpoint touching; tangent line-circle and circle-circle; duplicate polygon vertices; collinear triangle; nearly collinear triangle at small and large coordinate scales; point exactly on polygon edge/vertex; clockwise/counter-clockwise winding; angles near 0/360 wrap; negative/zero radius; invalid/non-finite coordinates; and two-intersection branch identity if dependent construction is prototyped.

A fixed epsilon alone is not considered sufficient evidence of robustness. Adaptive or exact predicate techniques are an advanced kernel option, supported by established computational-geometry research. [Sources: Shewchuk robust predicates; filtered predicates research]


## 10. Static vs. dependent construction decision — superseded by owner approval

The earlier staged-static proposal is superseded. The approved current product scope requires a **dynamic 2D geometry model**:
- Geometric objects retain semantic types, stable identities and explicit parameters.
- Derived constructions retain typed operation provenance and stable references to their source objects.
- The dependency graph is operational in the current 2D product scope; changing a source object recomputes affected dependent objects.
- The 2D constraint system is operational, including conflict detection and clear representation of under-constrained, uniquely solved, multiply solved and unsatisfiable states where applicable.
- Intersection branch identity must be preserved where dependent constructions would otherwise jump between valid branches during dragging.
- The model must distinguish independent objects, constrained objects and derived objects; it must never imply live behavior for an object that is only a static snapshot.
- Loci remain excluded from the pre-launch scope.

This decision does not authorize theorem proving, CAD semantics or operational 3D. See the controlling owner-approved L1/L2/L3 scope below.


## 11. Candidate package audit — updated snapshot

### geometry_kit
Pub.dev currently documents a broad 2D shape utility set, immutable value models, transforms, containment, line/circle intersections and triangle notable points. Its 1.0 rewrite was breaking. MIT is documented. It remains the first candidate for a narrow kernel adapter PoC, not the product model. Audit tests/source for edge-case behavior, tolerance rules, angle convention, and invalid input before adoption. [Pub.dev package/docs/changelog/license]

### Ramanujan
Current documentation describes analytical operations for multiple segment types and path intersections/overlap. This is a promising challenger for vector/path algorithms, but not automatically the semantic geometry kernel. Verify the exact API, test suite, license and precision edge cases against our fixture corpus before considering it. [Pub.dev docs/license]

### Jet CAD 2D
The package describes a pure-Dart CAD model, spatial index, picking/snapping, command undo and deterministic JSON. Its architecture is useful as a reference for spatial indexing and editing systems. It is CAD-oriented and recent 0.7.x; it may overlap with Canvas and Document Core ownership. Do not adopt its document model as Exam Editor Pro's canonical schema. [Pub.dev package/docs/changelog]

### Updated disposition
- **No package is approved or installed.**
- geometry_kit is the primary utility candidate for a narrow, isolated audit.
- Ramanujan is the analytical path/intersection challenger.
- Jet CAD 2D is the spatial-index/command architecture reference only.
- Package APIs must be wrapped behind product-owned interfaces; canonical Exam Editor Pro objects cannot contain third-party package types.


## 12. Decision gates before closing Geometry research

The owner has now approved the functional direction and the dynamic-versus-static boundary. The remaining research/engineering gates are evidence-oriented rather than unresolved scope choices:
1. Define and verify the complete 2D primitive/operation matrix against representative school exam diagrams.
2. Inspect candidate source/tests and reproduce required cases in a controlled PoC before any dependency decision.
3. Compare candidate utilities for intersection semantics, degeneracies, transformations, API fit and performance.
4. Audit license, transitive dependencies, SDK constraints, maintenance and package provenance.
5. Validate the semantic model, construction provenance, dependency graph and migration behavior.
6. Verify Canvas interaction contracts for snapping/hit testing and PDF vector path contracts.
7. Record specified, authored, executed and device-verified evidence separately.

No package is approved by the owner scope decision. Geometry research and the Phase 2 E4 audit remain open until their applicable evidence and closure criteria are satisfied.



## 14. Source-level candidate audit — 2026-11-19

This update supersedes older package snapshots where their version or repository status differs from the current source.

### 14.1 geometry_kit — source inspected; candidate remains unapproved

**Current published version inspected:** 1.3.0.  
**Repository:** https://github.com/samderlust/geometry_kit  
**Package source path:** `packages/geometry_kit/`  
**Package SDK constraint:** Dart `>=3.5.0 <4.0.0`.  
**License:** MIT.  
**Current package structure:** pure-Dart `geometry_kit`, with separate higher-level workspace packages for 3D, widgets and editor. The exam application must not adopt the widget/editor layers because they would duplicate Page & Canvas ownership.

Source-level observations:

- The package's current 2D value types are immutable and provide value equality; 1.3.0 adds a shared `Geometry` interface and fixes equality/hash consistency for Triangle, Polygon and Spline.
- The package has a test suite in the current repository, including per-type tests and a new top-level geometry interface suite. Older repository contribution text saying the core test folder is empty is stale relative to the current tree.
- The reviewed tests cover common arithmetic, transforms, intersections, containment and value equality. They do not establish the required degeneracy/scale robustness corpus, and they have not been executed in this project session.
- `Line.getIntersectPoint` uses an exact `denom == 0` parallel check. `Line.hasPoint`, parallel and perpendicular checks use a fixed absolute `1e-10` tolerance. These are not the scale-aware/adaptive predicate policy required by Exam Editor Pro.
- `Line` represents a finite segment, not an infinite line; its semantics must not be confused with line/ray/segment types in our schema.
- `Circle.getLineIntersections` computes a quadratic using the segment direction and divides by `2*a`; the zero-length segment case is not guarded before this division.
- `Circle.intersectsCircle` uses strict inequalities, so external/internal tangency returns false even though `getCircleIntersections` returns a tangent point. The package's own tests encode this boolean-vs-point inconsistency (the tangent case expects false for `intersectsCircle`, one point for `getCircleIntersections`).
- Circle intersection uses exact comparisons for coincident centers/radii and no centralized tolerance policy.
- `Triangle.circumcenter` divides by the determinant of the three vertices; collinear/near-collinear input requires a product-side validation guard.
- Polygon construction only asserts a minimum vertex count. It does not establish a valid simple polygon or reject duplicate/collinear/self-intersecting vertices. Its point containment path combines exact vertex equality, fixed-tolerance edge checks and ray casting; boundary semantics need a product-owned policy.
- The reviewed API includes useful basic primitives and calculations, but it is not a robust topology kernel and does not provide our semantic IDs, construction provenance, command/history, or renderer contracts.

**Disposition:** keep geometry_kit as a possible isolated utility source only. Do not use its predicates as the authoritative topology kernel without product-owned guards and tests. Do not expose package classes in persisted document data. Its Dart minimum of 3.5.0 is stricter than this application's declared lower bound of 3.4.0; compatibility must be resolved against the actual supported Flutter/Dart release policy before any dependency decision.

### 14.2 Ramanujan — published API reviewed; source audit blocked

**Published version inspected:** 1.0.0 only.  
**License metadata:** BSD-3-Clause.  
**Publisher status:** unverified uploader.  
**Declared minimum Dart SDK:** 3.12.  
**Published direct dependencies:** `fraction` and `polynomial`.  
**Repository link in pub.dev metadata:** https://github.com/tejainece/ramanujan — currently returns HTTP 404.

The published API documentation advertises a substantially richer path-oriented surface than geometry_kit: line/circular-arc/elliptical-arc/quadratic/cubic segments, analytical segment intersections, coincidence overlap, vector paths/loops, boolean path operations, offsets, stroke expansion and curve fitting. Its documentation also explicitly lists generic segment `isPointOn` as unfinished.

Important limits of this audit:

- The package's linked source repository is not currently retrievable (404), so implementation algorithms, test files, CI, changelog history and transitive source behavior could not be independently inspected.
- Published documentation and license metadata are not substitutes for source/test verification.
- Its declared Dart SDK minimum of 3.12 is materially above the application's current declared minimum of 3.4.0.
- A single published version and unverified publisher increase provenance and maintenance uncertainty; these are risk indicators, not proof of a defect.

**Disposition:** do not adopt Ramanujan or depend on it for correctness-critical geometry at this stage. Keep it as a documented analytical/path challenger only. Re-open its source audit if the linked repository becomes accessible or a verifiable source archive and matching release provenance can be obtained. No source-level correctness claim is made.

### 14.3 Comparative result

| Area | geometry_kit 1.3.0 | Ramanujan 1.0.0 |
|---|---|---|
| Source availability | Public GitHub source inspected | Linked GitHub source unavailable (404) |
| Test visibility | Current package tests inspected; not executed | Not independently inspected |
| SDK floor | Dart 3.5 | Dart 3.12 |
| License metadata | MIT | BSD-3-Clause |
| Main strength | Basic immutable 2D primitives and educational shape calculations | Analytical path/segment and Boolean path API claims |
| Confirmed concerns | Fixed tolerances, exact determinant checks, tangent boolean inconsistency, degenerate-input gaps | Unfinished generic point-on-segment API; source/test provenance cannot be verified |
| Exam Editor Pro role | At most isolated helper behind defensive adapter | No dependency approval; challenger only |

**Candidate decision:** neither package is approved as the Geometry Engine or as a correctness authority. The product-owned semantic model and numerical policy remain mandatory. A later PoC may compare narrowly selected utility operations, but only after the source/provenance gate and the shared degeneracy fixtures are satisfied.

## 15. Cross-engine integration contracts — architecture baseline

These contracts refine the ownership table in Section 8. They are architecture boundaries, not implementation authorization. The final canonical coordinate unit remains a cross-engine Document Core decision; do not hard-code PDF points or viewport pixels into Geometry before that decision is closed.

### 15.1 Geometry ↔ Page & Canvas

- Geometry accepts and returns page/document-space coordinates only. It must not receive camera scale, viewport translation, device pixels, gesture state or selection-overlay geometry.
- Canvas owns camera transforms and converts pointer locations into document-space points before requesting geometry hit tests or construction operations.
- Geometry exposes shape-aware bounds, containment/distance queries, projections and candidate snap locations. Canvas owns z-order arbitration, active selection, gesture ownership, screen-stable hit/snap thresholds and visual guides.
- If a snap threshold is specified in screen units, Canvas converts it through the current camera scale and passes the resulting document-space tolerance as an explicit query parameter. That interaction tolerance must never change mathematical equality or topology.
- Canvas sends typed semantic edit intents/commands to the shared Document Core command/history boundary. Geometry does not mutate SQLite, own undo/redo, or persist drag-preview frames.
- Geometry may return immutable preview results for a proposed operation; Canvas owns preview lifecycle and commit/cancel behavior.

### 15.2 Geometry ↔ Text

- Geometry owns a label's semantic association and anchor/placement geometry only: associated geometry ID, anchor point, preferred side/alignment, offset and any shape-specific placement constraints.
- Text owns the label's text content, text runs, font selection/fallback, paragraph direction, bidi/shaping, line breaking, measurement, caret/selection and editing.
- Geometry must not mirror x-coordinates or infer text direction from page direction. RTL affects text layout, not the mathematical coordinate system.
- The integration boundary passes a document-space anchor/available layout region to Text and receives measured layout bounds/placement feedback through a defined layout contract. Collision/avoidance policy must be assigned explicitly rather than hidden in a shape class.
- Math expressions remain Math Engine content; Geometry supplies their anchor/association only. A geometry label must not serialize a third-party text-editor object.

### 15.3 Geometry ↔ PDF & Print

- PDF & Print consumes canonical semantic geometry and a renderer-neutral path description in document/page units; it must not capture the editor widget, viewport or selection overlay.
- Geometry provides deterministic path commands/shape parameters, fill rule, closure, bounds and semantic style data. A Flutter Canvas adapter may translate these to Flutter paths; a PDF adapter translates the same source geometry to PDF vector operations.
- Geometry must not return a Flutter `Path`, `Canvas`, `Paint`, widget or raster screenshot as its canonical output contract. Renderer-specific objects stay inside adapters.
- PDF owns page clipping, MediaBox/page dimensions, pagination, physical output scaling, PDF object generation, font embedding and export errors. Geometry supplies shape geometry and physical style semantics; it does not generate PDF files.
- Stroke width, dash lengths, arrowheads and marker sizes need explicit document/physical-unit semantics and must not accidentally scale with editor zoom. Their final unit mapping is coupled to the still-open Document Core page-unit decision.
- Vector output is the default for supported geometry. Any raster fallback must be explicit, bounded and tested for print resolution.

### 15.4 Shared invariants

- Stable product-owned IDs and typed semantic geometry are canonical; package types are adapter-local only.
- Geometry operations distinguish predicates from constructions and return explicit result categories (none, tangent/single, two points, overlap/coincident, invalid/degenerate) where applicable.
- Non-finite and invalid geometry is rejected or diagnosed at the domain boundary.
- Construction outputs in v1 are editable materialized values with typed provenance; no live dependency recomputation is implied.
- All renderers consume the same semantic source, while screen and PDF layout/shaping remain separate adapters.
- Coordinate units, precision, rounding and migration of legacy coordinates must be finalized with Document Core, Canvas, Text and PDF before implementation.

## 16. Remaining closure blockers

1. Obtain verifiable Ramanujan source/release provenance or formally record its exclusion from dependency consideration.
2. Run a controlled geometry_kit audit/PoC against the required degeneracy corpus when a Dart runtime is available; the current findings are source inspection only.
3. Resolve the project's Dart SDK support floor against candidate SDK constraints.
4. Confirm the coordinate-unit and physical-style contract with Document Core, Page & Canvas, Text and PDF & Print.
5. Add cross-engine contract review to the Phase 2 closure record.

Geometry research remains **open**. No package was added, no production implementation was started, and no test or benchmark is reported as executed.


## 17. Focused source audit — intersections, degeneracy and numerical behavior (2026-11-19)

This section records findings from direct inspection of current upstream source and corresponding tests in `samderlust/geometry_kit` (repository `main`, package path `packages/geometry_kit`). These are source-review findings, not runtime test results.

### 17.1 Version/provenance clarification

The upstream repository's current package manifest declares `geometry_kit 1.3.0` and Dart `>=3.5.0 <4.0.0`. The pub.dev search/index snapshot available during this review still displayed 1.2.2. Therefore distinguish **repository HEAD manifest 1.3.0** from **independently confirmed published release**; publication of 1.3.0 was not verified in this review. Do not describe 1.3.0 as a confirmed pub.dev release until the package API/version endpoint or archive is checked.

### 17.2 Segment/segment intersection

Source: `lib/src/kit/line.dart`, `getIntersectPoint`.

- Uses the determinant denominator and rejects only `denom == 0`; near-parallel segments can produce unstable large parameters/coordinates.
- The finite-segment parameter checks (`t,s ∈ [0,1]`) correctly distinguish segment crossing from intersection of infinite extensions for ordinary non-degenerate inputs.
- Collinear overlap, identical segments and endpoint-only collinear contact all collapse to `null`, indistinguishable from disjoint parallel segments. This is a data-model limitation for an editor that needs construction feedback and overlap selection.
- A zero-length segment is not assigned a point/segment semantic category. Its determinant path can classify it as parallel and return null even when its point lies on another segment.
- `intersect` delegates to `getIntersectPoint`, so it inherits all these limitations.
- `hasPoint` uses `abs(distance(A,P)+distance(P,B)-distance(A,B)) < 1e-10`; this is a fixed absolute length tolerance, not scale-aware and not tied to coordinate units.
- `isParallelTo` uses a raw cross-product absolute threshold of `1e-10`, whose dimensional magnitude scales quadratically with coordinate scale; it is not a normalized angular predicate.
- Vertical/horizontal classification uses exact coordinate equality. This is acceptable only as exact stored-value classification, not as a robust geometric predicate.

### 17.3 Circle/segment and circle/circle

Source: `lib/src/kit/circle.dart`.

- Segment-circle intersection solves the quadratic in segment parameter and correctly filters roots to `[0,1]` for ordinary nonzero segments.
- A zero-length segment makes quadratic coefficient `a = 0`; the method proceeds to divide by `2*a`. This is a concrete unguarded degenerate-input path.
- Discriminant sign is tested exactly (`< 0`, `> 0)); near-tangent cases are sensitive to floating-point cancellation and scale.
- Circle-circle boolean intersection uses strict inequalities, so external and internal tangency return false. The point-producing method returns one point for external tangency. Boolean and construction semantics therefore disagree.
- Coincident equal circles return an empty point list, which is ambiguous unless the caller separately distinguishes coincident/infinite-overlap from disjoint.
- The point method uses exact comparisons for concentricity and containment boundaries, then a fixed `h < 1e-10` tangent threshold. That threshold is not scale-aware.
- Constructors do not enforce finite, non-negative radii. Negative radius values can produce nonsensical area/containment/intersection behavior and must be rejected at a domain boundary if this library is wrapped.

### 17.4 Ray intersections

Source: `lib/src/kit/ray.dart`.

- Ray/segment intersection also relies on exact `denom == 0`, so near-parallel stability is not established.
- Collinear ray/segment overlap is returned as null, not represented as overlap or a boundary interval.
- A zero direction vector is normalized to (0,0). Ray/circle intersection then has quadratic coefficient `a = 0` and divides by zero in the tangent/general root branches. A zero-direction Ray is therefore not a safe point primitive.
- Ray/circle tangent classification uses exact `discriminant == 0`; near-tangent outcomes are not robust.

### 17.5 Polygon containment and intersections

Source: `lib/src/kit/polygon.dart`.

- Constructor assertion only checks at least three vertices; it does not reject non-finite coordinates, duplicate consecutive vertices, zero-area polygons, self-intersections, or invalid winding/order.
- `contains` returns true for vertices and edge points, despite a stale doc comment claiming boundary points return false. The test suite expects a vertex to be inside. This is a boundary-policy/documentation mismatch.
- Ray-casting counts intersections through the general segment-intersection API. A ray passing exactly through a polygon vertex can count adjacent edges inconsistently; no half-open crossing rule is visible in the inspected implementation.
- `intersectsLine` relies on endpoint containment or edge segment intersections, so collinear overlap inherits the segment API's null result. A line lying on a polygon boundary may be reported false if neither endpoint is accepted by the particular boundary checks.
- `intersectsCircle` checks center containment then distance to each projected edge. It is a boolean only and cannot return contact points, distinguish tangency from overlap, or describe coincident boundary portions.
- Convexity uses exact `cross != 0` sign tests, which are sensitive to near-collinear triples.

### 17.6 Ellipse, arc and point observations

- `Ellipse.contains` divides by squared radii without constructor validation; zero semi-axes can yield NaN/Infinity. Negative radii are also not rejected. Its `rotate` implementation rotates the center only and explicitly leaves the axis-aligned radii unchanged, so it is not a true general ellipse rotation.
- `Arc` stores raw radius and angles without validation. Negative radius, non-finite values, sweeps beyond one revolution, and equal start/end semantics need product-level validation/specification. The current sweep normalization adds one revolution for negative difference but does not define a robust multi-turn arc model.
- `Point.normalized` maps a zero vector to (0,0), which is a useful convenience but callers must not assume the result is a unit vector. Point equality is exact component equality; that is suitable for identity/value equality, not geometric coincidence.

### 17.7 Existing test coverage versus missing evidence

The current upstream tests cover ordinary crossing segments, non-crossing/parallel segments, a T-junction, circle through/tangent/miss, circle-circle crossing/tangent/concentric, polygon interior/exterior/vertex containment and ordinary line/circle overlap. The reviewed tests do **not** establish the following cases:

| Fixture family | Required cases not demonstrated by reviewed tests |
|---|---|
| Segment/segment | collinear disjoint, partial overlap, full coincidence, endpoint collinear touch, zero-length point segment, near-parallel at tiny/large scales |
| Segment/circle | zero-length segment inside/on/outside, endpoint tangent, near-tangent on both sides, very large/small coordinates |
| Circle/circle | internal tangency, near external/internal tangency, coincident equal circles as explicit overlap, zero/negative radius |
| Ray | zero direction, collinear overlap, origin on boundary, tangent with perturbed discriminant |
| Polygon | self-intersection, repeated vertices, zero area, collinear vertices, ray through vertex, boundary overlap, near-collinear convexity |
| Ellipse/arc | zero and negative radii, extreme aspect ratios, non-finite input, rotated ellipse semantics, full/multi-turn arc semantics |
| Numerical invariants | translation/rotation/scale metamorphic checks; symmetry of intersection; result points lie on both inputs; finite outputs; scale invariance |

**Test status:** upstream test source was inspected only. No Dart/Flutter runtime was available in this session, so no tests, benchmarks, or fuzz tests are claimed as executed.

### 17.8 Product test contract (must precede dependency approval)

For every intersection operation, the product API must distinguish at minimum:
- `none`
- `point` (including endpoint contact and tangent)
- `twoPoints`
- `overlap` (segment interval, coincident circle/path, or overlapping boundary)
- `invalidInput` / `degenerateInput`

Predicates and constructions must share one classification implementation so `intersects == (result != none)` under a documented contact policy. The test corpus must include:
- absolute fixtures at tiny, normal and very large coordinate scales;
- near-degenerate perturbations on both sides of each boundary;
- metamorphic transforms (translation, rotation, uniform scaling);
- symmetry and incidence invariants;
- finite-value and deterministic-output checks;
- seeded randomized/property tests, with failing seeds retained as regression fixtures.

Use adaptive/robust orientation and incircle-style predicates (or a justified robust equivalent) for topology decisions. A single global epsilon is not an adequate substitute. Construction-coordinate accuracy is a separate policy from topological classification. Where exact robust predicates are not practical, define a scale-aware error bound and an explicit indeterminate/near-degenerate outcome rather than silently forcing a boolean.

## 18. Geometry ↔ Canvas contract refinement

This refines Section 15.1 and the Page & Canvas research; it is still a design contract, not implementation authorization.

### 18.1 Ownership and data flow

1. Canvas owns the camera matrix, page viewport, gesture state, active tool, selection/z-order arbitration, and screen-space interaction thresholds.
2. Canvas inverse-transforms a pointer from viewport/screen space into canonical page/document space before invoking Geometry.
3. Geometry accepts only finite document-space values and explicit operation options; it never receives a camera matrix, device-pixel ratio, widget size, or Gesture event.
4. Geometry returns typed semantic results: hit/miss/indeterminate; candidate snap points with semantic kind and stable source ID; intersection classification and construction points; renderer-neutral paths/bounds.
5. Canvas converts a fixed screen-space hit/snap radius into document-space tolerance using camera scale and passes it as a query-only option. This tolerance must not alter topology predicates or persisted geometry.
6. Geometry preview results remain transient. Canvas owns drag lifecycle and submits one accepted typed command to the shared command/history boundary on commit; cancel discards preview.

### 18.2 Required query contracts

- `hitTest(point, tolerance)` returns a typed result with distance/feature identity, not only a boolean.
- `intersections(a, b)` returns the classified result set described in Section 17.8; boolean convenience methods must derive from it.
- `snapCandidates(query, constraints)` returns document-space candidates with priority/source metadata; Canvas decides screen-space ranking and hysteresis.
- `bounds(geometry)` returns conservative document-space bounds suitable for Canvas broad-phase filtering.
- `toPath(geometry)` returns renderer-neutral move/line/quadratic/cubic/close commands and fill rule; Flutter `Path` stays in the Canvas renderer adapter.
- `construct(operation, inputs, parameters)` returns validated immutable geometry plus typed provenance or an explicit failure; it does not mutate document storage.

### 18.3 Coordinate and precision separation

- Persisted geometry uses the canonical page-local coordinate unit agreed by Document Core and PDF; no viewport or physical device pixels.
- Mathematical topology uses robust predicates, not the interaction tolerance.
- Construction results use a separately specified numerical precision/rounding policy.
- Canvas interaction tolerances are screen-stable and transient.
- PDF stroke/marker dimensions use explicit physical/document style semantics and do not inherit zoom.
- RTL affects Text/UI direction only; it never mirrors page-space geometry.

**Canvas dependency decision remains unchanged:** start with product-owned finite page scene and Flutter native primitives; native camera baseline remains a focused PoC candidate. Geometry does not adopt a canvas/editor package and does not hand ownership of its semantic model to Canvas.

## 19. Current source-audit disposition

geometry_kit is useful as a reference implementation and may supply isolated low-risk calculations behind adapters, but the inspected intersection/topology surface is not acceptable as the product's correctness authority without substantial wrapping/replacement and a product-owned regression corpus. No package approval. No source fork. No implementation.


## 20. Product-owned intersection matrix authored (2026-11-19)

A dedicated specification is now maintained at `docs/architecture/PHASE-2_GEOMETRY_INTERSECTION_TEST_MATRIX.md`. It defines typed result categories and fixture families for segment/segment, segment/circle, circle/circle, ray interactions, polygon validity/containment, ellipse/arc validation, and metamorphic/numerical invariants.

The matrix explicitly distinguishes closed-boundary contact, overlap/coincidence, invalid and degenerate inputs, and numerical indeterminacy. It requires translation/rotation/uniform-scale variants, operand symmetry, incidence, deterministic ordering, finite outputs and perturbations on both sides of near-degenerate boundaries. Predicate robustness, construction precision, interaction tolerance and serialization precision remain separate policies.

**Evidence status:** specification authored only. No test code was implemented or executed; no runtime, benchmark, fuzz or device evidence exists. Canonical page units and numeric constants remain pending the Document Core/PDF cross-engine decision. Geometry remains open; no dependency is approved and Phase 3 remains blocked.


## 21. Coordinate-frame dependency and cross-engine review

Review of the current Page & Canvas research confirms that the canonical page coordinate origin, axis direction, unit and precision are still intentionally unresolved. Its current proposal is page-local logical coordinates mapped deterministically to PDF points; PDF points are a recommendation, not an approved canonical unit. The legacy page model uses rounded 595×842 dimensions, while exact A4 mapping is approximately 595.28×841.89 PDF points and requires an explicit compatibility adapter/migration policy.

The existing Geometry PoC also documents positive arc sweep in Flutter screen coordinates (+Y downward). This is a prototype convention, not yet a product-wide mathematical contract. The Geometry API must explicitly distinguish:
- canonical page-space coordinates;
- any local mathematical construction frame;
- renderer/viewport coordinates;
- signed angle and winding conventions.

Unoriented intersection classification must be invariant under a consistent reflection. Oriented semantics (signed angle, arc sweep, polygon winding and left/right tests) require explicit sign rules and reflection regression tests. Do not silently assume that Flutter's Y-down convention or conventional mathematical Y-up is authoritative for every engine.

The product-owned intersection matrix now states this precondition. Final coordinate-frame, unit and serialization precision decisions must be reviewed jointly with Page & Canvas, Document Core, Text and PDF & Print before numerical constants or angle fixtures are frozen. No implementation or Phase 3 authorization follows from this research update.


## 14. Expanded static source audit — remaining primitive families (2026-11-19)

**Evidence boundary:** Static inspection of upstream samderlust/geometry_kit repository main at commit d8a2def8d2c136be2572ad3c66c5e292acdf407f, including rectangle.dart, triangle.dart, quadrilateral.dart, ring.dart, capsule.dart, polyline.dart, bezier.dart, spline.dart, arc.dart, units.dart, and corresponding tests. Source/test review only; no Dart tests were executed. This repository HEAD declares package version 1.3.0, while pub.dev stable versions still lists 1.2.2 as latest. These are distinct provenance states.

### 13.1 Rectangle
- Constructor accepts arbitrary width/height without finite or non-negative validation. Negative dimensions can invert containment/overlap assumptions; negative scale also produces negative dimensions.
- contains is inclusive on edges, while overlaps uses strict inequalities, so edge-touch is not overlap. This semantic distinction needs product policy.
- intersectsLine delegates edge checks to Line.intersect and inherits collinearity/degeneracy limitations already recorded.
- rotate returns an axis-aligned bounding rectangle of rotated corners, not a true oriented rectangle primitive.
- Tests cover ordinary positive dimensions, edge containment and basic overlap, but not negative/non-finite dimensions, zero area, degenerate lines, edge/corner-only contact, or scale invariance.

### 13.2 Triangle
- Constructor assert checks only pairwise distinct vertices; three distinct collinear points are accepted. area is signed, so orientation changes its sign.
- Circumcenter divides by the doubled cross product without a collinear guard; collinear input can produce non-finite output.
- Classification relies on fixed absolute epsilon 1e-4 for lengths and angles, so results are scale-dependent.
- Degenerate and boundary behavior needs explicit contracts. Existing tests do not establish robust collinear, near-collinear, huge/tiny-scale or non-finite behavior.

### 13.3 Quadrilateral
- Four vertices are accepted without checking distinctness, finite values, self-intersection, zero area, convexity or ordering.
- isConvex skips exact-zero turns and returns true when all turns are zero; fully collinear input can be called convex. It uses exact cross-product sign comparisons.
- contains decomposes into triangles ABC and ACD; this is not a robust general solution for concave, bow-tie/self-intersecting or degenerate vertex orders.
- Parallelism inherits Line's fixed absolute cross-product threshold; side/diagonal equality uses fixed absolute 1e-4.
- Tests cover common convex shapes, not invalid ordering, repeated vertices, concavity, self-intersection, zero area, or scale invariance.

### 13.4 Ring and Capsule
- Ring constructor uses asserts for outerRadius > innerRadius and innerRadius >= 0; asserts are not a release-mode validation contract and non-finite values are not explicitly rejected. scale accepts negative factors and can create invalid radii.
- Capsule constructor has no radius validation; negative/non-finite radius is accepted. Zero-length medial axis is treated as circle by distance calculation, but no explicit degeneracy classification is returned.
- Capsule.fromRect assumes finite non-negative dimensions; negative dimensions can yield invalid radii/axis geometry.
- Both APIs expose boolean containment only; boundary inclusion is inclusive and needs an explicit product contract.
- Tests cover ordinary cases but not invalid radii, negative scale, NaN/Infinity, near-zero axis or topology classifications.

### 13.5 Polyline
- Constructor only asserts at least two points; it does not validate finite coordinates or repeated consecutive points.
- pointAt divides by segment length when target falls on a zero-length segment; repeated-point or all-identical paths can produce division by zero/NaN.
- Simplification does not validate negative/non-finite tolerance; degenerate first/last points need explicit handling.
- Tests omit repeated points, all-zero length, invalid coordinates, tolerance boundaries and scale variants.

### 13.6 Bézier curves and splines
- Quadratic/cubic Bézier constructors accept non-finite control points and unrestricted parameters. pointAt and split do not validate or clamp t.
- Bézier length uses a fixed 50-step polyline approximation with no error estimate. Quadratic bounds include the control point; cubic bounds use the control hull. Both are conservative rather than tight extrema.
- Spline exposes alpha and documents centripetal parameterization, but the inspected interpolation routine uses the uniform Catmull–Rom polynomial and does not use alpha. This is an API/implementation semantic mismatch.
- Spline does not validate finite points, duplicate adjacent points, or alpha range. Tangent uses fixed finite-difference dt and returns (1,0) for zero derivative, potentially masking a cusp/degenerate tangent.
- Tests omit alpha-dependent output, repeated points, out-of-range t, cusp/zero tangent, extrema accuracy and approximation error bounds.

### 13.7 Arc and angle units
- Arc documents counter-clockwise sweep and uses radians internally; negative sweep is wrapped by adding one full turn once. Multi-turn values, equal start/end semantics, negative/non-finite radius and angle values are not validated.
- Rad and Deg are typedef aliases of double, not distinct runtime types; they do not prevent degree/radian mixing.
- Arc uses standard mathematical Y-up trigonometric convention in inspected implementation; do not silently merge this with the Geometry PoC's experimental Y-down screen convention.
- Tests omit wraparound, multiple turns, reflection, zero/negative radius, non-finite angles and cross-renderer agreement.

### 13.8 Candidate assessment update
The expanded audit adds correctness and semantic gaps beyond the previously reviewed line/circle/ray/polygon/ellipse/arc core. The package remains not approved as correctness authority. At most, isolated helpers may be reconsidered behind product-owned validation/adapters after the independent test matrix and cross-engine coordinate contract are closed. Do not add the dependency or build production geometry on it at this stage.

**Test status:** Upstream tests were read statically; none were executed in this work session. All product-owned matrix cases remain specifications, not passing tests.


## 15. Ramanujan provenance decision (2026-11-19)

Current pub.dev metadata identifies ramanujan 1.0.0, minimum Dart SDK 3.12, BSD-3-Clause license, dependencies fraction and polynomial, and an unverified uploader. Its published documentation advertises broad analytical segment intersections, coincidence overlap, boolean path operations, offsets and stroke expansion. The generic Segment.isPointOn operation is explicitly listed as unfinished in package TODOs. These are publisher-authored descriptions, not independently verified implementation evidence.

The previously linked GitHub repository URL, https://github.com/tejainece/ramanujan, was rechecked and returned HTTP 404 through the connected GitHub source fetch. No maintainer-confirmed alternate repository, authenticated source tree, source tests, CI history or verifiable commit provenance was found in this review. Package documentation/API pages are available, but they do not substitute for source inspection.

**Decision:** Ramanujan is **excluded from the geometry adoption shortlist** for now. It may remain in the research notes as an unverified reference only. Reconsideration requires an official source repository or authenticated source archive tied to the published 1.0.0 package, inspectable tests/CI, confirmed license and provenance. No dependency has been added and no correctness claim is made about its implementation.


## 16. Version provenance refinement

The upstream repository exposes two relevant package tags: geometry_kit-v1.2.3 at commit 29024bec8bf39d2bf002da44a2401e418f9cda92 and geometry_kit-v1.3.0 at commit d8a2def8d2c136be2572ad3c66c5e292acdf407f. pub.dev's stable versions page still lists 1.2.2 as the latest published stable release; neither repository tag is evidence that 1.2.3 or 1.3.0 was published to pub.dev. The 1.2.3 tag is an upstream repository tag, not a published release in the package version listing.

A GitHub compare of the 1.2.3 tag to 1.3.0 shows 19 commits ahead. For the inspected geometry_kit package, the principal source changes include introduction of a Geometry interface and implementation/equality/hashCode adjustments; the reviewed Spline interpolation change adds the interface/translate method but leaves the alpha parameter unused in the interpolation polynomial. The compare also moves/renames test files and adds a geometry smoke test. This does not establish that the published 1.2.2 archive is byte-for-byte equivalent to either tag. Therefore, the detailed audit is explicitly attributed to upstream 1.3.0 source, with 1.2.3 as a separate upstream tag; published 1.2.2 artifact-level audit remains a provenance gap.


---

# Owner-approved functional scope and L1/L2/L3 boundaries — 2026-11-29

**Decision status:** Owner-approved functional direction and level boundaries. This section is the controlling E4 scope baseline and supersedes any earlier conflicting proposal in this research note, including the earlier static-first/dependent-construction deferral.

## A. Binding product boundary

E4 is a **dynamic 2D educational Geometry Engine** for authoring exam diagrams. It owns geometric meaning, construction semantics, constraints, dependency relationships, geometric validation, measurements, transformations, rendering semantics, and geometry-specific interaction behavior.

The approved functional responsibility map contains ten domains:
1. Geometry Data Model.
2. Construction Engine.
3. Constraint Engine.
4. Measurement Engine.
5. Transformation Engine.
6. Geometry Rendering.
7. Interaction Engine.
8. 3D Spatial Core (architectural preparation only before launch).
9. Snapping & Alignment.
10. Layer & Group Management.

Two cross-cutting capabilities are part of the E4 architecture:
- **Dynamic Geometry System:** dependency graph, dependent construction updates and recomputation.
- **Geometric Validation System:** validity, degeneracy, constraint conflict and diagnostic handling.

The pre-launch target is a complete and reliable **2D** geometry editor. 3D is not a pre-launch product capability and must not be treated as an implementation deliverable in any pre-launch level.

The 3D distinction is binding:
- **Before launch:** architecture/foundation preparation only, assigned to L3 as future-readiness work.
- **L1:** no separate 3D implementation task; general contracts must not unnecessarily prevent future extension, but no 3D-specific foundation deliverable is required here.
- **L2:** no 3D operational capability or implementation.
- **L3:** complete and verify only the 3D architectural foundation described in Section D. No operational 3D editor or geometry feature is built.
- **After launch:** operational 3D construction, rendering, interaction, measurements and transformations may be considered as separate future-update work, subject to a new scope and acceptance decision. They are not part of this E4 pre-launch audit.

## B. L1 — Foundation & Architecture

**Purpose:** establish the complete architectural and semantic foundation for the approved 2D product. L1 defines and tests contracts; it does not claim that the complete production editor has already been implemented.

### Scope
1. **Geometry Data Model:** stable identities; typed 2D points, lines, segments, rays, circles, arcs, angles, triangles, polygons and supported composite entities; canonical parameters; references; independent/constrained/derived object distinctions; versioning and validation boundaries.
2. **Construction Architecture:** typed construction operations, source references, parameters, provenance and deterministic result contracts.
3. **Constraint Architecture:** constraint types, ownership, lifecycle, solver input/output contracts and explicit result states.
4. **Dynamic Geometry Foundation:** dependency graph model, affected-node invalidation, recomputation ordering, cycle detection, failure isolation and branch-identity contract.
5. **Measurement Architecture:** 2D measurement types, units, precision/tolerance policy and separation of computed values from their presentation.
6. **Transformation Architecture:** 2D transformation model and composition contracts.
7. **Rendering Architecture:** semantic-to-vector/path contracts; separation of geometry from screen decorations and viewport state.
8. **Interaction Architecture:** geometry commands, hit-test/query contracts, selection/edit intents and the boundary with E1 gesture routing.
9. **Snapping & Alignment Foundation:** snap target types, priority/conflict policy and separation of geometric snap semantics from E1 screen-space thresholds.
10. **Validation Architecture:** validity states, degeneracy policy, constraint conflict reporting and diagnostic contracts.
11. **Layer & Group Architecture:** 2D object membership, visibility, lock and draw-order contracts; basic group behavior and ownership boundaries.
12. **Cross-engine contracts:** E1 page/canvas coordinates and gesture routing; E2 text content/layout; E3 mathematical computation where required; E6 external assets; E7 question embedding; Document Core persistence/source of truth; PDF & Print vector output.

### L1 completion evidence
- Each approved responsibility has a defined owner, input/output contract and explicit exclusions.
- The canonical geometry model distinguishes independent, constrained and derived objects.
- Dependency, constraint, validation and recomputation contracts are internally consistent.
- Coordinate, unit, precision, tolerance and angle conventions are explicit and do not depend on viewport pixels.
- Rendering is separated from semantic geometry; screen-only interaction chrome is excluded from document/PDF geometry.
- Persistence, history, undo/redo and backup ownership remain with shared systems rather than being duplicated inside E4.
- Cross-engine contracts contain no unresolved ownership collision.
- Architecture and contract tests cover valid/invalid inputs, identity/reference integrity and versioning assumptions.

## C. L2 — Complete Current Capabilities

**Purpose:** deliver the complete, usable, production 2D geometry capability required by the first public release. Dynamic geometry is part of this level, not a deferred enhancement.

### Scope
1. **Geometry Data Model:** operational 2D primitives, composite objects, stable identity, object properties and semantic relationships.
2. **Construction Engine:** points, lines, segments, rays, circles, arcs, angles, triangles and polygons; midpoints, perpendicular feet, bisectors, heights, medians, parallel/perpendicular constructions, intersections and applicable triangle centers; construction with ruler-and-compass workflows where defined by the approved educational scope.
3. **Constraint Engine:** operational 2D constraints including parallelism, perpendicularity, equal lengths/angles, distance/angle constraints, point-on-object, tangency/intersection and applicable congruence/similarity relationships; solving and explicit conflict/unsatisfied-state handling.
4. **Dynamic Geometry System:** operational dependency graph; automatic recomputation of affected dependent constructions after source edits; preservation of valid constraints and intersection branch identity; deterministic handling of invalid or unsatisfiable updates.
5. **Measurement Engine:** 2D lengths, distances, angles, radii, diameters, perimeter, area and supported composite-area calculations; live updates after geometry changes.
6. **Transformation Engine:** 2D translation, rotation, reflection, scaling and composed transformations with correct preservation of geometric properties.
7. **Geometry Rendering:** deterministic 2D vector rendering of supported entities, dimensions, labels/anchors, axes/grid where required, styles, fills and selection-independent document appearance.
8. **Interaction Engine:** create, select, move, edit, duplicate, delete and multi-select 2D entities; handles/control points and geometry-aware edit operations, integrated with E1 rather than duplicating page gestures.
9. **Snapping & Alignment:** operational snapping to supported points, intersections, lines/edges and grid; horizontal/vertical alignment guides; deterministic target priority and stable behavior during construction/editing.
10. **Geometric Validation:** operational checks for invalid/degenerate geometry, non-finite values, invalid references, impossible or conflicting constraints and unsupported intersections; meaningful diagnostic states without corrupting the document.
11. **Layer & Group Management:** create/manage 2D layers; visibility, locking and draw order; create/ungroup and move basic groups while preserving internal object identity and relationships.
12. **Exam Editor integration:** embed geometry in question content; persist/reopen through Document Core; use E1 page-space contracts, E2 text/label services, E3 math services when required and E6 asset references where relevant; produce deterministic vector output through PDF & Print.

### L2 completion evidence
- A user can create, edit and complete representative school-exam 2D diagrams using the approved construction tools.
- Moving a source point updates its dependent constructions correctly and predictably.
- Constraints remain satisfied when solvable; conflicts and unsatisfiable states are surfaced without silently corrupting geometry.
- Measurements and dependent annotations update after edits.
- Transformations, snapping, alignment, layers and groups behave according to their contracts.
- Undo/redo, save, close and reopen preserve object identity, construction provenance, constraints and dependency relationships through the shared systems.
- The same semantic diagram renders consistently in the editor and PDF/vector output, without viewport-dependent geometry.
- Automated tests cover normal, boundary, degenerate, conflict, round-trip and regression cases; device verification is recorded where required by the project acceptance process.

### Explicit L2 exclusions
- All operational 3D features: no 3D construction, solids, surfaces, spatial constraints, 3D measurements, 3D transformations, 3D rendering, camera interaction or 3D editing.
- Loci and theorem/proof automation.
- CAD workflows, CAD document models and projective/non-Euclidean geometry systems.
- Advanced capabilities not tied to the approved first-release educational 2D use cases.

## D. L3 — Engineering Maturity & Future Readiness

**Purpose:** harden the approved 2D engine for release and establish only the architectural foundation needed for future expansion. L3 must not become a back door for adding new product features to the first release.

### Pre-launch scope
1. **Numerical robustness:** strengthen predicates and constructions for near-degenerate cases; centralize tolerances; verify finite-value/range checks, branch continuity and deterministic outcomes.
2. **Constraint and dynamic-system maturity:** improve solver stability, dependency invalidation/recomputation, cycle diagnostics and recovery from failed edits. This is hardening of the L2 capability, not a new solver product.
3. **Performance:** profile representative and large 2D diagrams; optimize affected-subgraph recomputation, hit testing, rendering and memory use against explicit project thresholds.
4. **Rendering/print fidelity:** verify deterministic vector output, scale-independent geometry, clipping/bounds, labels and consistency between preview and PDF.
5. **Data integrity and compatibility:** test schema evolution, migrations, legacy preservation, save/reopen, undo/redo and backup/restore interactions through the owning shared systems.
6. **Diagnostics and maintainability:** actionable error reporting, observability of failed constraints/constructions, documented invariants and regression fixtures.
7. **Future 3D architectural foundation only:** define and verify non-operational extension contracts for 3D coordinates, points/vectors, primitive and solid/surface type extension, spatial transformation representation, and camera/projection interfaces at the architecture boundary. These are schemas/contracts/design proofs only; they must not introduce a user-facing 3D workflow or production 3D renderer.

### L3 completion evidence
- Robustness, stability, performance and data-integrity tests meet explicitly recorded thresholds for the approved 2D scope.
- Stress and long-edit-sequence tests show stable dependency recomputation and constraint behavior.
- Compatibility/migration tests preserve existing document data and geometry semantics.
- The 3D foundation is documented and contract-checked without operational 3D code paths, UI, renderer or user workflows.
- Any future 3D implementation is clearly recorded as post-launch scope requiring a separate owner-approved plan.

### L3 exclusions
L3 does not include implementing loci, theorem proving, CAD, projective/non-Euclidean systems or operational 3D. It does not introduce new first-release geometry features merely because they are technically possible.

## E. Consolidated level boundary

| Responsibility | L1 — Foundation | L2 — Current 2D product | L3 — Maturity/readiness |
|---|---|---|---|
| Semantic geometry model | Contracts/schema | Complete operational 2D model | Compatibility and integrity hardening |
| Construction | Operation contracts | Approved 2D constructions | Robustness/performance hardening |
| Constraints | Types and solver contracts | Operational 2D constraints/solving | Stability and diagnostics |
| Dynamic geometry | Dependency architecture | Live 2D recomputation | Scale, stability and recovery |
| Measurements | Units/precision contracts | Complete approved 2D measurements | Numerical verification |
| Transformations | 2D contracts | Complete approved 2D transforms | Accuracy/performance hardening |
| Rendering | Semantic/vector contracts | Complete 2D rendering and PDF integration | Fidelity/performance hardening |
| Interaction | Command/query contracts | Complete 2D interaction | Responsiveness and stress testing |
| Snapping/alignment | Target/priority contracts | Operational 2D snapping/alignment | Precision/stability hardening |
| Validation | States/rules/contracts | Operational 2D validation | Edge-case and diagnostic maturity |
| Layers/groups | Data/ownership contracts | Basic complete 2D management | Integrity/performance hardening |
| 3D | No separate deliverable | Excluded | Architectural foundation only; no runtime implementation |

## F. Scope-control rules

- L1, L2 and L3 are the three engineering levels for E4; they do not change the project's approved phase sequence or engine wave/dependency order.
- The first-release functional target is the complete dynamic 2D editor described in L2, with L1 foundations and L3 hardening/future-readiness evidence.
- A feature is not moved into L3 merely because it is difficult. If it is necessary for the approved first-release 2D editor, it belongs in L2 and must be planned/tested accordingly.
- L3 future-readiness means extension-safe architecture and verified contracts, not implementation of future product capabilities.
- Operational 3D is post-launch scope only and requires a separate owner-approved decision.
- The prior recommendation to defer live dependencies, constraints and dynamic recomputation is superseded by this owner-approved decision.
- No library/package selection, dependency installation, production implementation or test pass is implied by this scope approval. Those require their own evidence and approval gates.

## G. Review disposition

The following scope-creep risks have been explicitly removed from pre-launch implementation:
- Operational 3D features are excluded from L1/L2/L3.
- Loci and theorem/proof automation are excluded.
- CAD and projective/non-Euclidean systems are excluded.
- 3D appears in L3 only as non-operational architectural foundation.
- L2 remains focused on complete dynamic 2D exam-diagram authoring.
- L3 is restricted to hardening, verification, compatibility and future-safe contracts; it is not a parking area for unapproved features.

**Audit status:** Functional scope and level boundaries are owner-approved. E4 research/Phase 2 audit is still OPEN pending detailed dependency/technology evidence, contract/test specification completion and the applicable Phase 2 closure process.


---

# E4 L1/L2/L3 completion criteria and acceptance-test specification — 2026-11-29

**Purpose:** turn the owner-approved scope into auditable, reproducible pass/fail requirements. The tests below are specifications until their implementation and execution are separately evidenced. A test must never be marked passed because its expected result is merely documented.

## 1. Evidence vocabulary and test record

Every criterion/test is tracked using exactly one evidence state:
- **Specified:** requirement and expected result are written.
- **Authored:** executable test or review checklist exists in the repository.
- **Executed:** test was run against a named commit/build and produced a retained result.
- **CI-verified:** the named automated run passed and is linked.
- **Manually verified:** a reviewer completed a reproducible manual procedure and retained evidence.
- **Device/PDF/print verified:** verified on a named Android device/build or through an identified PDF/print artifact.
- **Blocked / Failed:** execution is blocked or did not meet the expected result; include cause and owner.

Each test record must include: test ID, requirement IDs, setup/fixture, exact operation, expected result, actual result, evidence state, commit SHA, test-run/build ID, environment/device when applicable, artifact/log link, reviewer and date. Missing fields prevent a pass claim.

A test is **Pass** only when the actual result satisfies every stated assertion. Unsupported behavior must produce the documented explicit unsupported/error state; silent approximation, data loss or substitution is a failure.

## 2. Shared normative rules applying to all levels

1. **Canonical coordinates:** geometry is stored in a documented model coordinate system, independent of screen pixels, zoom, device density and viewport origin. Page placement is handled through E1 contracts.
2. **Units and angles:** all length, area and angle units and conversion boundaries are explicit. Internal angle convention and serialization unit are fixed by contract; UI formatting must not change stored values.
3. **Numerical policy:** tolerances are centralized, dimension-aware and documented. No scattered epsilon constants. Exact/topological predicates must not be replaced by visual proximity tests.
4. **Identity and references:** IDs are stable across edits, save/reopen and supported migrations. References must resolve or produce an explicit validation failure; they must never silently bind to a different object.
5. **Determinism:** the same canonical input, operation sequence and declared numerical policy produce the same semantic result and stable serialization, independent of viewport/rendering.
6. **Failure atomicity:** a failed construction, constraint solve, recomputation, import or document mutation must not leave partially applied geometry.
7. **Ownership:** E4 owns geometric meaning. E1 owns page/canvas and gesture routing; E2 owns text shaping/content; E3 supplies mathematical services without taking geometry ownership; Document Core owns document-state acceptance; shared Command & History owns logical undo/redo; Persistence owns storage lifecycle; PDF & Print owns final output.
8. **No 3D execution:** L1/L2/L3 acceptance tests must not require a user-facing or operational 3D feature. L3's 3D checks are architecture/schema/interface checks only.

## 3. L1 — Foundation & Architecture: detailed completion criteria

L1 is complete only when each of the following is both specified and supported by reviewed contract artifacts and contract-level tests. L1 does not require a finished user-facing editor.

| Criterion | Required proof |
|---|---|
| L1-C01 Canonical model | Versioned schema covers approved 2D primitives and composite types; required/optional fields, units, defaults, identity and invalid-state rules are explicit. |
| L1-C02 Object semantics | Independent, constrained and derived objects are distinguishable without inferring type from renderer output. |
| L1-C03 Identity/reference integrity | Stable IDs, reference resolution, deletion behavior, orphan detection and migration policy are defined. |
| L1-C04 Construction provenance | Each derived construction records operation type/version, source IDs and canonical parameters; provenance survives serialization. |
| L1-C05 Constraints contract | Supported constraint types, degrees-of-freedom/result states, conflict/unsatisfied semantics, solver boundary and failure behavior are explicit. |
| L1-C06 Dependency graph | Dependency direction, invalidation, topological recomputation, cycle detection, branch identity and failure isolation are specified. |
| L1-C07 Measurement contract | Units, precision, rounding/display separation, zero/undefined cases and dimensional behavior are explicit. |
| L1-C08 Transformation contract | 2D transform semantics, composition order, coordinate frame, invertibility/singularity and property-preservation rules are defined. |
| L1-C09 Rendering contract | Geometry-to-vector output is separated from viewport and selection chrome; bounds, clipping, stroke and label-anchor responsibilities are assigned. |
| L1-C10 Interaction contract | Geometry commands and hit-test/query semantics are defined; E1 owns pointer/gesture routing and screen-space thresholds. |
| L1-C11 Snapping contract | Candidate types, ranking/priority, tie-breaking, hysteresis and E1 pixel-threshold adapter boundary are specified. |
| L1-C12 Validation contract | Valid, invalid, degenerate, under-constrained, over-constrained, conflicting and unsupported states have explicit definitions and diagnostics. |
| L1-C13 Layers/groups contract | Membership, order, visibility, lock, group nesting policy and identity-preserving operations are defined. |
| L1-C14 Cross-engine contract | E1/E2/E3/E6/E7, Document Core, Command & History, Persistence and PDF & Print inputs/outputs and non-ownership boundaries are reviewed. |
| L1-C15 3D boundary | No L1 3D deliverable is created; the specification explicitly prevents 2D contracts from assuming screen-space coordinates are the canonical model. |
| L1-C16 Testability/versioning | Contract fixtures, schema version rules, compatibility policy and deterministic test harness requirements are defined. |

### L1 acceptance tests

| Test ID | Procedure / fixture | Pass condition |
|---|---|---|
| E4-L1-01 | Validate schema fixtures for every approved 2D primitive and composite type. | Valid fixtures parse; missing, malformed and out-of-range required fields fail with typed diagnostics. |
| E4-L1-02 | Create independent, constrained and derived fixture objects with identical visible shapes. | Semantic kinds remain distinct in the model; renderer output is not used to infer ownership/type. |
| E4-L1-03 | Serialize/deserialize a model containing cross-object references. | IDs and references are preserved exactly; unresolved references are reported, never rebound silently. |
| E4-L1-04 | Define representative midpoint, intersection and perpendicular-foot construction records. | Operation version, source IDs and parameters are sufficient to identify/replay the construction deterministically. |
| E4-L1-05 | Submit valid, conflicting, under-constrained and unsatisfiable constraint fixtures to the contract boundary. | Each maps to a distinct documented result state; no state is collapsed into generic success. |
| E4-L1-06 | Build a dependency DAG, a chain, a diamond and a deliberate cycle. | Valid graphs have deterministic recomputation order; cycles are rejected/reported; no partial state is committed. |
| E4-L1-07 | Evaluate measurement fixtures with different units and display precision. | Canonical measurement value is independent of display formatting; dimensional conversions follow the declared policy. |
| E4-L1-08 | Compose translation, rotation, reflection and scaling fixtures. | Composition order and coordinate-frame semantics match the written contract; singular cases are explicitly handled. |
| E4-L1-09 | Render a semantic fixture at multiple viewport scales and origins. | Canonical geometry and vector output coordinates remain model/page based; viewport-only decorations are excluded. |
| E4-L1-10 | Route geometry edit intents through the E1 interaction boundary. | E4 receives normalized semantic intents; it does not take ownership of raw page gestures or screen-pixel thresholds. |
| E4-L1-11 | Supply equal-distance snapping candidates and candidates with different priorities. | Tie-breaking and priority are deterministic and match the documented policy. |
| E4-L1-12 | Submit zero-length, coincident, collinear, non-finite and contradictory fixtures. | Validation returns the declared validity/diagnostic state without crashing or mutating canonical input. |
| E4-L1-13 | Model layer visibility/lock and group membership changes. | Ownership, membership and draw-order semantics are unambiguous; object identity remains stable. |
| E4-L1-14 | Review all cross-engine interface definitions against the ownership table. | No duplicate source of truth, storage, history, text layout, page layout or PDF orchestration is assigned to E4. |
| E4-L1-15 | Review all L1 artifacts for 3D-specific runtime/UI/renderer requirements. | No L1 3D implementation task or user-facing behavior is present. |

**L1 exit rule:** all L1-C01…L1-C16 are reviewed and accepted; E4-L1-01…15 are authored and executed as contract/schema tests where applicable; all failures are resolved or explicitly accepted as documented limitations by the owner. A prose description alone is insufficient.

## 4. L2 — Complete Current Capabilities: detailed completion criteria

L2 is the complete first-release 2D product capability. Every item below must be implemented and tested in Phase 3; Phase 2 may author specifications and candidate-independent fixtures but must not claim production completion.

| Criterion | Required proof |
|---|---|
| L2-C01 Primitive lifecycle | Create, inspect, edit and delete every approved 2D primitive with semantic identity preserved. |
| L2-C02 Construction coverage | Each construction operation in the approved educational operation matrix produces correct semantic geometry and provenance. |
| L2-C03 Constraint solving | Supported constraints solve correctly; under/over-constrained and unsatisfiable cases are explicit and recoverable. |
| L2-C04 Dynamic recomputation | Source edits recompute only affected dependent objects in deterministic order; unrelated objects remain unchanged. |
| L2-C05 Branch continuity | Dragging through an intersection configuration preserves the selected valid branch or reports a documented singular transition. |
| L2-C06 Measurement | Supported 2D measurements are mathematically correct and update when dependencies change. |
| L2-C07 Transformation | All approved 2D transformations and compositions preserve the expected invariants and update dependencies. |
| L2-C08 Rendering | All supported semantic objects render deterministically as vectors, independent of viewport state. |
| L2-C09 Interaction | Required create/select/move/edit/duplicate/delete/multi-select operations work through E1 integration. |
| L2-C10 Snapping/alignment | Approved snap targets and guides work with deterministic priority, tie-breaking and stable drag behavior. |
| L2-C11 Validation | Invalid, degenerate, non-finite and conflicting geometry is detected and cannot corrupt accepted state. |
| L2-C12 Layers/groups | Visibility, locking, ordering, grouping and ungrouping preserve semantic identity and relationships. |
| L2-C13 Persistence/history | Save/reopen and undo/redo preserve geometry, constraints, dependency graph, provenance and ordering via shared systems. |
| L2-C14 Exam integration | Geometry is embedded and edited within a question without violating E7 question structure or Document Core authority. |
| L2-C15 PDF parity | PDF/vector output preserves geometry, scale, strokes, fills and supported labels; differences are measured and reviewed. |
| L2-C16 Offline/recovery | Current-scope geometry creation/editing works offline; interrupted/failed operations are atomic and recoverable. |
| L2-C17 Accessibility/input | Essential geometry commands are not drag-only; keyboard/touch alternatives and meaningful control labels are available where required by app interaction standards. |
| L2-C18 No 3D scope creep | No operational 3D workflow or runtime capability is required or delivered as an L2 acceptance item. |

### L2 acceptance tests

| Test ID | Procedure / fixture | Pass condition |
|---|---|---|
| E4-L2-01 | Create, edit, save and delete each approved primitive type. | Correct type/parameters/identity are retained; deletion cleans or explicitly handles dependent references. |
| E4-L2-02 | Construct midpoint, perpendicular foot, angle bisector, height, median, parallel/perpendicular line and intersection from known fixtures. | Each result matches independent expected geometry within the declared numerical policy and records provenance. |
| E4-L2-03 | Construct representative triangle centers included in the approved matrix. | Each center is correct for ordinary and supported special triangles; unsupported/undefined cases are diagnosed. |
| E4-L2-04 | Apply each supported constraint alone and in representative combinations. | Solver returns a valid solution and correct status; all constraints are satisfied within declared tolerance. |
| E4-L2-05 | Apply contradictory constraints to a previously valid model. | Conflict is identified; accepted prior state remains intact or the edit is explicitly rejected atomically. |
| E4-L2-06 | Move a source point in a chain and diamond dependency graph. | All and only affected dependents recompute; outputs are deterministic and unrelated entities retain their values/IDs. |
| E4-L2-07 | Drag an intersection-dependent construction through a near-tangent and branch-switch configuration. | Branch identity is stable where mathematically continuous; singular/ambiguous transitions produce the documented outcome, not arbitrary jumps. |
| E4-L2-08 | Measure known segment lengths, distances, angles, radii, diameters, perimeters and areas. | Results match independent reference values within the documented numerical tolerance and unit policy. |
| E4-L2-09 | Change a measured source object after attaching dependent measurements/labels. | Measurements and anchored annotations update without stale values or detached references. |
| E4-L2-10 | Apply translation, rotation, reflection, scaling and composed transformations to known fixtures. | Expected coordinates and preserved properties match independent references; transform order is correct. |
| E4-L2-11 | Render the same geometry at different zoom levels, page positions and device densities. | Semantic geometry and page/vector output are invariant; only view transform changes on screen. |
| E4-L2-12 | Perform create/select/move/edit/duplicate/delete/multi-select using supported pointer and non-drag alternatives. | Commands target the intended entities; selection state does not alter saved geometry. |
| E4-L2-13 | Snap to a point, line, intersection and grid with overlapping candidates. | Selected target follows priority/tie-break contract; snap is stable and does not introduce invalid geometry. |
| E4-L2-14 | Exercise alignment guides during construction and movement. | Guides appear/disappear at the specified thresholds; alignment is geometric and independent of persistent object geometry. |
| E4-L2-15 | Submit zero-length, zero-area, coincident, collinear, non-finite and invalid-reference cases. | Invalid cases are rejected or represented with explicit diagnostics; no crash, NaN propagation or silent corruption occurs. |
| E4-L2-16 | Hide, show, lock, reorder, group, ungroup and move grouped objects. | Visibility/lock/order behavior matches contract; internal identities and dependencies remain valid. |
| E4-L2-17 | Save, close, reopen and compare a document containing constraints, dependencies, groups and layers. | Semantic graph, IDs, provenance, constraints and order are equivalent after round trip. |
| E4-L2-18 | Undo/redo a multi-object construction, drag, constraint edit, grouping and deletion. | Each logical command reverses/reapplies atomically; no duplicate IDs or orphan dependencies are created. |
| E4-L2-19 | Embed a diagram in representative question content and edit surrounding text/layout. | Geometry remains attached to the intended question and page; E4 does not mutate question semantics or text ownership. |
| E4-L2-20 | Export representative diagrams to PDF at multiple page positions/scales. | Vector geometry is not rasterized as a screenshot; measured geometry, clipping, strokes and labels meet the approved comparison criteria. |
| E4-L2-21 | Disable network access and perform the approved create/edit/measure/save workflow. | Current-scope geometry functions offline with no hidden runtime network dependency. |
| E4-L2-22 | Force an operation failure/interruption during construction or constraint recomputation. | The document contains either the complete committed operation or the prior valid state; no partial mutation remains. |
| E4-L2-23 | Verify essential commands with keyboard and touch workflows. | Core creation/editing/selection/validation actions remain operable without a pointer-only drag path. |
| E4-L2-24 | Inspect release scope and runtime routes for 3D functionality. | No 3D editor, geometry renderer, camera workflow, spatial measurement or 3D interaction is present as a release requirement. |

**L2 exit rule:** all L2-C01…L2-C18 are implemented; E4-L2-01…24 pass on the release candidate; required Android device and PDF evidence is retained; no unresolved critical/high-severity geometry defect remains; owner accepts any explicitly documented lower-severity limitations. A test that has only been authored is not an L2 pass.

## 5. L3 — Engineering Maturity & Future Readiness: detailed completion criteria

L3 hardens the L2 implementation and verifies the narrow future foundation. It must not introduce new pre-launch product capabilities.

| Criterion | Required proof |
|---|---|
| L3-C01 Numerical robustness | Near-degenerate predicates/constructions have a documented behavior and stable results under the centralized tolerance policy. |
| L3-C02 Solver stability | Repeated and incremental solves do not drift, oscillate or silently violate accepted constraints. |
| L3-C03 Dependency resilience | Long chains, branching graphs, invalidation and recoverable failures remain consistent; cycles and stale caches are detected. |
| L3-C04 Performance baseline | Representative and stress fixtures are profiled on named target devices; latency/memory thresholds are measured, approved and frozen before release verification. |
| L3-C05 Rendering scalability | Large diagrams remain responsive and vector output remains faithful without viewport-dependent geometry. |
| L3-C06 Persistence compatibility | Schema migration and legacy documents preserve semantics or produce explicit non-destructive migration diagnostics. |
| L3-C07 Recovery/integrity | Save interruption, backup/restore and corruption scenarios do not silently lose or mutate geometry; shared ownership is respected. |
| L3-C08 Diagnostics | Failures identify the relevant object/operation/constraint and are actionable without exposing internal implementation details to end users. |
| L3-C09 Regression corpus | All previously accepted geometry fixtures are retained and run against changes; regressions are traceable. |
| L3-C10 Print fidelity | PDF bounds, clipping, line styles, fills, dimensions and labels are checked against repeatable reference artifacts. |
| L3-C11 Maintainability | Core invariants, module boundaries, supported operation matrix and known limitations are documented. |
| L3-C12 3D architecture only | 3D extension contracts are documented and contract-checked without runtime editor, renderer, camera interaction or user-visible functionality. |
| L3-C13 Release scope integrity | L3 changes are hardening or architecture readiness; any new product capability has a separate owner decision and post-launch or phase allocation. |

### L3 acceptance tests

| Test ID | Procedure / fixture | Pass condition |
|---|---|---|
| E4-L3-01 | Run the numerical corpus with nearly coincident points, near-parallel lines, near-tangent circles and near-zero dimensions. | Results are deterministic and conform to the declared exact/tolerance policy; no arbitrary epsilon-dependent flips. |
| E4-L3-02 | Repeat identical constraint edits and incremental solves over long sequences. | No cumulative drift beyond approved tolerances, oscillation, stale solution or silent constraint violation. |
| E4-L3-03 | Stress dependency graphs with long chains, wide fan-out and diamond dependencies; inject invalid source states. | Recompute order is stable; stale dependents are not displayed as valid; recovery is atomic. |
| E4-L3-04 | Execute a dependency-cycle injection and cache invalidation scenario. | Cycle is diagnosed; caches are invalidated correctly; the last accepted document state remains recoverable. |
| E4-L3-05 | Profile small, representative and stress 2D diagrams on named low/mid/high target Android devices. | Measured interaction latency, recompute time, memory and render time meet thresholds approved and frozen before release testing. |
| E4-L3-06 | Repeat rendering and PDF export for large diagrams and varied viewport/page scales. | Rendering remains responsive and PDF output stays vector-based, deterministic and within approved fidelity criteria. |
| E4-L3-07 | Open documents from each supported schema version and migrate them. | Geometry semantics, IDs and references are preserved; unsupported versions fail safely with actionable diagnostics. |
| E4-L3-08 | Interrupt save, restore backup and exercise damaged/missing geometry references. | No silent data loss or mutation; recovery/diagnostics follow Document Core and Persistence contracts. |
| E4-L3-09 | Trigger solver, construction, dependency and rendering failures. | Diagnostics identify the failing operation/object and recovery action; no unhandled crash or corrupt accepted state. |
| E4-L3-10 | Run the full accepted regression corpus on the release candidate. | All required cases pass; every failure is triaged and linked to an issue or approved exception. |
| E4-L3-11 | Compare reference PDF artifacts across repeated builds. | Output geometry is reproducible within the approved deterministic/fidelity policy; deltas are explained and reviewed. |
| E4-L3-12 | Validate 3D coordinate/point/vector and type-extension schemas using non-operational fixtures. | Contracts are internally consistent and versioned; no 3D runtime execution path or user-facing workflow is introduced. |
| E4-L3-13 | Inspect release changes and acceptance scope against the approved exclusions. | No loci, theorem proving, CAD, projective/non-Euclidean or operational 3D capability has entered the pre-launch deliverable without a new owner decision. |

**Performance threshold rule:** this specification deliberately does not invent numeric latency or memory limits. Phase 2 must define the target-device profile, representative/stress fixture sizes, measurement method and proposed thresholds from PoC/baseline evidence; the owner must approve and freeze them before Phase 3 release acceptance. Once frozen, L3 tests are strict pass/fail against those values.

**L3 exit rule:** all L3-C01…L3-C13 are verified; E4-L3-01…13 pass on the release candidate or have an owner-approved, documented exception; stress/performance, compatibility, recovery, regression and PDF evidence are linked; the 3D architecture check confirms no operational 3D implementation; owner accepts the maturity evidence.

## 6. Overall E4 level and audit closure rules

- L1, L2 and L3 have separate exit decisions. Passing L1 does not imply L2 implementation; passing L2 does not imply L3 maturity.
- L1 contract specification and candidate-independent test design can be completed in Phase 2. Production implementation of the full L2 capability set and L3 hardening/testing remain Phase 3 work under the approved project phase plan.
- Phase 2 E4 functional audit closure requires: approved responsibility/ownership map; complete L1/L2/L3 criteria and acceptance-test specifications; cross-engine dependency/blocker map; explicit phase boundary; open technical decisions with evaluation method/evidence gate; and a truthful evidence ledger.
- Phase 2 audit closure does **not** require pretending L2/L3 implementation tests have already passed. Those tests remain future execution gates.
- Technology/library selection is a separate evidence decision. No package is approved by the acceptance specification itself.
- E4 may be marked functionally audited after the owner accepts this specification and the remaining Phase 2 evidence/technology gates are dispositioned. The engine itself must not be described as implemented or release-ready until its Phase 3 exit criteria are met.

**Current state after this specification:** criteria and expected outcomes are specified in this document. Unless a separate authored test artifact, execution run and result reference is recorded, the corresponding test state remains **Specified**, not Authored, Executed or Passed.
