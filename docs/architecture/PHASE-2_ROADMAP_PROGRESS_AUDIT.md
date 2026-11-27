# Phase 2 — Roadmap Correction & Progress Audit

**Date:** 2026-11-19  
**Branch:** `phase-2-engine-map`  
**Status:** Working audit; Phase 2 remains open.

## 1. Phase status

- Phase 1 — Foundation: **closed** (existing approved Phase 1 document is authoritative).
- Phase 2 — Engine Map & Technology Research: **in progress**.
- Phase 3 — Implementation: **not started and must not begin until Phase 2 closure criteria are satisfied**.

This audit corrects the sequence; it does not close any engine or claim that written PoC source has been executed.

## 2. Seven-engine scope (confirmed)

1. E1 — Page & Canvas Engine
2. E2 — Text Engine
3. E3 — Mathematics & Matrix Engine
4. E4 — Geometry Engine
5. E5 — Chemistry Engine
6. E6 — Assets Engine
7. E7 — Exam & Question Engine

PDF & Print is a critical shared output/integration system and must be researched and contracted. It is not silently dropped because it is not one of the original seven engines.

### Page & Canvas is not Geometry

- Page & Canvas owns workspace, page-space, viewport/camera, zoom/pan, selection, interaction routing, hit testing, transform overlays, snapping/alignment orchestration, and multi-page scene presentation.
- Geometry owns mathematical geometric objects, construction/measurement semantics, constraints, and geometry-specific editing.
- They share rendering/coordinate infrastructure and interaction contracts but have distinct responsibilities. Neither should be merged into one engine.

## 3. Current research inventory (not completion status)

| Engine/system | Research artifacts / baseline | Current status |
|---|---|---|
| Text | Text research + RTL/PDF shaping addendum; native Flutter baseline; RTL PoC test authored | Research ongoing; runtime/manual tests pending |
| Math & Matrix | Candidate comparison, corpus and decision criteria documented | Research ongoing; runtime PoC pending |
| Chemistry | Candidate research and notation risks documented | Research ongoing; offline/render/edit/export PoC pending |
| Page & Canvas | New dedicated research file; architecture direction, boundaries, candidate review, legacy source audit, test matrix | Research ongoing; camera/transform PoC pending |
| Geometry | Preliminary engine-map baseline | Full research not completed |
| Assets | Approved ID-based image lifecycle contract; in-memory portability PoC authored | Lifecycle/device/backup tests pending |
| Exam & Question | Typed domain-model research and PoC test authored | Contracts and legacy migration tests pending |
| PDF & Print | Existing-stack viability researched; vector/text output baseline | Arabic/font/vector/export PoC pending |

The repository's Flutter/Dart runtime is not available in the assistant work session. Do not describe test files as passed. Code/source inspection and GitHub commits are verifiable, but runtime results and Android device evidence remain pending.

## 4. Corrected working sequence

This is a practical research sequence, not a statement that the original engine ordering is being discarded:

1. **Text Engine:** complete source/RTL/font/measurement/PDF-shaping research and decision criteria.
2. **Math & Matrix Engine:** close candidate and source-preservation research; document unresolved runtime gates.
3. **Chemistry Engine:** finish notation/offline/editability/export candidate research.
4. **Page & Canvas Engine:** establish coordinate/camera/interaction/selection/rendering contracts and legacy adapter needs.
5. **Geometry Engine:** research only after the page-space and interaction foundation is clear; preserve separate semantic ownership.
6. **Assets Engine:** complete registry, managed lifecycle, backup/restore, atomicity and reference cleanup contracts.
7. **Exam & Question Engine:** finish typed domain model, question/fragment ownership, numbering, marks, page-flow and legacy adapters.
8. **PDF & Print:** complete vector/text, Arabic shaping, fonts, image resolution, print fidelity and export contracts.
9. **Cross-engine architecture:** finalize shared Document Core/schema, IDs, command/history, persistence, migration, offline/recovery, font/assets resolution, diagnostics and renderer adapters.
10. **Dependency/license audit:** versions, SDK compatibility, licenses, transitive dependencies, Android release/build risk, APK/memory/performance cost, alternatives and reversibility.
11. **PoC/test evidence matrix:** identify authored vs executed tests, expected vs observed results, unresolved risks and device evidence.
12. **Phase 2 closure document:** final engine map, approved contracts/decisions, deferred decisions, migration/implementation sequence, risks, acceptance gates and a Phase 3 plan. Only after review/closure begin Phase 3.


## Update — Legacy feature audit Level 1 moved into Phase 2; teacher-feature architecture groundwork (2026-11-22)

### Level 1 — Legacy application audit: architectural impact (Phase 2)
This is the architectural portion of the legacy application audit originally scoped under Phase 3. It is moved into Phase 2 because the legacy functions must be accounted for before engine contracts and shared architecture are finalized. It is **not** YouTube feature inventory, feature implementation, or acceptance testing.

For each already-identified legacy feature, review and record:
- mapping to the seven engines and shared systems;
- impact on Document Core/schema, data ownership, persistence, storage, assets, text, page composition, PDF/print, and cross-engine contracts as applicable;
- required architectural capabilities, dependencies, risks, gaps, and decisions;
- what must be prepared now versus what remains implementation/functional verification for Phase 3.

Do not repeat the audit from scratch. Preserve the existing feature inventory and its evidence, and continue from the recorded findings. Level 1 closes as an architectural-impact review; it does not claim implementation or functional parity.

### Teacher's three features — architectural groundwork in Phase 2
Prepare engine contracts, data/state behavior, interaction ownership, persistence, and acceptance implications for the three teacher requests, without implementing the features in Phase 2:
1. **Image editing inside a question:** a dedicated image-edit mode for resizing/repositioning, confirm and return to text mode, then lock the image against accidental touch movement.
2. **Move/swap questions:** preserve all question content and linked assets/formatting while moving or swapping; synchronize numbering, marks, and totals.
3. **Enlarge a character or text span:** independently size a selected character/segment, preserving RTL/Bidi, wrapping, mixed content, persistence and reopen fidelity; model this as a text-run capability.

Their implementation is scheduled for early Phase 3 after the relevant E1/E2/E6/E7 contracts stabilize. Phase 2 prepares the architecture only.

### GRADING_AND_MULTI_PAGE_TOTAL — next handset build trigger
The grading fields and multi-page total package is **not scheduled as Phase 2 research/implementation work**. It is held for the first upcoming build that will be installed on the user's handset. The user will explicitly notify when its timing arrives. Do not implement, schedule, or move this package before that trigger.



## Update — YouTube Source 01 features: Phase 2 architectural preparation (2026-11-22)

**Package name:** YouTube Source 01 features. Eight capabilities derived from YouTube/reference material. This package is separate from the three teacher-requested features and Level 1/Level 2 legacy audit checkpoints.

### Phase 2 (preparation only; no feature implementation)
Prepare the eight capabilities across their owning engines: research/feasibility, candidate libraries and licensing, engine ownership, data/model contracts, integration boundaries, persistence/restore, offline behavior, output requirements, dependencies, and acceptance-test requirements. Do not implement user-facing features in Phase 2 and do not defer this architectural preparation to Phase 2.5.

1. Question Builder — question types, structure, options, subquestions, marks and components (Flutter/E7/shared contracts).
2. RTL Math Editor — math notation/equation authoring (E3; bounded WebView evaluation).
3. Matrix Generator — matrix construction/insertion (E3; canonical data and integration remain Flutter-owned).
4. Chemistry Editor — chemical notation, formulas and molecular structures (E5; bounded WebView evaluation).
5. Geometry Canvas — geometric objects, construction, measurement and editing (E4 coordinated with E1).
6. Multi-Version Exams — controlled alternate forms/question variation and relationship preservation (E7/shared document model).
7. Header & Layout — compatibility with protected approved template; no redesign or geometry changes (E1/E7).
8. A4 PDF Export & Print — page/output contracts, A4 mapping and fidelity requirements (shared PDF & Print system).

### Mandatory E3/E5 WebView gate within Phase 2
After foundational contracts for E3/E5 are established, complete and document a bounded PoC/integration gate: evaluate MathLive/KaTeX for E3 and JSME or a verified alternative for E5; validate local/offline assets, lifecycle, structured-data round trip, recovery/error handling, Android performance/resource use and feasibility. Complete and disposition this gate before Phase 2 closes. WebView is forbidden outside E3 and E5.

### Phase 2 tracking/exit
Track this package explicitly. Architectural preparation is not implementation evidence. Do not close the package or Phase 2 without evidence or formal disposition of required gates.

## 5. Phase 2 closure checklist

- [ ] Responsibility boundaries for all seven engines and PDF & Print.
- [ ] Canonical document model and page-coordinate contract.
- [ ] Cross-engine dependency and mutation/command contracts.
- [ ] Storage, backup/restore, offline recovery, schema migrations and stable ID strategy.
- [ ] Technology decisions with alternatives, SDK/version compatibility and license audit.
- [ ] Arabic RTL, text shaping, fonts, math, chemistry, geometry, assets and question composition test corpora.
- [ ] PDF/print renderer independent from editor viewport and widget capture.
- [ ] PoC evidence explicitly distinguishes test source, executed test, manual/device evidence and unverified claims.
- [ ] Legacy compatibility and migration approach (without performing Phase 3 audit prematurely).
- [ ] Performance/memory/APK and failure-recovery risks.
- [ ] Final implementation order, dependency graph, acceptance criteria and deferred features.
- [ ] Phase 2 completion document reviewed and committed.

## 6. Current resume point

Page & Canvas research is underway in:

`docs/architecture/PHASE-2_PAGE_CANVAS_ENGINE_RESEARCH.md`

It is a research draft. Its recommendation is a product-owned finite page workspace using Flutter native canvas/painting primitives with a separate camera/viewport and interaction overlays. Native InteractiveViewer is a baseline/challenger for camera behavior, not an approved production dependency. The document includes a source-based legacy audit of `ExamPage`/`ExamElement` coordinates and current raster PDF capture behavior.

Next actions are to continue Page & Canvas research and refine its coordinate/transform and gesture contracts, then continue through the corrected sequence. Phase 2 remains open until all closure criteria are resolved or explicitly deferred with rationale.


## Update — 2026-11-19 Canvas transform/gesture research expanded

Page & Canvas research now includes a formal scale/translation transform contract, inverse hit-test conversion, round-trip tolerance criteria, focal-point zoom invariant, finite-camera bounds requirements, camera command list, explicit gesture ownership/lifecycle, viewport-stable snapping and touch thresholds, and a native InteractiveViewer vs camera-only challenger disposition. These are documented requirements/recommendations, not runtime validated. The engine remains open; no package approved and no Phase 3 work started.


## Update — Page units and ISO paper preset research

Page & Canvas research now documents ISO A3/A4/A5 preset dimensions, PDF point conversion, a recommendation to review PDF points as canonical page geometry across Document Core/Text/PDF, legacy A4 rounding compatibility, orientation/custom-size behavior, and future Phase 3 test requirements. This is a cross-engine recommendation, not yet a final approved unit decision.


## Update — Geometry Engine research started

Initial Geometry Engine candidate research is now documented in `docs/architecture/PHASE-2_GEOMETRY_ENGINE_RESEARCH.md`. It distinguishes semantic geometric objects and construction calculations from Canvas interactions and generic CAD/drawing packages, evaluates geometry_kit, Ramanujan, Jet CAD 2D, industrial_drawing_flutter, Mafs Flutter and regula2, and records a PoC corpus and licensing/SDK gates. This research is preliminary; no package adopted, no tests executed, and the engine remains open.


## Update — Geometry Engine numerical and construction research expanded (2026-11-19)

Geometry research now distinguishes topological predicates from coordinate constructions, records a scale-aware centralized tolerance policy, rejects fixed epsilon as sufficient robustness, defines intersection outcome categories and a degeneracy fixture list, and recommends staged semantic constructions with provenance before any live dependency graph. geometry_kit remains the first narrow utility audit candidate; Ramanujan is the analytical challenger; Jet CAD 2D is a spatial/editing reference. No package adopted, no tests executed, and Geometry remains open.


## Update — Geometry source audit and integration contracts (2026-11-19)

The Geometry candidate audit advanced from package documentation review to source inspection for geometry_kit 1.3.0. The current source and tests are visible in the upstream repository. The audit identified fixed absolute tolerances and exact comparisons in topology-related methods, a tangent-intersection boolean inconsistency, and unguarded degenerate-input paths. Its tests are authored and visible but were not executed in this session. Its Dart SDK floor (3.5.0) is above this app's declared lower bound (3.4.0).

Ramanujan 1.0.0's published API, BSD-3-Clause metadata, Dart 3.12 minimum and two direct dependencies were checked. Its linked GitHub repository currently returns 404, preventing independent source/test/CI inspection; publisher is marked unverified and the documented generic point-on-segment operation remains unfinished. It is not approved as a dependency.

Initial ownership contracts are now documented for Geometry↔Canvas, Geometry↔Text and Geometry↔PDF & Print, while the canonical page unit remains a cross-engine decision. Geometry remains open; no package is selected, no runtime tests are claimed, and Phase 3 remains not started.


## Update — Focused geometry intersection audit and Canvas contract (2026-11-19)

Direct inspection was expanded to current upstream source and tests for Line, Circle, Ray, Polygon, Ellipse, Arc and Point. The package manifest at repository HEAD declares 1.3.0 / Dart >=3.5, while the pub.dev index snapshot available to this review still displayed 1.2.2; publication of 1.3.0 is therefore not independently confirmed.

Confirmed source-level limitations include: collinear segment overlap collapsed to null; exact-zero denominator checks; fixed absolute length/cross-product tolerances; zero-length segment division in circle intersection; strict circle-circle boolean excluding tangency while point construction returns a tangent point; concentric equal circles represented by empty points; zero-direction Ray unsafe in ray-circle quadratic; polygon validation limited to vertex count; ray-casting vertex-boundary ambiguity; and unvalidated zero/negative radii for circle/ellipse. Ellipse rotation rotates center only, not its axes.

Existing upstream tests cover ordinary intersections and some tangent cases but do not demonstrate the degeneracy, overlap, near-tangent, scale-invariance, metamorphic, or randomized property corpus required by this product. Tests were not executed; findings are source inspection only.

The Geometry↔Canvas boundary is refined: Canvas inverse-transforms screen pointers and owns camera/gesture/selection; Geometry operates only in canonical page coordinates and returns typed hit/intersection/snap/bounds/path/construction results. Screen-space hit/snap tolerances are converted to document-space query options and must not affect topology. Geometry previews are transient; Canvas commits one typed command on gesture completion.

No dependency approved, no tests run, no implementation started. Geometry remains an open Phase 2 gate.


## Update — Product-owned Geometry intersection matrix (2026-11-19)

Created `docs/architecture/PHASE-2_GEOMETRY_INTERSECTION_TEST_MATRIX.md` as the product's independent correctness specification. It covers segment, circle, ray, polygon, ellipse and arc edge cases plus metamorphic, scale-invariance, symmetry, incidence, determinism and finite-output requirements. It defines typed classifications including none, point, twoPoints, overlap, invalidInput, degenerateInput and indeterminate.

Progress classification: **specification authored; executable tests not authored or run**. No runtime/benchmark/fuzz/device evidence is claimed. The matrix is a prerequisite for candidate approval, not a Phase 2 closure by itself. Geometry remains open; no dependency approved; Phase 3 not started.


## Update — Geometry coordinate-frame dependency identified (2026-11-19)

Cross-review of Page & Canvas, Engine Map and Geometry research confirms that canonical page origin, axis direction, unit and precision remain unresolved. PDF points are a candidate recommendation only; legacy 595×842 page dimensions are rounded and require explicit compatibility handling against exact A4 dimensions. The Geometry PoC's Y-down positive arc sweep is a prototype convention, not a product-wide decision.

The intersection matrix now records that unoriented classifications must be reflection-invariant, while signed angles, arc sweeps, winding and left/right semantics require explicit coordinate-frame rules and reflection fixtures. Freeze neither angle semantics nor numeric thresholds before the Page & Canvas / Document Core / Text / PDF cross-engine review. Geometry remains open; no package approved; Phase 3 not started.


## Update — Geometry source audit expanded and Ramanujan disposition (2026-11-19)

- Rechecked upstream geometry_kit repository main at commit d8a2def8d2c136be2572ad3c66c5e292acdf407f and expanded static review to Rectangle, Triangle, Quadrilateral, Ring, Capsule, Polyline, Bézier, Spline, Arc and unit helpers plus corresponding test files.
- Newly documented risks include negative/non-finite dimensions and radii, collinear triangle circumcenter division, scale-dependent fixed epsilons, vacuous convexity for all-collinear quadrilaterals, unsupported concave/self-crossing containment assumptions, zero-length polyline division, fixed-step curve-length approximation, ignored Spline alpha parameter, and incomplete arc multi-turn/equal-angle semantics.
- pub.dev currently lists geometry_kit 1.2.2 as the latest stable release, while the inspected repository main pubspec declares 1.3.0. Treat the source HEAD and published stable artifact as different versions; no 1.3.0 publication is inferred.
- geometry_kit remains not approved as correctness authority. No dependency was added and no upstream or product test was executed.
- Ramanujan 1.0.0 metadata confirms Dart >=3.12, BSD-3-Clause, dependencies fraction/polynomial and an unverified uploader. Its linked GitHub source repository returned 404 on recheck; no authenticated alternate source/tests/CI were established. Decision: exclude it from the adoption shortlist pending verifiable provenance.
- Product-owned intersection/primitive matrix expanded with rectangle, triangle/quadrilateral, ring/capsule, polyline, Bézier/spline, arc/unit and transform/reflection cases. These remain authored specifications only.

**Progress classification:** Source/test audit expanded (static only); candidate decision documented; matrix specification expanded. Runtime tests, fuzzing, benchmarks, PDF/device validation and cross-engine coordinate contract remain pending. Geometry remains open; Phase 2 remains open; Phase 3 not started.


### Version provenance refinement — geometry_kit

The upstream repository also exposes tag geometry_kit-v1.2.3 at 29024bec8bf39d2bf002da44a2401e418f9cda92, in addition to geometry_kit-v1.3.0 at d8a2def8d2c136be2572ad3c66c5e292acdf407f. pub.dev's published stable version listing remains at 1.2.2. The 1.2.3 tag is not proof of a pub.dev release. GitHub compare reports 19 commits from the 1.2.3 tag to 1.3.0; inspected package changes are mainly a new Geometry interface, API/equality adjustments and test relocation/addition, not a substantive correction of the reviewed robustness gaps. The exact published 1.2.2 archive has not been independently audited, so that remains a source-provenance gap.


## Update — Matrix consistency audit and cross-engine contract review (2026-11-19)

- Fixed a global test-ID collision: rectangle cases now use RECT-01…RECT-07; RC- remains reserved for Ray/Circle.
- Removed duplicate section numbering by moving added primitive-family fixtures to section 12; section 11 remains coordinate-frame preconditions.
- Expanded the execution ledger to include rectangle, triangle/quadrilateral, ring/capsule, polyline, Bézier/spline and arc/unit/reflection groups. All remain authored and unexecuted.
- Added matrix maintenance rules: unresolved alternatives are decision prompts, not executable expected assertions.
- Created `PHASE-2_COORDINATE_UNIT_ANGLE_CONTRACT_REVIEW.md` to reconcile Page & Canvas, Document Core, Geometry, Text and PDF & Print.
- Review proposals: top-left/+X-right/+Y-down page frame; PDF-point page units/double precision; exact-mm presets; legacy 595×842 preservation; explicit Y-up local math reflection; radians internally; PDF MediaBox independent of viewport.
- These are proposals only. P1–P8 remain open and unapproved; no migration, production implementation, or package adoption.
- No tests were executed. Phase 2 remains open; Phase 3 has not started.

### Document Core / PDF & Print cross-check (2026-11-19)

- Confirmed the current ExamDocument is schema-versioned JSON stored in SQLite; ExamPage defaults to 595×842 logical units and ExamElement stores legacy x/y/width/height values.
- Typed question/page-fragment modeling remains a research/PoC direction; legacy flat elements and grouped segments must be preserved.
- Current PDF export is a raster image of the rendered page embedded in PDF with editable project payload; it is not vector/text PDF evidence and does not prove exact MediaBox, selectable text, Arabic shaping or print fidelity.
- Therefore P2/P3/P7/P8 remain open: canonical unit, explicit legacy compatibility, Text-to-PDF metrics/shaping, and physical PDF page mapping require PoC evidence.


## Source-backed P1–P8 disposition (2026-11-19)

Direct source review of ExamDocument, ExamPage, ExamElement, editor PDF import/export, document tests, RTL Text PoC and SDK constraint was recorded in `PHASE-2_COORDINATE_UNIT_ANGLE_CONTRACT_REVIEW.md`.

- P1 origin/axes: open; existing model does not encode origin or axis direction.
- P2 canonical unit: open; PDF points are not approved. Current 595×842 legacy values are untyped doubles and generic PDF import normalizes to that frame.
- P3 legacy preservation: approved as a non-destructive requirement only. No silent rescale/reinterpretation. No migration approved.
- P4 math angle frame: open; no persisted geometry convention exists.
- P5 arc serialization: deferred until typed geometry schema exists.
- P6 precision/rounding: open; double storage exists, but no finite-value/range/rounding policy.
- P7 text metrics/direction: open; RTL PoC sets explicit direction but ExamElement does not persist paragraph direction or text-run/font/line metrics; no PDF parity evidence.
- P8 PDF mapping: blocked by current implementation. Export captures a widget PNG and places it on fixed A4; this is not canonical-dimension/vector/text output. Editable JSON attachment is a separate recovery payload.
- Existing model tests cover basic round-trip, not broad legacy numeric precision/migration. No runtime tests were run in this review.

No production changes, schema migration, package addition or PDF redesign occurred. P1/P2/P4/P6/P7 remain open; P5 deferred; P8 blocked. Phase 2 remains open.


## Legacy document fixtures — implementation status (2026-11-19)

- Added four synthetic source-shaped schema-v1 fixtures: omitted/default dimensions, custom fractional geometry, one imported-PDF page, and two imported-PDF pages.
- Added tests for model restore, repeated JSON round-trip, legacy page dimensions, fractional geometry, imported background/text retention and page ordering.
- Added PDF page-size baselines: A4 generated using the same pdf-package A4 page format as the current editor exporter, inspected after reopen through Syncfusion; custom PDF page dimensions are also saved/reopened and inspected.
- Fixture provenance is synthetic/source-shaped, not copied from a real user SQLite database. No actual historical DB backup was available.
- Map round-trip is not SQLite integration. PDF A4 test is not the actual private editor export widget capture path; physical printing, image comparison and import end-to-end remain open.
- CI workflow branch filters now include phase-2-engine-map. No GitHub Actions run has appeared for the branch at audit time; no tests are claimed as passed.
- No production source/schema changes. Phase 2 remains open.


---

## Resume checkpoint after repository inventory closure (2026-11-20)

The repository inventory is now closed and documented on `main` in `docs/project/PROJECT_AUDIT_REGISTER.md`, Section 16. Phase 2 is now the active project stage; Phase 3 remains deferred.

### Corrected Phase 2 evidence snapshot

- Research branch head: `phase-2-engine-map` at `7b0be7bc406f83fd877bd1ae4941263f48fb625c`.
- Relative to the repository-inventory comparison head `main` at `6a8120a04f243e2c0058fd4be2f00b481693534b`, the research branch is 167 commits ahead and 31 behind. It is a separate work/research branch and must not be merged wholesale.
- Its local requirements copy remains v1.1. The authoritative requirements are v1.2 on main; use v1.2 for all new Phase 2 analysis.
- CI run `44625494862` for exact branch head `7b0be7b` completed successfully: dependency resolution, Analyze, Test, release APK build and artifact upload. Artifact `professional-exam-editor-apk`, ID `14579586553`, size 31,393,195 bytes. This does not establish handset install/launch, visual PDF parity or physical print acceptance.
- The ten-step ledger (steps 1–9 complete as review activities; step 10 in progress) is distinct from the twelve Phase 2 closure gates. Neither CI success nor completion of the review activities closes Phase 2.

### Research resume correction

The earlier Section 6 resume sentence that Page & Canvas research was the current next task is historical. Geometry source review, product-owned matrix authoring and Ramanujan exclusion are now documented; their test matrix remains unexecuted. The next research gate is **Text Engine alignment against requirements v1.2**, especially REQ-TEXT-006 Arabic kashida, persisted paragraph direction/runs, and preview/PDF shaping. See the updated Text Engine Research Note.

No dependency adoption, production schema migration, merge to main, template change or Phase 3 work is authorized by this checkpoint. Phase 2 remains NOT CLOSED.


## Update — Phase 2.5 inserted into the project sequence (2026-11-21)

Phase 2 remains active and must close first. A new **Phase 2.5 — Application Feature Consolidation & Scope Review** is inserted after Phase 2 and before Phase 3. Additional application features collected from YouTube/reference material are assigned to this checkpoint rather than left ambiguously between Phase 2 and Phase 3. Their exact inventory must be recovered from source material; it is not available in the current continuity record and must not be guessed.

Phase 2.5 will define feature-by-feature scope, engine/system ownership, dependencies and architectural impact, priority/implementation order, acceptance criteria, verification strategy, and updated Phase 3 plan. Phase 2 must also proactively validate compatibility for the approved deferred requirements: multi-page overall exam total (final question slot becomes total only on the final page; single-page exams unchanged) and E2 independent character/span enlargement for early-grade questions (RTL, wrapping, persistence/reopen). These are architecture requirements now, not implementation tasks now.

Updated gate order: **Phase 2 closure → Phase 2.5 scope review/exit → Phase 3 implementation**.
## Update — corrected Phase 2/2.5/3 implementation sequence (2026-11-21)

Phase 2 remains the current foundation stage. Complete seven-engine specs and integration contracts, and define E3/E5 WebView integration boundaries/data/lifecycle/offline/persistence/output contracts now. Do not implement all application features in Phase 2.

Phase 2.5 remains the YouTube/reference and additional approved feature consolidation gate. Recover the exact inventory from original sources; for each feature establish scope, engine/system owner, dependencies, architecture impact, priority, implementation order, acceptance criteria, and verification plan.

Phase 3 is **incremental and dependency-driven**, not a single serial wait. Start implementation as each responsible engine contract stabilizes. Flutter-native work proceeds independently of Math/Chemistry editors. E3's MathLive/KaTeX PoC and WebView integration begin once E3 contracts are stable; E5's JSME/alternative evaluation and integration begin once E5 contracts are stable. Neither requires all seven engines to be finished first, and neither blocks unrelated native work. WebView remains limited to E3/E5.

Work-package tests and integration checks run continuously through Phase 3. The final gate performs comprehensive cross-engine regression, Arabic/mixed scripts, math/chemistry, geometry, pagination, persistence/recovery, offline operation, PDF A4 and print/device fidelity.

**Sequence:** Phase 2 foundation/contracts → Phase 2.5 feature consolidation and implementation planning → Phase 3 incremental parallel implementation → final integration/acceptance.

## Update — License Center placement and monetization gate (2026-11-23)

The user-approved commercial model and architecture are recorded in [ADR-001 — License Center, Entitlements & Monetization-Ready Architecture](ADR-001-LICENSE-CENTER-AND-MONETIZATION.md).

### Corrected pre-Phase-3 sequence
1. Close Phase 2 against its engine/shared-system evidence and acceptance gates.
2. Complete Phase 2.5 — Application Feature Consolidation & Scope Review, including its exit criteria.
3. Complete the mandatory Monetization-Ready Architecture checkpoint immediately before Phase 3. Review ADR-001 against all seven engines, shared storage, identity, permissions, migration, backup/restore, offline behavior, ads boundary and data protection.
4. Open Phase 3 only after both pre-Phase-3 gates are documented and signed off.

### Approved License Center model
- Administrator-issued, one-time Trial code; administrator sets duration and device cap; expiry results in read-only access.
- One-time paid Base activation code creates a permanent, non-expiring Base license.
- Optional Pro Monthly and Pro Annual entitlements sit above Base; Pro expiry falls back to Base.
- Per-license device cap is administrator-configurable; controlled device transfer is supported.
- Direct APK distribution and manual/local payment confirmation are the initial operating model.
- Administration is through one mobile-first Arabic RTL web dashboard; no separate Android admin app.

### Implementation assignment
Actual License Center implementation is a distinct Phase 3 commercialization work package, after core editor contracts and data-protection behavior are stable and before paid public launch. It must not displace legacy parity or teacher-workflow acceptance. The first usable MVP target is 7–10 working days after prerequisites are ready; this is an estimate, not a guaranteed deadline.

The zero-cost implementation target is GitHub + Cloudflare Pages + Cloudflare Workers + Supabase Free. Do not add a billing method or enable paid upgrades. Verify free-tier quotas and inactivity policies at provisioning; a free-tier pilot is targeted, not permanent production availability guaranteed. No payment processor, ad SDK, paid hosting or live licensing implementation is part of Phase 2/2.5.


## Owner decision update — remote release gate and free public pilot (2026-11-24)

This decision supersedes earlier Phase 2/Phase 3 placement and dashboard-schedule statements in this roadmap.

- Add the minimum Remote Release & Update Gate as an early Phase 2 shared-system deliverable and a hard prerequisite for public APK distribution.
- The gate must include a stable owner-controlled HTTPS endpoint, latest/minimum supported version policy, mandatory/optional update mode, in-app APK download, digest and package/signature validation, Android installer handoff, and offline/failure recovery tests.
- Do not build the full License Center or enable subscriptions in Phase 2.
- After the gate and public-release acceptance pass, launch a direct APK free pilot with full editing access and no activation-code requirement. Target approximately 30 days; owner may extend it. No automatic expiry is authorized.
- Build the complete mobile-first Arabic RTL administration dashboard and License Center during the free pilot as Phase 3 work, alongside legacy parity and teacher-workflow acceptance.
- The previous 7–10-working-day dashboard target is withdrawn. Paid launch is governed by readiness, not a fixed deadline.
- The paid launch remains blocked until commercial-readiness acceptance and explicit owner authorization.
- This update is documentation/roadmap only. Phase 2 remains OPEN; no release-control service or updater is claimed implemented.


---

## Owner-approved baseline — Phase 2 scope, minimum E1 delivery, and change control (2026-11-24)

**Decision status:** FORMALLY APPROVED BY THE PROJECT OWNER. This section is controlling for Phase 2 and supersedes any earlier conflicting wording in this roadmap about the Phase 2 implementation boundary or the implementation placement of E1–E7.

### 1. Phase 2 objective and binding scope

Phase 2 is executed against this roadmap as its sole working baseline. Its scope is the ordered completion of the foundation, the minimum real E1 implementation, the defined research/contracts/PoCs for E2–E7, the shared systems, PDF & Print, required architectural preparation, evidence collection, and all Phase 2 closure gates recorded here.

The seven engines retain their approved identities:
1. **E1 — Page & Canvas Engine.** Deliver the minimum real, integrated, testable implementation defined below during Phase 2.
2. **E2 — Text Engine.** Complete Phase 2 research, architecture/contracts, bounded PoCs and evidence; complete production implementation is assigned to Phase 3.
3. **E3 — Mathematics & Matrix Engine.** Complete Phase 2 research, architecture/contracts, bounded PoCs and evidence; complete production implementation is assigned to Phase 3.
4. **E4 — Geometry Engine.** Complete Phase 2 research, architecture/contracts, test specifications and required evidence; complete production implementation is assigned to Phase 3.
5. **E5 — Chemistry Engine.** Complete Phase 2 research, architecture/contracts, bounded PoCs and evidence; complete production implementation is assigned to Phase 3.
6. **E6 — Assets Engine.** Complete Phase 2 research, lifecycle/data contracts, bounded PoCs and evidence; complete production implementation is assigned to Phase 3.
7. **E7 — Exam & Question Engine.** Complete Phase 2 research, typed domain/ownership contracts, bounded PoCs and evidence; complete production implementation is assigned to Phase 3.

PDF & Print remains a critical shared output/integration system, not an eighth engine. Its Phase 2 contracts, research and required PoCs remain in scope. Shared Document Core/schema, IDs, command/history, persistence, migrations, backup/restore, offline/recovery, font/assets resolution, diagnostics, integration and test infrastructure remain in scope as specified in this roadmap.

### 2. Minimum real E1 implementation required in Phase 2

E1 must not be treated as research-only. Phase 2 must implement and verify a minimum usable Page & Canvas foundation that includes:
- a finite page workspace with the approved page frame and page-space coordinate contract;
- viewport/camera behavior with stable zoom and pan, including focal-point and bounds behavior;
- page rendering and multi-page presentation at the minimum scope required by the document model;
- selection and hit testing in canonical page coordinates;
- core pointer/gesture routing with clear ownership and lifecycle;
- minimum element transform interaction needed for the supported E1 scope (move and resize where defined by the accepted contract), with correct screen/page transform conversion;
- baseline snapping/alignment behavior only to the extent specified by the approved Phase 2 contract;
- integration with the shared document/state boundary without undocumented direct mutation;
- persistence/reopen behavior for the minimum supported page/canvas state;
- regression tests for transform round trips, hit testing, viewport invariants, gesture ownership, bounds and failure cases.

**E1 Phase 2 acceptance:** the above minimum must be implemented in source, integrated with the project architecture, covered by relevant executed automated tests, and demonstrated in an Android build/device workflow where the criterion requires device interaction. Record exact commit, CI run, test names/results, device/environment and observed behavior. A research document, authored test, successful compile, or unexecuted PoC alone does not satisfy this gate.

This is **minimum E1**, not full E1 completion. Advanced canvas/design-surface capabilities and the complete production lifecycle remain within the full E1 implementation in Phase 3.

### 3. Full implementation assignment for E2–E7

No full production implementation of E2–E7 is required to close Phase 2. Their Phase 2 obligations are the research, architectural decisions/contracts, bounded PoCs, dependency/license/SDK reviews, test corpora, integration boundaries and evidence expressly listed in this roadmap. Their complete production implementations remain assigned to Phase 3. Do not silently expand Phase 2 into full E2–E7 implementation, and do not misclassify a Phase 2 PoC as a completed production engine.

### 4. Fixed execution path and owner-only change control

- This approved roadmap is the controlling execution path for Phase 2. Work proceeds in its stated order and through its stated gates; do not skip, reorder, substitute, broaden, or quietly defer a required item.
- No scope change, sequence change, acceptance-criterion change, engine reassignment, or new workstream may be introduced without the owner's explicit prior authorization.
- If new evidence or a technical development appears to require a change, record the evidence and the exact proposed delta as a **change proposal** only. Continue following the current approved baseline; do not apply the proposal until the owner explicitly approves it.
- Routine implementation details that satisfy an already-approved requirement do not constitute a scope change. Any ambiguity that could alter scope or acceptance must be raised for owner decision before proceeding.
- Maintain traceability from every work item to this roadmap, its acceptance criteria, and its evidence. Report deviations immediately; do not normalize them as an updated plan without approval.

### 5. Phase 2 closure and release separation

Phase 2 remains **OPEN** until every applicable Phase 2 closure criterion in this roadmap has passed with evidence and the owner accepts the closure record. Minimum E1 acceptance is a mandatory Phase 2 gate. The minimum Remote Release & Update Gate remains a separate early shared-system workstream and a hard prerequisite for the first public APK; it is not a substitute for engine acceptance and it does not claim that any public release is already ready.

The free public pilot rules remain: direct APK distribution only after the release and public-release gates pass; full editing access; no subscription or activation code; approximately 30 days as a planning target, extendable by the owner; no automatic expiry or fixed shutdown. The former 7–10-working-day dashboard estimate remains withdrawn.

**No implementation or test result is implied by this approval or by this documentation update.** Record each item using the evidence vocabulary already defined in this roadmap.


## Update — Document Identity & Import/Copy Decision Matrix (2026-11-27)

**Workstream:** 3.13 — Document Core Contract  
**Active gate:** Part 1/10 — Document Identity & Snapshot Contract  
**Record status:** Source-audited identity decision baseline. The five identity/migration guardrails have separate explicit owner approval; the remaining detailed identity/copy semantics in this matrix still require owner review. This record changes architecture documentation only. No production code, schema, tests, or CI runs were changed or created.

### A. Identity invariants

1. `DocumentId` is the stable identity of one logical document. Existing IDs must be preserved during migration, including existing `legacy-*` IDs. Do not silently mint a replacement ID for an existing document.
2. `PageId` is a persisted identity independent of page position, content, or ordering. Reorder/move retains the PageId; deleting and recreating a page creates a new PageId.
3. `ElementId` remains stable when an element is edited or moved within its owning document. A duplicated element receives a new ElementId.
4. Page and element identity is scoped to the owning document. The durable composite identity is therefore (DocumentId, PageId) and (DocumentId, PageId, ElementId), unless a later approved contract explicitly requires globally unique IDs.
5. `schemaVersion` describes serialized data shape; it is not a document revision. A separate monotonic `DocumentRevision` is required for committed document state and snapshot consistency.
6. A migration must be idempotent: once an ID is assigned and persisted, later reads or retries must not generate another ID. Migration interruption must be safely retryable without partially publishing a document.

### B. Import and copy decision matrix

| Operation / condition | DocumentId decision | PageId / ElementId decision | Local-data policy |
|---|---|---|---|
| Backup import; same DocumentId and identical canonical snapshot plus asset manifest | Keep existing ID; treat as idempotent no-op | Preserve existing IDs | Do not rewrite the document or duplicate assets; verify/deduplicate assets by stable asset identity/checksum |
| Backup import; same DocumentId but different snapshot | Do not silently replace | Incoming IDs remain attached to the incoming snapshot; remap only if importing as a copy | Default: keep local document and report conflict. Allow replace only after explicit confirmation. Allow import-as-copy with a new DocumentId and fresh PageId/ElementId values |
| Backup import; DocumentId not present locally | Preserve incoming DocumentId | Preserve incoming PageId/ElementId if valid and unique within the document; assign missing IDs once during migration | Import as a new document; asset installation and document publication must be atomic or safely recoverable |
| Legacy import; first import of a source identity | Preserve current compatibility form `legacy-<legacyId>` | Assign and persist PageIds once; preserve existing ElementIds where present, assign missing IDs once | Import as a new document. Record source identity and import fingerprint/migration state so retries do not create duplicates |
| Legacy reimport; same source identity and unchanged source fingerprint | Keep existing DocumentId | Keep all already persisted PageIds and ElementIds | No-op; do not rewrite local content or duplicate assets |
| Legacy reimport; same source identity but source changed or local document was edited | Keep existing DocumentId for the existing local document | Keep existing local IDs; do not rebuild identities in place | Default: preserve local document and report a conflict/update candidate. Replace only by explicit confirmation; alternatively import as a new copy with a new DocumentId and newly assigned PageIds/ElementIds |
| Copy an entire document | Generate a new DocumentId | Generate fresh PageIds and ElementIds for the copy; remap all internal references | Original remains unchanged. Immutable assets may be shared by AssetId; mutable/derived assets require explicit copy-on-write semantics |
| Copy/duplicate a page within a document | Keep DocumentId | Generate a new PageId and fresh ElementIds for every copied element; remap page-local references | Original page remains unchanged; preserve content, formatting and valid asset references |
| Move/reorder a page within a document | Keep DocumentId | Preserve PageId and all ElementIds | Change ordering only; identity and content do not change |

**Fingerprint definition:** The canonical snapshot fingerprint must cover normalized document data and the referenced asset manifest, not transient file paths, timestamps, or serialization key order. The exact canonicalization/hash algorithm remains an implementation-level decision for the later Commit/Assets contracts.

**Legacy mapping constraint:** Do not derive a PageId from the current list index or assume one legacy page maps to one new ExamPage. The current importer can redistribute questions and create pages. Persist a migration mapping keyed by stable legacy source identity and a stable source-page/partition identity; if the source does not expose a stable page identity, persist the generated mapping on first import and reuse it on retries. Never infer page identity from page number alone.

### C. Conflict and recovery rules

- Conflict detection must occur before destructive replacement and before publishing the imported document.
- The default conflict outcome is non-destructive: keep local data and surface the incoming snapshot as a conflict.
- Explicit replace must be transactional across the document record and asset references; orphan cleanup must not delete assets still referenced by another document.
- Import-as-copy must remap DocumentId, PageId, ElementId, and every internal reference consistently.
- A failed/interrupted import must either leave the prior committed document intact or be resumable from a durable import journal. It must not expose a half-restored document.
- Repeated import of the same backup/legacy source must not create duplicate assets or reset local edits silently.

### D. Evidence and current implementation gap

Source inspection established the following current behavior:
- Backup import reconstructs the incoming document and saves it using SQLite `ConflictAlgorithm.replace`; a matching DocumentId therefore replaces the local row.
- Backup assets are written before the document save, so failure/duplicate-import cleanup and atomicity are not established by the current path.
- Legacy import uses `legacy-<legacyId>`, and the importer explicitly documents same-ID reimport as replacement. It rebuilds pages from legacy content and sets `createdAt` to the current import time.
- `ExamPage` currently has no persisted PageId field and its map serialization does not read/write `page_id`.
- Existing tests cover model serialization, legacy fixtures and SQLite reopen behavior, but do not establish Backup conflict policy, safe Legacy reimport after local edits, PageId migration stability, or import atomicity.

Repository review covered the 44 branches enumerated in the current branch inventory for the relevant model/data/test paths. The source variants reviewed did not establish an implemented PageId contract or an import-conflict protection contract. No test was created or run as part of this audit.

### E. Part 1/10 status and next gate

- [x] Trace the five requested import/copy scenarios against current source behavior.
- [x] Record a non-destructive default conflict policy and identity rules for copies.
- [x] Record legacy migration constraints, including page repartitioning and retry stability.
- [ ] Owner review/approval of the remaining identity/copy semantics in this decision baseline (beyond the five already-approved guardrails).
- [x] Complete the JSON/model compatibility inventory and obtain owner approval of the compatibility and instruction-default policies.
- [x] Complete storage/restore and revision/snapshot/read-handle contract investigation and obtain owner approval of the nine Document Core directions.
- [x] Reconcile relevant existing test/CI evidence across all 44 inspected branches; no new tests were created or run.
- [ ] Resolve the remaining identity-matrix approval and perform final Part 1 review.
- [ ] Formal Part 1/10 closure.

**Next action:** Obtain owner review of the remaining identity/copy semantics, then complete the final Part 1 review. No production changes, new tests, or test execution are authorized by this research record.


## Update — JSON and Model Compatibility Matrix (2026-11-27)

**Workstream:** 3.13 — Document Core Contract  
**Gate:** Part 1/10 — Document Identity & Snapshot Contract  
**Baseline inspected:** `main`, `lib/models/exam_document.dart`, `lib/data/exam_database.dart`, and the existing model/legacy fixture tests.  
**Record status:** Source-derived compatibility inventory. The JSON compatibility and instruction-default policies are owner-approved in the decision section below; implementation mechanics remain open. No application code or schema was changed.

### A. Storage layers — do not conflate versions

| Layer | Current representation | Version / meaning | Compatibility consequence |
|---|---|---|---|
| SQLite database | `exams` table; document columns plus `document_json` | SQLite user_version = 2 | Database migrations are separate from document JSON evolution |
| Document row | `id`, `title`, `subject`, `created_at`, `schema_version`, `grade`, `document_json` | `schema_version` defaults to 1 | The current schema version is stored outside the JSON payload |
| `document_json` | JSON object containing `pages`, `sheet_settings`, `exam_language` | No independent revision field | It is the serialized content payload, not a commit/revision identifier |
| PDF embedded project | Attachment envelope with its own `format` / `version` metadata | Separate transport/container version | Must not be treated as SQLite version or DocumentRevision |

### B. ExamDocument row contract

| Field | Current type / source | Current default or requirement | Compatibility finding |
|---|---|---|---|
| `id` | String, row column | Required | Stable document identity; existing values must be preserved |
| `title` | String, row column | Required | Missing value currently fails parsing |
| `subject` | String, row column | Required | Missing value currently fails parsing |
| `created_at` | ISO-8601 String, row column | Required and parsed by DateTime.parse | Invalid/missing values fail parsing; current Legacy importer resets it on reimport |
| `schema_version` | int, row column | Defaults to 1 when absent | Describes data shape only; not a revision counter |
| `grade` | String, row column | Defaults to empty string | Legacy metadata retained outside document_json |
| `document_json` | JSON-encoded String | Required | Contains pages, sheet settings and exam language; missing/invalid JSON fails parsing |

### C. document_json root contract

| Field | Current type | Current default / behavior | Gap or constraint |
|---|---|---|---|
| `pages` | Array of page objects | Missing/null becomes empty list | The constructor default is one blank page, but fromMap with missing pages produces an empty list; these two construction paths are not equivalent |
| `sheet_settings` | Object | Missing/null uses ExamSheetSettings defaults | Nested fields are independently defaulted |
| `exam_language` | String | Only exact `en` remains `en`; all other/missing values normalize to `ar` | Unknown future language values are silently collapsed to Arabic |
| Unknown root keys | Any | Ignored by current model | Unknown fields are not retained on round-trip; forward read compatibility is not lossless |

### D. ExamPage contract

| Field | Current type | Current default | Compatibility finding |
|---|---|---|---|
| `width` | Number converted to double | 595.0 | Historical default page width; decimal values are preserved |
| `height` | Number converted to double | 842.0 | Historical default page height; decimal values are preserved |
| `is_imported_pdf` | bool | false | Missing value is backward-compatible |
| `elements` | Array of element objects | Missing/null becomes empty list | Array order is the current element order |
| `page_id` | Not implemented | None | Must be added by a versioned migration; current parser discards it and current serializer never writes it |

### E. ExamElement contract

| Field | Current type | Current default / requirement | Compatibility finding |
|---|---|---|---|
| `id` | String | Required | Existing element identity is preserved by round-trip |
| `type` | String | Required | No typed enum validation at model boundary |
| `x`, `y`, `width`, `height` | Number converted to double | Required | Missing/non-numeric values fail parsing; decimal geometry is preserved |
| `content` | String | Empty string | Backward-compatible default |
| `font_size` | Number? converted to double? | null | Optional |
| `is_bold`, `is_italic` | bool | false | Backward-compatible defaults |
| `text_alignment` | String | `right` | No supported-value validation at model boundary |
| `side_label_right`, `side_label_left` | String | Empty strings | Legacy side fields are preserved |
| `question_group_id` | String? | null | Groups visual fragments of one logical question |
| `segment_index` | int | 0 | Parser currently requires an integer-shaped value |
| `segment_count` | int | 1 | Parser currently requires an integer-shaped value |
| Unknown element keys | Any | Ignored | Lost on round-trip; no extension-data bag exists |

### F. ExamSheetSettings contract

| Field group | Current keys | Current behavior |
|---|---|---|
| Header / identity | `header_lines`, `grade_label`, `subject_label`, `date_label`, `exam_title` | Defaults supplied when absent; old four-line default and placeholder-dot headers are replaced by the current five-line header |
| Session metadata | `semester`, `academic_year`, `exam_time`, `instruction` | Missing values default; specific old values (`الأول`, `1448هـ`, `ساعتان`) are normalized to empty strings |
| Lower strip / grading labels | `lower_strip_question_label`, `lower_strip_grade_label`, `grade_question_title`, `grade_total_title`, `grade_question_mark_title`, `grade_obtained_mark_title` | Each field has a string default |
| Grade values | `question_grades` | Missing/null becomes empty list; integer values, integral numeric values and parseable integer strings are accepted; invalid values can become null |
| Student / staff | `student_name_label`, `manager_name`, `teacher_name` | String defaults supplied |
| Logo | `logo_path` | Nullable string; path portability is not guaranteed by JSON round-trip |
| Watermark | `show_watermark`, `watermark_opacity`, `watermark_scale` | Defaults false, 0.08 and 0.55; numeric opacity/scale converted to double |

**Observed default inconsistency:** The ExamSheetSettings constructor default for `instruction` is not text-identical to the fallback used by `fromMap()`. The constructor uses “أجب مستعينًا بالله على جميع الأسئلة الآتية:” while the parser fallback uses “أجب مستعيناً بالله عن جميع الأسئلة الآتية:”. This must be resolved as an explicit compatibility decision, not silently normalized during unrelated migration.

**Historical normalization risk:** The header replacement and the three legacy session-value rewrites are semantic transformations, not neutral parsing defaults. Their intended historical scope must be documented and frozen by fixtures before any schema migration changes them.

### G. Serialization, mutability and round-trip findings

- `ExamDocument.toMap()` emits row fields and JSON-encodes the nested payload into `document_json`; it does not emit one flat JSON object containing every model field.
- `ExamPage.toMap()` writes width, height, imported-PDF flag and elements, but no page identity.
- `ExamElement.toMap()` writes all currently modeled fields listed above.
- Current tests demonstrate document/map round-trip, question fragment grouping, PDF embedded attachment survival, legacy defaults, imported PDF page order, and preservation of fractional page/element geometry.
- The fixture tests explicitly preserve decimal dimensions and coordinates over repeated round-trips; no unit conversion is evidenced in those cases.
- Unknown keys are not retained because the model has no extension-data storage.
- Required row fields and required element geometry/identity are strict; malformed or missing required values can throw during parsing.
- The model's `final` fields do not provide deep immutability. Lists supplied to constructors can remain externally mutable; `fromMap()` builds mutable lists; `ExamDocument.pages`, `ExamPage.elements`, `ExamSheetSettings.headerLines`, and `questionGrades` are not defensively frozen/copied at the model boundary.
- The current test suite does not establish deep immutability, unknown-field retention, malformed-input validation, PageId round-trip, or compatibility across future schema versions.

### H. Compatibility policy proposed for the Document Core contract

1. Treat the existing Schema v1 interpretation as frozen: do not silently change units, field meaning, page order, legacy defaults, or historical normalization.
2. Add PageId only through an explicit versioned migration. Preserve every already-migrated PageId; never derive it from list index or regenerate it during reads.
3. Keep DocumentRevision separate from `schema_version` and SQLite user_version.
4. Define explicit behavior for unknown fields: either preserve extension data for forward-compatible round-trip, or reject unsupported future schema versions with a clear error. Silently dropping unknown fields must not be represented as lossless compatibility.
5. Define parser validation and error reporting for required fields, numeric ranges, element types, language values and grade values before Document Core publication.
6. Establish deep immutable snapshots at the Document Core boundary, even if mutable DTOs remain as persistence adapters.
7. Keep filesystem asset resolution and asset existence outside the claim of JSON round-trip fidelity; a preserved `logo_path` or element path does not prove that the referenced file exists after backup/restore.

### I. Part 1/10 progress

- [x] Inventory row-level and nested JSON fields in the current main model.
- [x] Record defaults, required values, legacy normalization and decimal geometry behavior.
- [x] Record unknown-field loss and deep-mutability gaps.
- [x] Owner review/approval of the JSON compatibility policy and instruction-default discrepancy.
- [x] Complete storage/restore, asset, revision, snapshot and read-handle investigation.
- [x] Complete all-branch test/CI evidence reconciliation; no new test or execution was performed.
- [ ] Final Part 1 review and closure.

**Next action:** Resolve remaining identity/copy semantics approval and complete the final Part 1 review. No production changes, new tests, or test execution are authorized by this research record.


## Owner Decision — Identity & Migration Guardrails Approved (2026-11-27)

**Workstream:** 3.13 — Document Core Contract  
**Gate:** Part 1/10 — Document Identity & Snapshot Contract  
**Decision status:** Owner-approved architectural guardrails. This approval establishes the design constraints; it does not claim that the current implementation conforms.

The owner approved the following five rules as fixed reference constraints for the remaining Part 1 investigation and subsequent Document Core decisions:

1. **Backup import conflict safety:** A backup import must never silently replace a locally existing document when the same DocumentId carries different content. The import flow must make an explicit choice among retaining the local document, replacing it only with informed owner approval, or importing the incoming document as a separate copy with new identity.
2. **Legacy reimport protection:** First import must be distinguished from reimport of a source previously imported and subsequently edited locally. Reimport is not authorization to erase local changes; source identity/fingerprint and local-change state must inform conflict handling.
3. **Stable PageId:** Every page must have a persistent identity stored with its page data. PageId must not be derived from page position or regenerated during reorder, read, retry, or migration. A copied page receives a new PageId; a moved/reordered page retains its existing PageId.
4. **Copy and asset lifecycle safety:** Document/page copy operations must apply the agreed identity rules, and asset writes must be coordinated with document persistence. Failed or repeated imports must not accumulate unreferenced/orphaned assets; cleanup must not delete assets still referenced by another document or page.
5. **Idempotent migration:** Migration must be safely repeatable and resumable. Once an identity has been assigned and persisted, subsequent migration attempts must preserve it rather than generate a replacement.

### Enforcement rule

These five guardrails are normative constraints for the Document Core design. Any later proposal or implementation that conflicts with one of them must record an explicit, justified architectural exception, including the affected invariant, reason, data-loss/compatibility implications, and approval before adoption. An undocumented deviation is not acceptable.

### Evidence boundary and current status

- This is an approved architectural decision, not evidence of implementation.
- The previously recorded source findings remain unchanged: current Backup persistence can replace a same-ID row; Legacy reimport currently follows a replacement path; ExamPage has no persisted PageId; and asset writes precede document persistence without established atomic cleanup.
- No production code, database schema, or tests were changed or executed as part of this decision record.
- The storage/restore and revision/snapshot/read-handle investigation remains open. Part 1/10 is not closed.


## Update — Storage, Restore, Asset and Snapshot-Consistency Matrix (2026-11-27)

**Workstream:** 3.13 — Document Core Contract  
**Gate:** Part 1/10 — Document Identity & Snapshot Contract  
**Source baseline:** `main` at `b6891bcc6a170054e3eb06b58f01e95f0078a299` before this documentation update.  
**Scope:** Save/open/close/reopen, Backup export/import, PDF project attachment restore, Legacy import, assets, interruption windows, revision/snapshot consistency, and existing test/CI evidence.  
**Change boundary:** Investigation and documentation only. No production code, database schema, tests, or manual test execution.

### A. Current document lifecycle — source-derived findings

| Lifecycle stage | Current main behavior | Consistency / failure finding |
|---|---|---|
| Create | Home creates a UUID DocumentId, saves the new document, then opens the editor | The initial empty document is persisted before editing begins |
| Open | Home loads all rows through `ExamDatabase.all()`; the selected in-memory model is passed to the editor | No revision token or read handle is attached to the opened model; the editor starts from the list snapshot |
| Edit | Editor copies the page list into mutable state and retains settings/language separately | There is no immutable DocumentSnapshot boundary or revision binding |
| Save | Editor serializes the complete current document and calls SQLite `insert` with `ConflictAlgorithm.replace` | Same-ID writes replace the row; no compare-and-swap, stale-base detection, revision increment, or conflict result exists |
| Overlapping save requests | Editor uses `_saving` and `_saveQueued`; a request arriving during a save sets a flag and returns | The first save is not a revision-bound commit. If the editor is disposed before the first save returns, the `!mounted` return occurs before the queued follow-up save, so queued edits can be lost |
| Editor disposal / app close | Main editor `dispose()` disposes controllers/focus nodes; no save barrier or navigation-pop guard is present | Disposal does not await a pending or queued save. Main `ExamDatabase` has no public close/drain method |
| Reopen | A later `all()` query reconstructs models from SQLite rows | Existing serialization tests establish model/row round-trip, not a formal crash-recovery or revision-consistency contract |

**Relevant source:** `lib/data/exam_database.dart`, `lib/models/exam_document.dart`, `lib/features/editor/exam_editor_page.dart`, `lib/features/exams/exam_home_page.dart`.

### B. SQLite persistence and atomicity boundary

- Main uses database file `professional_exam_editor_v1.db`, SQLite user_version 2, and the `exams` table. Document `schema_version` remains a separate field; neither is a document revision.
- `ExamDatabase.save()` performs one row insert with `ConflictAlgorithm.replace`. This is not a multi-resource transaction covering external asset files.
- `all()` queries the rows ordered by `created_at DESC`; there is no explicit read transaction spanning the later asset reads performed by Backup export.
- Main has no `close()`, active-write counter, in-flight-open coordination, or drain barrier.
- No `revision`, `updated_at`, base-revision, commit token, or per-document write history is stored.
- The SQLite v2 migration only adds the `grade` column. It does not add PageId, revision metadata, asset references, or import journals.

**Conclusion:** SQLite row replacement is the current persistence mechanism, not a Document Core commit protocol. A single row write does not make the row and filesystem assets atomic as one unit.

### C. Backup export matrix

| Step | Current behavior | Risk / gap |
|---|---|---|
| Select documents | Calls `ExamDatabase.instance.all()` and materializes every document | No explicit revision/snapshot token is captured |
| Collect page assets | Reads `image` and `pdf_background` file paths and embeds bytes as Base64 | A missing page asset throws; assets may change between row read and file read |
| Collect logo | Embeds logo bytes only if the referenced file exists | A missing logo is silently left as its original absolute path, so the backup may not be portable |
| Build payload | Writes backup format version 1, export timestamp and document rows | No per-document revision, asset manifest, content hash, or source fingerprint |
| Write file | Writes one timestamp-named JSON file with `flush: true` | No staged/atomic rename protocol or export journal is evidenced |
| Share | Calls the platform share sheet after file creation | Share cancellation/failure does not remove the generated backup file |

**Consistency finding:** The document rows are read first, then referenced assets are read asynchronously. There is no guarantee that the asset bytes correspond to the exact document revision represented by the rows if an asset is replaced or removed during export.

### D. Backup import / restore matrix

| Step | Current behavior | Interruption or repeat-import consequence |
|---|---|---|
| Validate envelope | Checks format, version 1, and that documents is a list | Per-document validation is performed incrementally, not as a complete preflight of the entire backup |
| Prepare directories | Creates Images, ImportedPdf/PageImages and Branding directories | Directories remain even if import later fails |
| Restore page assets | Decodes and writes each asset to a new timestamp/import-index-based path before saving its document | A later parse/write/save failure can leave files that no committed document references |
| Restore logo | Writes a new logo file when the backup value has the backup-image marker | Repeated import creates new copies; no content-hash deduplication or reference tracking |
| Save document | Rewrites `document_json` with local paths, parses the model, and saves one document at a time | A same-ID different-content row is silently replaced; there is no all-backup transaction |
| Continue / return | Increments imported count only after each document save | If a later document fails, earlier documents remain committed while the caller receives an error; the restore is partially applied |
| Retry | Starts a fresh import and generates fresh asset names | Retrying the same backup can duplicate assets even where the document content is identical |

Additional observations:
- The importer sanitizes the original filename with `basename`, but asset identity is still represented by a local path embedded in document JSON.
- No asset registry, reference count, checksum verification, deduplication key, restore journal, staging directory cleanup, or orphan collector is present in this main path.
- A malformed later document can fail after assets and earlier documents have already been written.
- No conflict check compares the incoming DocumentId and content against the local row before saving.

### E. PDF project attachment and generic PDF import

The editor's PDF export builds a visual PDF and adds `exam_editor_project.json` as an embedded attachment. The payload contains the document row map and a map of asset paths to Base64 bytes.

- During export, page image/PDF-background assets and the custom logo are embedded only when their files exist. Missing files are omitted from the asset map while their original paths remain in the document payload.
- During embedded-project restore, a unique `RestoredAssets/<UUID>` directory is created and decoded assets are written before the restored document is returned to the editor and saved.
- If asset decoding, model parsing, or the later SQLite save fails, the created directory/files are not cleaned up by a compensating action.
- If an expected asset key is absent from the attachment, the old path is left in the document instead of failing restore with a missing-asset error.
- Generic PDF import copies the original PDF to `ImportedPdf/Originals`, renders page backgrounds into `ImportedPdf/PageImages`, and saves the model only after extraction completes. A rendering/extraction failure after earlier page images were written leaves those files behind.
- The imported PDF original is retained independently of whether the document save eventually succeeds; no reference/deletion policy is evidenced.

**Important boundary:** The existing `PDF embedded project attachment survives save and reopen` test checks the PDF library's attachment round-trip, not end-to-end app restore, asset completeness, or transactional persistence.

### F. Legacy import and partial-commit behavior

- Legacy import writes the selected old database bytes to a temporary file, reads legacy rows and preferences, constructs each current document, and saves each row sequentially.
- Each generated document uses `legacy-<legacyId>`; the code comment explicitly describes same-ID reimport as replacement.
- If a later legacy row contains malformed question JSON or a later save fails, previously saved documents remain committed. The temporary legacy database is removed in `finally`, but there is no transaction spanning all imported documents.
- Legacy import does not currently persist a source fingerprint, import mapping ledger, last-import state, or local-edit marker.
- Reimport regenerates the page collection from the source and resets `createdAt` to the current time. This can overwrite local edits and change the apparent ordering in the home list.
- Legacy source pages may be repartitioned based on generated content height; therefore old page position cannot serve as stable page identity.

### G. Failure-window matrix

| Failure point | Current observable outcome / risk | Required contract direction |
|---|---|---|
| Process stops during editor save | SQLite may contain the previous committed row or the new row; no revision/history distinguishes the user's latest intended edit | Durable commit result and explicit pending-save barrier |
| Editor is popped while save is active | No main navigation guard; disposal can prevent a queued follow-up save | Close/navigation must await all accepted writes and queued edits |
| Asset write succeeds, DB save fails | Orphan file remains | Stage assets; publish only after document commit; compensating cleanup/recovery journal |
| DB row commits, asset missing or deleted | Document points to an unavailable path | Validate asset manifest before commit and retain assets by stable identity/reference |
| Restore fails on document N | Earlier documents may already be committed; assets for current/earlier docs may remain | Whole-backup preflight and an explicit atomic or resumable batch protocol |
| Same backup imported twice | New asset files are created; same-ID rows replaced | Idempotency key/content hash and reuse of existing asset identities |
| Two exports overlap with edits | Row snapshot and asset bytes may represent different moments | Capture immutable document+asset snapshot at one revision |
| Two editor instances save same DocumentId | Last writer silently replaces earlier row | Base-revision compare-and-swap and conflict outcome |
| Reopen after app restart | Model reloads from current row; no proof of asset integrity or last committed revision | Snapshot validation and asset-integrity reconciliation on load |

### H. Revision, Snapshot and ReadHandle — owner-approved Document Core contract

**Decision status:** Approved by the project owner on 2026-11-27. The nine directions below are normative architectural foundations for Document Core. Implementation details, concrete data structures, storage mechanisms, transaction boundaries, journal format, APIs and migration sequencing remain open to investigation and design. This approval does not authorize production-code or schema changes by itself.

1. **DocumentRevision:** A monotonic per-document commit revision, independent of SQLite user_version and document schema_version. Every successful commit advances it exactly once; failed/conflicted commits do not.
2. **Immutable DocumentSnapshot:** A deep-immutable value containing DocumentId, Revision, schema version, document metadata, ordered PageIds and element data, plus an immutable asset manifest. It must not expose mutable persistence lists.
3. **ReadHandle:** A handle bound to one immutable snapshot/revision. Preview, PDF export, backup export and downstream consumers must read from that same handle rather than re-reading mutable editor state during a multi-step operation.
4. **Base revision on write:** A modification is committed only against the revision it read. If the persisted revision has advanced, return a conflict instead of silently replacing newer data.
5. **Persist-Then-Publish:** Validate and stage the candidate document and all referenced assets; durably commit the document/revision and asset manifest; only then publish the new snapshot to readers.
6. **Publication barrier:** A close, export, backup or navigation boundary must either await accepted writes and obtain a committed snapshot or report that the operation was not committed. It must not treat a queued request as persisted.
7. **Asset lifecycle:** Assets need stable IDs, content hashes, explicit references and safe reclamation. Stage/write/verify first; publish references with the document commit; garbage-collect only assets proven unreferenced after commit.
8. **Backup consistency:** Backup export must capture a single committed document revision and the exact asset bytes named by its manifest. Restore must preflight all records/assets and resolve DocumentId conflicts before publishing any imported state; retries must be idempotent.
9. **Recovery:** A durable operation journal or equivalent state machine must distinguish staged, committed, published and cleanup-pending work so interrupted operations can resume without duplicating IDs or assets.

These nine approved rules operate together with, and do not supersede or weaken, the five owner-approved identity/migration guardrails above. All nine are normative constraints for subsequent Document Core design. Any later proposal or implementation that conflicts with any approved guardrail or any of these nine directions must record an explicit, justified architectural exception, identify affected invariants and data-loss/compatibility implications, and receive owner approval before adoption. Implementation details remain deliberately undecided until investigated and designed.

### I. Existing tests and CI evidence — all-branch focused review

The branch API returned 44 branches. Their recursive trees were inspected for storage, backup, restore, database, asset, revision and legacy-test paths. The relevant existing evidence is:

| Branch / ref | Existing test or evidence | What it establishes | What it does not establish |
|---|---|---|---|
| `main` | `test/exam_document_test.dart`, `test/models/exam_document_test.dart` | Model/JSON round-trip and embedded PDF attachment library round-trip | SQLite lifecycle, backup/restore, asset integrity, conflict safety or crash recovery |
| `phase-2-engine-map` | `test/exam_database_test.dart` | SQLite create/save/reopen/update/delete; same-ID update intentionally replaces the row | Revision checks, safe conflict handling or asset atomicity |
| `phase-2-engine-map` | `test/legacy_document_fixtures_test.dart` | Legacy-shaped model fixtures and repeated JSON round-trips | Execution of the production LegacyImportService against real legacy source databases |
| `phase-2-engine-map` | `test/engine_poc/assets_registry_poc_test.dart` | Research-only asset registry round-trip, duplicate stable-ID rejection and missing-reference behavior | Production asset registry integration or file lifecycle guarantees |
| `phase-2-engine-map` | `test/exam_pdf_export_integration_test.dart` | Research-branch PDF export service packages document and asset bytes into a project attachment | Current main editor's end-to-end restore atomicity |
| `diagnostic/isolate-sqlite-close-reopen` | `test/integration/exam_database_totals_integration_test.dart` | SQLite close/reopen preserves document content used by grade totals | Editor navigation/disposal behavior or asset lifecycle |
| `fix/e1-grade-grid-12-requirements` | `test/integration/exam_editor_pending_save_close_diagnostic_test.dart` | A pending SQLite insert is held while `ExamDatabase.close()` waits; after release, close completes and the document is found after reopen | Actual Android process death/navigation-pop handling or production behavior on current main |

**CI records reviewed:**
- `45607980857` — `phase-2-engine-map`, full Flutter CI, success; logs include the database and legacy fixture tests.
- `45775519415` — `diagnostic/isolate-sqlite-close-reopen`, targeted SQLite close/reopen job, success; log confirms the integration test passed.
- `45824714280` — `fix/e1-grade-grid-12-requirements`, full CI and isolated pending-save/close diagnostic, both jobs success; logs confirm the diagnostic test passed.
- These successful runs belong to their respective branch commits. They do not establish that their code or tests are present on `main`.
- The current `main` source still lacks the `ExamDatabase.close()`/write-drain implementation and injected database constructor present on the diagnostic branch. The main test tree does not contain the database/asset/backup integration tests listed above.
- Main's last inspected Actions history also contained successful runs on earlier commits, cancelled runs for the two recent documentation commits, and a push-triggered run for commit `b6891bcc` that was still in progress when inspected. No manual test command was run during this audit.

### J. Part 1/10 status after this matrix

- [x] Owner-approved five identity and migration guardrails recorded as normative constraints.
- [x] Trace main editor save/open/disposal and SQLite row persistence.
- [x] Trace Backup export/import and identify asset/document interruption windows.
- [x] Trace embedded PDF project and generic PDF asset restoration.
- [x] Trace Legacy import's sequential commit and reimport behavior.
- [x] Inspect relevant storage/asset test files and historical CI runs across all 44 branches.
- [x] Owner review/approval of the JSON compatibility policy and instruction-default discrepancy.
- [x] Owner review/approval of the nine-direction DocumentRevision, DocumentSnapshot, ReadHandle, commit/publication, asset, backup and recovery contract.
- [x] Complete the final cross-review of the approved identity guardrails, JSON policy, storage/restore findings, snapshot contract and all-branch evidence.
- [ ] Owner review/approval of the remaining detailed identity/copy semantics in the decision matrix.
- [ ] Formal Part 1/10 closure.

**Next action:** Obtain owner review of the remaining detailed identity/copy semantics listed in the final review below. Part 1/10 remains open until that approval and formal closure.


## Owner Decision — Document Core Revision, Snapshot and ReadHandle Contract Approved (2026-11-27)

The project owner explicitly approved the nine architectural directions in Section H as the normative foundation of Document Core:

1. Monotonic per-document `DocumentRevision`, independent of database and document schema versions.
2. Deep-immutable `DocumentSnapshot` carrying document identity, revision, schema version, metadata, ordered stable page identities/elements and an immutable asset manifest.
3. Revision-bound `ReadHandle` shared by Preview, PDF, Backup and other readers.
4. Base-revision compare-and-swap; stale writes return a conflict rather than silently replacing newer state.
5. Persist-Then-Publish: validate and stage the candidate and assets, durably commit document/revision/manifest, then publish the snapshot.
6. Publication barriers for close, export, backup and navigation so accepted writes are either committed and represented by a snapshot or explicitly reported as not committed.
7. Stable asset identities, content hashes, explicit references, staged verification and safe post-commit reclamation.
8. Backup consistency against one committed revision and its exact manifest bytes; whole-input preflight, conflict resolution before publication and idempotent restore retries.
9. Durable recovery journal/state machine distinguishing staged, committed, published and cleanup-pending operations.

**Scope of approval:** These are binding architectural directions. Concrete implementation details remain open to investigation and design; this decision does not select a database schema, API, journal representation, transaction implementation or migration sequence, and does not authorize production implementation.

**Compatibility and enforcement:** This approval supplements the five previously approved identity/migration guardrails. Neither set may be weakened implicitly. Any conflict requires a documented architectural exception with rationale, affected invariants, data-loss and compatibility analysis, and explicit owner approval before adoption.

**Evidence boundary:** Documentation/decision only. No production code, schema, tests or test runs are included in this change. The JSON compatibility and instruction-default owner reviews are now complete. Part 1/10 remains open pending owner review of the remaining identity/copy semantics matrix and final closure review.


## Owner Decision — JSON Compatibility and Instruction Defaults Approved (2026-11-27)

The project owner explicitly approved the JSON compatibility policy and the handling of the existing instruction-default discrepancy. These decisions are normative constraints for subsequent Document Core design and migration work.

### A. JSON compatibility policy

1. **Preserve unknown fields:** Unknown JSON keys must survive read/write round-trips at document, page, element and sheet-settings levels. A model read/write cycle must not silently discard data introduced by a newer or external producer.
2. **Explicit backward migrations:** Every supported older document schema must pass through explicit, deterministic and repeatable migration steps. Migrations must preserve document meaning, identity and historical values.
3. **Reject writes for future schemas:** If a document's `schema_version` is newer than the maximum version supported by the running application, the application must not deserialize it into the current model and then save it. It must report the unsupported-version condition and preserve the original serialized bytes unchanged.
4. **Missing versus malformed values:** A missing optional field may receive its documented compatibility default. A present field with an invalid type or value must not silently receive that default; it must follow a defined validation/error or quarantine policy.
5. **No silent reinterpretation of Schema v1:** Existing Schema v1 normalization and compatibility behavior must be retained as explicit historical rules. It must not be removed or reinterpreted implicitly by a later model refactor.
6. **Independent version domains:** SQLite `user_version`, document `schema_version`, and the PDF embedded-attachment format version are separate version domains. None substitutes for, or implicitly advances, another.

### B. Instruction default compatibility

The current source has two distinct defaults, and the approved policy preserves their scope:

- **New document construction:** use `أجب مستعينًا بالله على جميع الأسئلة الآتية:` (the constructor default).
- **Schema v1 deserialization when `instruction` is absent or null:** retain the historical fallback `أجب مستعيناً بالله عن جميع الأسئلة الآتية:`.
- **Explicit stored values:** preserve the stored value exactly, including an explicitly empty string; apply the fallback only when the field is absent or null.
- **Future migration:** if a future schema changes this behavior, the migration must first materialize/preserve the applicable historical value so that migration does not silently rewrite existing documents.
- **Implementation clarity:** when implementation work is authorized, represent these as separately named constants or equivalent explicit compatibility rules. Do not collapse them into one default merely to remove the textual discrepancy.

### C. Evidence and scope

These are owner-approved architectural and compatibility policies, not implementation approval. They do not authorize production-code changes, schema changes, test creation or test execution. Concrete unknown-field storage representation, validation error taxonomy, quarantine behavior and migration mechanics remain open for design. The existing source findings and test/CI evidence remain as recorded in the storage and all-branch review above.

**Owner approval:** Explicitly granted on 2026-11-27 in the project conversation. Both policies are approved as written.



## Part 1/10 — Final Contract Review (2026-11-27)

### Review coverage

The final review cross-checked the identity/import/copy decision matrix, the five approved identity and migration guardrails, the JSON/model compatibility inventory, the approved JSON and instruction-default policies, the save/restore/asset failure analysis, the nine approved Document Core snapshot directions, and the relevant existing test/CI evidence found across the 44 inspected branches.

### Confirmed and owner-approved foundations

- The five identity/migration guardrails are approved and normative.
- The nine DocumentRevision, immutable DocumentSnapshot, ReadHandle, compare-and-swap, Persist-Then-Publish, publication barrier, asset lifecycle, backup consistency and recovery directions are approved and normative.
- The JSON compatibility policy is approved: preserve unknown fields; use explicit repeatable backward migrations; do not write future unsupported schemas; distinguish missing from malformed values; retain Schema v1 historical interpretation; and keep database, document and PDF attachment version domains independent.
- The constructor instruction default and the Schema v1 missing/null-field fallback are explicitly distinct and approved. Explicit stored values, including an empty string, remain unchanged.
- Current-main implementation gaps and historical branch-specific test/CI evidence are recorded separately from approved target architecture. No test is claimed to have been run on the basis of another branch's CI.

### Remaining owner decision blocking closure

The five guardrails do not by themselves approve every detailed rule in the broader identity/import/copy matrix. The following remaining matrix semantics still require explicit owner review:

1. **Element identity:** retain ElementId across edits and moves; mint a new ElementId for a duplicated element; define the durable identity scope as (DocumentId, PageId, ElementId).
2. **Backup identity outcomes:** identical DocumentId plus identical canonical snapshot and asset manifest is an idempotent no-op; a previously unseen DocumentId is imported with valid incoming IDs preserved and missing IDs assigned once.
3. **Legacy mapping:** preserve existing ElementIds where present; persist a stable source-to-page/partition mapping where the legacy source lacks stable page identity; use source identity/fingerprint to distinguish unchanged reimport from changed source or locally edited content.
4. **Copy semantics:** copying a whole document creates new DocumentId, PageIds and ElementIds and remaps internal references; copying a page keeps DocumentId but creates a new PageId and new ElementIds; immutable assets may be shared by AssetId while mutable/derived assets require explicit copy-on-write behavior.
5. **Conflict alternatives:** where an incoming backup or legacy source conflicts with a local document, retain local state by default; replace only after explicit confirmation; or import as a separate copy with remapped identity.

These are architectural identity and data-preservation decisions, not merely implementation details. They remain unapproved as a complete matrix even though overlapping safety principles are already covered by the five approved guardrails.

### Deliberately deferred implementation design

The following remain open for later design and do not constitute evidence of implementation: extension-data storage representation; exact malformed-value error/quarantine taxonomy; canonical fingerprint/hash algorithm; concrete PageId/ElementId generation; migration journal and mapping representation; revision persistence schema; immutable collection implementation; asset registry/reference accounting; transaction boundaries; recovery-journal format; and public APIs. Any implementation or test work remains subject to the all-branch existing-test and CI-history search rule.

### Final disposition

**Part 1/10 is not closed.** The approved foundations are internally aligned at the contract level, but the detailed identity/import/copy matrix still needs owner approval. No production code, database schema, tests or test runs were changed or performed in this final review. Formal closure must wait for the remaining owner decision and a final confirmation that the approved matrix is the authoritative Part 1 contract.



## Owner Decision — Identity, Import, Migration, Copy and Conflict Matrix Approved; Part 1/10 Closed (2026-11-27)

**Workstream:** 3.13 — Document Core Contract  
**Gate:** Part 1/10 — Document Identity & Snapshot Contract  
**Decision:** The project owner explicitly approved all five remaining identity/import/copy semantics in the final contract review. The approval is recorded below as the authoritative completion of the outstanding owner decision.

### A. Approved identity and import/copy semantics

1. **Element identity:** An element retains its `ElementId` through editing and movement. Duplicating an element creates a new `ElementId`. The durable composite identity is `(DocumentId, PageId, ElementId)`.
2. **Backup identity outcomes:** If `DocumentId`, canonical snapshot content and asset-manifest fingerprint match, importing is an idempotent no-op. If the document is not present locally, preserve valid incoming IDs and assign any missing IDs exactly once.
3. **Legacy migration:** Preserve existing `ElementId` values where present. Persist a stable mapping from legacy source identity to generated pages/partitions. Distinguish unchanged reimport from changed source and locally edited content; do not silently overwrite local edits.
4. **Copy semantics:** Copying a document generates new `DocumentId`, `PageId` and `ElementId` values and remaps internal references. Copying a page retains `DocumentId` but generates a new `PageId` and new IDs for its elements. Immutable assets may be shared; mutable or derived assets require copy-on-write.
5. **Conflict resolution:** Keep the local document by default. Replacement requires explicit confirmation. Importing as a separate copy is allowed with a new identity and consistently remapped references.

These five decisions supplement and do not weaken the five previously approved identity/migration guardrails, the nine approved Document Core revision/snapshot/read-handle directions, or the approved JSON and instruction-default compatibility policy. All are normative architectural constraints. Any proposed deviation requires a documented exception, impact analysis and explicit owner approval before adoption.

### B. Formal Part 1/10 closure review

The final review record and the evidence inventory above establish that the Part 1 investigation has covered:

- document, page and element identity, import/reimport, migration, copy and conflict semantics;
- JSON/schema compatibility, unknown-field preservation, malformed-versus-missing values and historical instruction defaults;
- save/open/close, backup/restore, asset lifecycle, interruption and recovery windows;
- DocumentRevision, immutable DocumentSnapshot, ReadHandle, compare-and-swap and publication barriers;
- relevant existing tests and CI evidence across the 44 branches inspected, with branch-specific evidence kept separate from current-main implementation status.

**Disposition: Part 1/10 — Document Identity & Snapshot Contract is formally CLOSED at the architecture/research and owner-decision level.**

Closure does **not** mean the current production implementation conforms, nor does it authorize implementation. The following remain deliberately deferred to their relevant design/implementation gates: concrete ID-generation and canonical-fingerprint algorithms; extension-data representation and validation/quarantine mechanics; migration mapping/journal representation; persistence schema and transaction boundaries; asset registry/reference accounting and copy-on-write mechanics; recovery-journal format; APIs; and executable acceptance tests.

**Evidence boundary:** Documentation and owner decisions only. No production code, database schema or tests were modified or created, and no tests or CI workflows were run for this closure. Historical test/CI results remain attributed only to the branches and commits where they ran. The standing rule remains in force: before creating or running any test, search all repository branches and inspect existing test/CI evidence.

### C. Next gate

Proceed to the next Part 2/10 investigation in the approved roadmap sequence. Keep Phase 2 open; closing Part 1/10 does not close Phase 2, authorize Phase 3, or imply that any engine or production implementation is complete.
