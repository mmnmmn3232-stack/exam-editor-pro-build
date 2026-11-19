# Phase 2 — Geometry Engine (E4) Candidate Research

**Updated:** 2026-11-19  
**Status:** Initial research; candidate evaluation open. No package selected or installed.  
**Scope:** Exam diagrams, geometric objects, measurement/labels, editing and deterministic vector rendering. This is not a CAD product or a dynamic-geometry theorem solver.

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

### Advanced candidates (must be evaluated, not automatically included)
- Parallel/perpendicular construction tools.
- Midpoint, perpendicular foot, angle bisector and triangle centers.
- Constrained points (on line/circle), dependent constructions and relation graphs.
- Dynamic diagrams where moving source points recomputes dependent objects.
- Loci, conics, proof/theorem automation, 3D geometry.

Do not turn the exam editor into a full GeoGebra/CAD clone. Include advanced construction capability only when it materially supports exam-question authoring and can be implemented without destabilizing the core.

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

The initial product should focus on precise static and editable diagrams and selected construction helpers. Full dynamic geometry, loci, theorem automation, projective/non-Euclidean systems and CAD are deferred unless a future requirement proves their value.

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


## 10. Static vs. dependent construction decision

Adopt a staged semantic model rather than a full dynamic-geometry system in v1:
- v1 objects are semantic and editable; points, segments, rays, circles, arcs, angles, triangles and polygons retain their types and parameters.
- Construction commands may create results such as midpoint, perpendicular foot, bisector, intersection, centroid, incenter, circumcenter and orthocenter. Initially, each result may be materialized as an editable object with explicit provenance metadata rather than requiring a live dependency graph.
- Reserve stable source IDs, typed construction parameters, and a versioned construction-operation vocabulary so a future dependency graph can be introduced without replacing the document format.
- Dynamic recomputation, branch continuity, constraints and loci remain deferred until a validated educational use case and prototype justify their complexity.
- When a source object changes, v1 must not imply that derived objects automatically update unless that behavior is explicitly implemented and surfaced.

This avoids misleading users about live dependencies while preserving a migration path toward dynamic constructions.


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

1. Define the required primitive/operation matrix for school exam diagrams.
2. Inspect candidate source/tests and reproduce required cases in a controlled PoC.
3. Compare geometry_kit vs Ramanujan for intersection semantics, degeneracies, transformations, API fit and performance—not just feature count.
4. Audit license, transitive dependencies, SDK constraints, maintenance and package change history.
5. Validate semantic model, construction provenance and future dependency migration path.
6. Define Canvas interaction contracts for snapping/hit testing and PDF vector path contracts.
7. Record tested evidence separately from authored test cases; runtime/device execution remains unavailable in this research session.

Geometry Engine research remains open; this update does not approve a package or close the engine.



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


### 14.9 Version provenance refinement

The upstream repository exposes two relevant package tags: geometry_kit-v1.2.3 at commit 29024bec8bf39d2bf002da44a2401e418f9cda92 and geometry_kit-v1.3.0 at commit d8a2def8d2c136be2572ad3c66c5e292acdf407f. pub.dev's stable versions page still lists 1.2.2 as the latest published stable release; neither repository tag is evidence that 1.2.3 or 1.3.0 was published to pub.dev. The 1.2.3 tag is an upstream repository tag, not a published release in the package version listing.

A GitHub compare of the 1.2.3 tag to 1.3.0 shows 19 commits ahead. For the inspected geometry_kit package, the principal source changes include introduction of a Geometry interface and implementation/equality/hashCode adjustments; the reviewed Spline interpolation change adds the interface/translate method but leaves the alpha parameter unused in the interpolation polynomial. The compare also moves/renames test files and adds a geometry smoke test. This does not establish that the published 1.2.2 archive is byte-for-byte equivalent to either tag. Therefore, the detailed audit is explicitly attributed to upstream 1.3.0 source, with 1.2.3 as a separate upstream tag; published 1.2.2 artifact-level audit remains a provenance gap.
