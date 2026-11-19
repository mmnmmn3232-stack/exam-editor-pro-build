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
**Disposition:** leading utility-library candidate for a focused audit and adapter PoC; not canonical document schema.

### Ramanujan (Dart)
Documentation describes a pure-Dart vector geometry library with points, rectangles, circles, ellipses, affine transforms, line/arc/Bezier segments, analytical intersection operations, splitting, and overlap analysis.
**Strengths:** analytical methods and segment operations may be useful for precise vector rendering and geometry queries.
**Risks:** package maturity, API/version/license, required subset and robustness of intersection cases need verification; not an exam semantic model.
**Disposition:** technical challenger to geometry_kit for analytical/path operations; no adoption.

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

**Recommendation:** keep Geometry Engine's semantic model, validation, construction relationships, educational labels and export contracts product-owned. Audit geometry_kit first for pure math utilities, with Ramanujan as analytical-geometry challenger. Use packages only for isolated calculations if tests pass and licenses/SDK are compatible. Do not import generic drawing or CAD document models as the canonical exam schema.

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
