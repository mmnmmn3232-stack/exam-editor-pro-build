# Geometry Engine — Product-Owned Intersection Test Matrix

**Date:** 2026-11-19  
**Branch:** `phase-2-engine-map`  
**Status:** Specification authored; all fixtures unexecuted.  
**Purpose:** Define the product's correctness contract independently of any third-party geometry package.

> This document is a test specification, not executable test code and not evidence of passing behavior. Coordinates are deliberately small, exact fixtures unless a scale/perturbation variant is stated. The eventual implementation must define its numeric policy before converting these cases into assertions.

## 1. Result model and global rules

Every geometric query must return a typed result. The minimum classification vocabulary is:

- `none`: valid inputs with no contact/intersection.
- `point`: exactly one contact point, including endpoint contact and tangency.
- `twoPoints`: two distinct isolated intersection points.
- `overlap`: infinitely many shared points or a non-zero shared interval/curve portion; include overlap geometry where representable.
- `invalidInput`: non-finite or structurally invalid input.
- `degenerateInput`: finite input whose defining dimensions collapse (zero-length segment/direction, invalid zero-radius primitive, zero-area polygon), unless a specific operation explicitly defines point semantics for it.
- `indeterminate`: numerical uncertainty cannot safely be classified; never silently coerce to `none`.

The exact result may carry points, intervals, parameters, feature IDs and diagnostics. Ordering must be deterministic. Duplicate contact points must be coalesced according to a documented construction policy without changing topology classification.

Global invariants:
1. Predicates and constructions share the same classifier; boolean helpers derive from the typed result.
2. All accepted inputs and outputs are finite.
3. Symmetric operations produce equivalent classifications and geometrically equivalent results when operands are swapped.
4. Contact points lie on every participating primitive within the separately documented construction residual bound.
5. Topological classification never uses screen hit-test tolerance.
6. No single global epsilon is accepted as a substitute for robust predicates.
7. Every fixture runs at tiny, ordinary and large uniform scales where meaningful; scaling must preserve classification.
8. Each near-boundary fixture is tested on both sides of the boundary, not only at the boundary.

## 2. Segment ↔ segment

Notation: segment AB and segment CD. Expected result refers to the closed-segment policy.

| ID | A–B | C–D | Expected |
|---|---|---|---|
| SS-01 | (0,0)–(4,4) | (0,4)–(4,0) | point at (2,2) |
| SS-02 | (0,0)–(4,0) | (4,0)–(4,3) | point at shared endpoint (4,0) |
| SS-03 | (0,0)–(2,0) | (3,0)–(5,0) | none (collinear disjoint) |
| SS-04 | (0,0)–(4,0) | (2,0)–(6,0) | overlap interval (2,0)–(4,0) |
| SS-05 | (0,0)–(4,0) | (4,0)–(0,0) | overlap (coincident segments) |
| SS-06 | (1,1)–(1,1) | (0,1)–(2,1) | degenerateInput by default; optional point-primitive adapter may classify point |
| SS-07 | (1,1)–(1,1) | (0,0)–(2,2) | degenerateInput by default |
| SS-08 | (0,0)–(10,0) | (0,1e-12)–(10,1e-12+1e-13) | none; near-parallel disjoint |
| SS-09 | (0,0)–(10,0) | (0,-1e-12)–(10,1e-12) | point near (5,0), subject to robust classification |
| SS-10 | (0,0)–(1,0) | (1+δ,0)–(2,0) | none for positive δ; endpoint point at δ=0; overlap for negative δ |

Required variants: swap AB/CD; reverse either endpoint order; translate; rotate; uniform scale by 1e-9, 1, 1e9. Include δ values above and below the chosen numerical uncertainty bound.

## 3. Segment ↔ circle

Circle center O=(0,0), radius r=2 unless specified.

| ID | Segment | Circle | Expected |
|---|---|---|---|
| SC-01 | (-3,0)–(3,0) | r=2 | twoPoints (-2,0),(2,0) |
| SC-02 | (-3,2)–(3,2) | r=2 | point (0,2), tangent |
| SC-03 | (-3,3)–(3,3) | r=2 | none |
| SC-04 | (2,0)–(4,0) | r=2 | point at endpoint (2,0) |
| SC-05 | (0,0)–(0,0) | r=2 | degenerateInput under segment contract |
| SC-06 | (2,0)–(2,0) | r=2 | degenerateInput; point-on-circle may be exposed by point query, not segment intersection |
| SC-07 | (0,0)–(0,0) | r=2 | degenerateInput |
| SC-08 | (-3,2+δ)–(3,2+δ) | r=2 | none for δ>0; point at δ=0; twoPoints for small δ<0 |
| SC-09 | (-3,0)–(3,0) | r=0 | invalidInput or degenerateInput according to explicit zero-radius policy; never divide by zero |

Verify returned parameters lie in [0,1], roots are sorted deterministically, and no duplicate tangent root is returned.

## 4. Circle ↔ circle

| ID | Circle 1 | Circle 2 | Expected |
|---|---|---|---|
| CC-01 | O=(0,0), r=2 | O=(3,0), r=2 | twoPoints |
| CC-02 | O=(0,0), r=2 | O=(4,0), r=2 | point (2,0), external tangent |
| CC-03 | O=(0,0), r=3 | O=(1,0), r=2 | point (3,0), internal tangent |
| CC-04 | O=(0,0), r=2 | O=(5,0), r=2 | none, separate |
| CC-05 | O=(0,0), r=3 | O=(0,0), r=1 | none, nested |
| CC-06 | O=(0,0), r=2 | O=(0,0), r=2 | overlap/coincident, not empty-list none |
| CC-07 | O=(0,0), r=0 | O=(3,0), r=1 | invalid/degenerate per zero-radius policy |
| CC-08 | O=(0,0), r=-1 | O=(3,0), r=1 | invalidInput |
| CC-09 | O=(0,0), r=2 | O=(4+δ,0), r=2 | none for δ>0; point at δ=0; twoPoints for δ<0 |
| CC-10 | O=(0,0), r=3 | O=(1+δ,0), r=2 | internal near-tangent perturbations on both sides |

A boolean `intersects` must agree with the documented contact policy for external and internal tangency. Coincident circles must be represented as overlap/coincidence, not confused with no intersection.

## 5. Ray ↔ segment and ray ↔ circle

Ray is origin O plus a finite non-zero direction vector D; parameter t must satisfy t≥0.

| ID | Query | Expected |
|---|---|---|
| RS-01 | ray (0,0)+(1,0)t; segment (2,-1)–(2,1) | point (2,0) |
| RS-02 | same ray; segment (-2,-1)–(-2,1) | none (behind origin) |
| RS-03 | ray (0,0)+(1,0)t; segment (2,0)–(5,0) | overlap ray/segment interval |
| RS-04 | ray direction (0,0) | degenerateInput |
| RS-05 | ray origin lies on segment endpoint | point at origin |
| RC-01 | ray (0,0)+(1,0)t; circle center (3,0), r=1 | twoPoints at t=2,4 |
| RC-02 | ray (0,0)+(1,0)t; circle center (3,1), r=1 | point tangent |
| RC-03 | same with center (3,1+δ) | none for δ>0; twoPoints for δ<0 |
| RC-04 | ray origin on circle boundary, direction outward | point at t=0 only |
| RC-05 | zero direction | degenerateInput, no quadratic division |

Also test direction-vector scaling (D and λD, λ>0) without changing geometric locus or classification.

## 6. Polygon interactions and validity

Use closed boundary semantics for containment: interior, edge and vertex are distinguishable classifications, not one ambiguous boolean.

| ID | Polygon / query | Expected |
|---|---|---|
| PG-01 | square (0,0),(4,0),(4,4),(0,4); point (2,2) | inside |
| PG-02 | same; point (5,2) | outside |
| PG-03 | same; point (2,0) | boundaryEdge |
| PG-04 | same; point (0,0) | boundaryVertex |
| PG-05 | horizontal query crossing through a polygon vertex | deterministic single crossing policy; no double count |
| PG-06 | repeated adjacent vertex | invalidInput or normalized with explicit canonicalization report |
| PG-07 | all vertices collinear | degenerateInput |
| PG-08 | bow-tie self-intersecting ring | invalidInput unless self-intersecting fill semantics are explicitly adopted |
| PG-09 | polygon-line collinear boundary overlap | overlap |
| PG-10 | circle tangent to one polygon edge | point/contact |
| PG-11 | circle crossing polygon boundary twice | twoPoints or richer boundary-contact set |
| PG-12 | repeated closing vertex equal to first | accepted only if canonicalization rule is explicit and deterministic |

Test winding reversal, cyclic vertex rotation, translation, rotation and scale. Define fill rule (even-odd or non-zero) before supporting self-intersections. Test holes only if multi-ring polygons enter the v1 model.

## 7. Ellipse and arc validity / semantics

These are validation and semantic tests, not all pairwise intersection tests.

| ID | Input | Expected |
|---|---|---|
| EA-01 | ellipse semi-axis a=0 | degenerateInput or explicit segment model |
| EA-02 | ellipse semi-axis b<0 | invalidInput |
| EA-03 | non-finite center/radius/angle | invalidInput |
| EA-04 | very high aspect ratio, finite positive axes | valid; stable containment/bounds |
| EA-05 | rotate ellipse by π/2 | axes/orientation rotate, not center alone |
| EA-06 | arc negative radius | invalidInput |
| EA-07 | arc sweep crossing 0/2π | normalized according to explicit orientation policy |
| EA-08 | equal start/end angle | explicit zero-arc or full-circle meaning; never implicit ambiguity |
| EA-09 | sweep greater than 2π | reject or explicit multi-turn representation |
| EA-10 | angle normalization at ±π and 0/2π boundaries | deterministic equivalent representation |

## 8. Metamorphic, numerical and determinism suite

For every valid non-degenerate fixture:
- Translation invariance: translate every input by the same vector; classification unchanged and result points translate equally.
- Rotation invariance: rotate all inputs around a common origin; classification unchanged and result points rotate equally.
- Uniform scale invariance: scale all coordinates and radii by positive λ; classification unchanged for λ in a documented stress range (initial target 1e-9, 1, 1e9).
- Operand symmetry: swap operands; classification and geometric result set remain equivalent.
- Endpoint reversal: reverse segment/ring traversal; geometry unchanged.
- Incidence: every constructed point lies on each claimed input primitive within construction residual bounds.
- Determinism: same inputs and options produce same classification, ordering and canonical output.
- Finiteness: no NaN/Infinity in results, bounds, parameters or residuals.
- Near-boundary sweep: test perturbations on both sides of parallelism, tangency, collinearity, containment and orientation changes.
- Seeded property tests: retain every failing seed and minimize it into a permanent regression fixture.

## 9. Tolerance and precision policy required before execution

The implementation decision must separately specify:
1. **Predicate robustness:** orientation, collinearity, inside/outside and topology classification. Prefer adaptive/exact predicates or a justified robust alternative.
2. **Construction precision:** coordinate rounding, residual bounds, duplicate-point coalescing and canonical ordering.
3. **Interaction tolerance:** screen-stable hit/snap radius converted by Canvas into page-space query tolerance; never used to mutate topology.
4. **Serialization precision:** stable document values and round-trip guarantees across save/load/PDF.

A scale-aware uncertainty bound may return `indeterminate`; it must not silently widen/narrow geometry. The canonical page unit is still a cross-engine decision and must be resolved with Document Core/PDF before numeric constants are finalized.

## 10. Execution ledger

| Area | Specification | Executed | Evidence |
|---|---|---|---|
| Segment/segment | authored | no | pending runtime |
| Segment/circle | authored | no | pending runtime |
| Circle/circle | authored | no | pending runtime |
| Ray interactions | authored | no | pending runtime |
| Polygon validity/interactions | authored | no | pending runtime |
| Ellipse/arc validation | authored | no | pending runtime |
| Metamorphic/property tests | authored | no | pending runtime |
| Rectangle validity/contact | authored | no | pending runtime |
| Triangle/quadrilateral validity | authored | no | pending runtime |
| Ring/capsule validity | authored | no | pending runtime |
| Polyline degeneracy | authored | no | pending runtime |
| Bézier/spline parameter and bounds | authored | no | pending runtime |
| Arc/unit/reflection semantics | authored | no | pending runtime |

**Current evidence statement:** this matrix has been authored as a product requirement. No implementation, Dart test, benchmark, fuzz run or Android-device result is implied. Candidate package approval remains blocked until the matrix is implemented and executed against a product-owned kernel or a candidate behind a replaceable adapter.


## 11. Coordinate-frame preconditions and unresolved conventions

The numeric fixtures above define abstract planar coordinates. They do not approve the canonical document coordinate frame or page unit.

Before converting angle/arc and oriented-predicate cases into executable tests, the cross-engine contract must explicitly decide:
- canonical page origin and axis directions (Page & Canvas currently requires these to be specified, not yet approved);
- canonical page unit and exact page-size conversion (PDF points are the current recommendation, not a final approval);
- whether positive angular sweep is clockwise in page coordinates (Y-down) or counter-clockwise in a mathematical Y-up frame;
- the explicit transform between page coordinates and any local mathematical construction frame;
- how legacy page dimensions 595×842 are preserved versus exact A4 dimensions approximately 595.28×841.89 PDF points.

Unoriented intersection classifications (none/point/twoPoints/overlap) must remain invariant under a consistent coordinate reflection. Oriented outputs (signed angles, arc sweeps, polygon winding, left/right side tests) must have explicit sign conventions and dedicated reflection tests. Do not infer a universal Y-up or Y-down rule from Flutter's canvas or from a test fixture.

Until this contract is approved, angle orientation and winding fixtures are specification placeholders, not executable acceptance criteria.


## 12. Additional primitive-family and curve fixtures

These cases extend the earlier intersection matrix after static inspection of Rectangle, Triangle, Quadrilateral, Ring, Capsule, Polyline, Bézier, Spline, Arc and unit helpers. They are product-owned specifications; no fixture has been executed.

### 12.1 Rectangle

| ID | Input | Expected contract |
|---|---|---|
| RECT-01 | width < 0 or height < 0 | invalidInput; do not silently reinterpret dimensions |
| RECT-02 | width = 0 or height = 0 | degenerateInput, unless an explicit line/point adapter is requested |
| RECT-03 | two rectangles share one edge | boundary contact classified separately from positive-area overlap |
| RECT-04 | two rectangles share one corner | point contact |
| RECT-05 | rectangle-line is collinear with one rectangle edge | overlap, not none |
| RECT-06 | negative/non-finite scale or coordinates | invalidInput or explicit transform rejection |
| RECT-07 | rotate 90/ arbitrary angle | preserve semantic rotated geometry; AABB is a separately named derived bound |

### 12.2 Triangle and quadrilateral validity

| ID | Input | Expected contract |
|---|---|---|
| TQ-01 | three distinct collinear triangle vertices | degenerateInput; area magnitude zero, no finite circumcenter claim |
| TQ-02 | near-collinear triangle at tiny/ordinary/large scales | stable classification under uniform scaling |
| TQ-03 | duplicate triangle vertices | degenerateInput |
| TQ-04 | triangle orientation reversed | non-negative area magnitude; orientation available as a separate signed property |
| TQ-05 | quadrilateral with repeated adjacent or non-adjacent vertices | degenerateInput or invalidInput according to explicit structural rule |
| TQ-06 | bow-tie/self-intersecting quadrilateral | invalidInput for simple-polygon contract; never treated as ordinary convex shape |
| TQ-07 | concave quadrilateral point in the reflex region | containment agrees with the selected polygon fill rule |
| TQ-08 | four collinear quadrilateral vertices | degenerateInput; isConvex must not return true by vacuous all-zero turns |
| TQ-09 | same quadrilateral under reversed winding/reflection | containment invariant; signed winding flips predictably |

### 12.3 Ring and capsule

| ID | Input | Expected contract |
|---|---|---|
| RCAP-01 | innerRadius < 0, outerRadius <= innerRadius, or non-finite radius | invalidInput |
| RCAP-02 | innerRadius = 0 | valid disk-like ring only if explicitly supported; document boundary semantics |
| RCAP-03 | negative scale factor | reject as invalid transform or normalize through a documented reflection/absolute-scale rule |
| RCAP-04 | capsule radius < 0 or non-finite | invalidInput |
| RCAP-05 | capsule medial axis has zero length and radius > 0 | circle-equivalent geometry |
| RCAP-06 | capsule medial axis zero and radius = 0 | degenerate point |
| RCAP-07 | capsule axis endpoints coincide or are reversed | deterministic equivalence; no NaN/Infinity |
| RCAP-08 | fromRect with zero/negative/non-finite dimensions | explicit degenerate or invalid result; no negative radius |

### 12.4 Polyline

| ID | Input | Expected contract |
|---|---|---|
| PL-01 | repeated consecutive points among valid points | accepted only with deterministic zero-length segment semantics, or normalized with provenance |
| PL-02 | all points identical | degenerateInput; pointAt must not divide by zero |
| PL-03 | non-finite point coordinate | invalidInput |
| PL-04 | pointAt at exact cumulative boundary after zero-length segment | finite deterministic point and parameter |
| PL-05 | simplify tolerance < 0 or non-finite | invalidInput |
| PL-06 | simplify on zero-length baseline | deterministic result without division by zero |

### 12.5 Bézier and spline

| ID | Input | Expected contract |
|---|---|---|
| CV-01 | Bézier parameter t < 0 or t > 1 | explicit reject or documented extrapolation; never accidental behavior |
| CV-02 | quadratic/cubic all control points coincide | point-degenerate curve with finite length/bounds |
| CV-03 | quadratic extremum between endpoints | tight bounds include true derivative root; conservative bounds separately identified |
| CV-04 | cubic with control points outside actual extrema | bounds contract states exact vs conservative and tests both |
| CV-05 | length approximation at increasing tolerances/sample budgets | bounded convergence/error; fixed sample count alone is not acceptance evidence |
| CV-06 | split at t=0, t=1 and outside interval | endpoint and invalid-parameter semantics explicit |
| CV-07 | spline alpha values 0, 0.5, 1 | output must change according to documented uniform/centripetal/chordal parameterization, or alpha removed |
| CV-08 | adjacent duplicate spline control points | finite position/tangent or explicit degenerate classification |
| CV-09 | tangent at cusp/zero derivative and at final endpoint | no fabricated direction without a documented fallback status |
| CV-10 | sample count <= 0 and out-of-range spline t | explicit validation/extrapolation contract |

### 12.6 Arc and unit semantics

| ID | Input | Expected contract |
|---|---|---|
| AU-01 | startAngle = endAngle | explicitly choose zero sweep or full turn; never infer silently |
| AU-02 | endAngle - startAngle exceeds 2π | multi-turn policy explicit: preserve turns or normalize |
| AU-03 | negative radius or non-finite center/radius/angles | invalidInput |
| AU-04 | negative start/end angle crossing zero | normalized containment and endpoints consistent |
| AU-05 | reflect arc across X or Y axis | geometric locus preserved; signed sweep/winding follows documented sign rule |
| AU-06 | degree/radian conversion round trip | bounded numeric residual; API boundaries identify units |
| AU-07 | Y-up math arc rendered in Y-down viewport | renderer adapter performs explicit transform; semantic arc direction is not silently inverted |

### 12.7 Transform/metamorphic extension

Apply translation, rotation, reflection and uniform positive scaling to every valid primitive-family fixture. Translation/rotation/positive scaling preserve topology classifications; reflection preserves unoriented intersection classes but flips orientation-dependent signs (signed angle, sweep, winding, left/right). Negative scale is tested as reflection plus magnitude, not treated as an ordinary positive scale. All transformed coordinates/results must remain finite and deterministic.


## 13. Matrix maintenance and traceability

- Test identifiers are globally unique within this document. Rectangle cases use the `RECT-` prefix; `RC-` remains reserved for Ray/Circle.
- Section 11 remains the coordinate-frame preconditions section; the added primitive-family cases are section 12.
- Every case in sections 2–8 and 12 is authored only. The execution ledger explicitly includes the added primitive families and records all as unexecuted.
- Before converting specifications to executable tests, resolve open policy alternatives (zero-radius semantics, negative scale, boundary contact, curve extrapolation, equal arc angles and multi-turn arcs) into a versioned product contract. An expected result that still contains alternatives is a decision prompt, not a final assertion.


## 14. Cross-engine frame dependency

The executable geometry acceptance criteria depend on the unresolved P1–P8 decisions in `PHASE-2_COORDINATE_UNIT_ANGLE_CONTRACT_REVIEW.md`. In particular, reflection invariance can be tested abstractly now, but signed angle, winding, arc sweep, tolerance and serialization assertions cannot be finalized until the frame and precision policy are approved. All such tests remain unexecuted.