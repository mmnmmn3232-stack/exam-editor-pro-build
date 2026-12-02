# Phase 2 — Roadmap Correction & Progress Audit

**Date:** 2026-11-30  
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

PDF & Print is one of five mandatory shared-system audit tracks. The five shared systems are Document Core, Command & History, Persistence, Page Flow, and PDF & Print. They are architecture responsibilities spanning the seven engines, not additional engines. Each must have its own requirements, level boundaries where applicable, production-source trace, test-evidence ledger, dependencies and Phase 2 closure disposition. Their independent register is §14 of `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md`. They must not be omitted merely because they are not among the original seven engines.

### Page & Canvas is not Geometry

- Page & Canvas owns workspace, page-space, viewport/camera, zoom/pan, selection, interaction routing, hit testing, transform overlays, snapping/alignment orchestration, and multi-page scene presentation.
- Geometry owns mathematical geometric objects, construction/measurement semantics, constraints, and geometry-specific editing.
- They share rendering/coordinate infrastructure and interaction contracts but have distinct responsibilities. Neither should be merged into one engine.

## 3. Current research inventory (not completion status)

### Shared-system audit track — mandatory and separate from the seven engines

| Shared system | Current evidence status | Remaining Phase 2 work |
|---|---|---|
| Document Core | Basic generic serializable model found; no sole typed acceptance authority evidenced | Complete requirement-to-source trace, canonical invariants, stable IDs, typed adapters, migration and acceptance gates |
| Command & History | No shared production command/undo-redo lifecycle evidenced | Trace all mutation entry points; specify dispatch, reversible commands, commit/cancel, import/restore and cross-engine integration |
| Persistence | SQLite CRUD and narrow v1→v2 migration present | Specify accepted-state boundary, transactional document/assets lifecycle, versioned migrations, recovery and revision history |
| Page Flow | Fixed question-oriented reflow; one segment per question | Complete flow/fragment contracts across E1/E2/E7/Core and test evidence mapping |
| PDF & Print | Raster A4 export and print hand-off present | Complete canonical renderer, page geometry, text/vector, font, asset-resolution and print-fidelity contracts |

This is a sixth audit track alongside the seven-engine reviews, not five new engines. Its current source findings are preliminary and do not constitute Phase 2 closure.

| Engine/system | Research artifacts / baseline | Current status |
|---|---|---|
| Text | Text research + RTL/PDF shaping addendum; native Flutter baseline; RTL PoC test authored | Research ongoing; runtime/manual tests pending |
| Math & Matrix | Candidate comparison, corpus and decision criteria documented | Research ongoing; runtime PoC pending |
| Chemistry | Candidate research and notation risks documented | Research ongoing; offline/render/edit/export PoC pending |
| Page & Canvas | New dedicated research file; architecture direction, boundaries, candidate review, legacy source audit, test matrix | Research ongoing; camera/transform PoC pending |
| Geometry | Dedicated research/specification; owner-approved responsibility map and L1/L2/L3 boundaries | Functional scope approved; technical/PoC/test evidence and Phase 2 closure remain open |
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
5. **Geometry Engine:** preserve separate semantic ownership and use the Page & Canvas coordinate/interaction contracts; the dynamic 2D product scope and L1/L2/L3 boundaries are now owner-approved, while technical/PoC/test evidence remains open.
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


## Update — E4 Geometry scope and level boundaries approved (2026-11-29)

The owner approved the E4 functional responsibility map and its L1/L2/L3 boundaries. The controlling detailed specification is `docs/architecture/PHASE-2_GEOMETRY_ENGINE_RESEARCH.md`; the unified engine record is `docs/architecture/PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md`.

### Approved first-release target
- E4 is a dynamic 2D educational Geometry Engine, not a static shape drawer.
- L2 includes the complete approved 2D editor: semantic objects, educational constructions, constraints, live dependent-object recomputation, measurements, transformations, rendering, interaction, snapping/alignment, validation, layers/groups and integration with Document Core and PDF & Print.
- L1 establishes the 2D architecture, data model and cross-engine contracts.
- L3 hardens the 2D engine (numerical robustness, solver/dependency stability, performance, diagnostics, compatibility, persistence and print fidelity).

### 3D boundary — explicit owner decision
- No operational 3D feature is included in any pre-launch level.
- L1 has no separate 3D deliverable.
- L2 has no 3D implementation.
- L3 may define and verify only a non-operational 3D architectural foundation and extension contracts.
- Operational 3D is post-launch scope and requires a separate owner-approved plan.

### Excluded from pre-launch scope
Loci, theorem/proof automation, CAD workflows and projective/non-Euclidean systems are not part of the first-release E4 scope. L3 is not a parking area for unapproved features.

### L1/L2/L3 acceptance specification update (2026-11-29)

The controlling E4 research specification now contains detailed completion criteria and test procedures:
- L1: 16 completion criteria and 15 architecture/contract acceptance tests.
- L2: 18 completion criteria and 24 operational 2D acceptance tests.
- L3: 13 maturity/future-readiness criteria and 13 acceptance tests.
- Each level has a separate exit rule; evidence states distinguish specified, authored, executed, CI-verified, manually verified and device/PDF/print-verified.
- Performance thresholds are intentionally not invented. Phase 2 must derive candidate thresholds from named-device/fixture baselines and obtain owner approval before Phase 3 release testing.
- L2 production implementation and L3 hardening remain Phase 3 deliverables. The current update does not move implementation into Phase 2.
- The L3 3D check remains non-operational architecture/schema verification only.

Detailed procedures and expected results are in `docs/architecture/PHASE-2_GEOMETRY_ENGINE_RESEARCH.md`; the unified record now summarizes the same gates in `docs/architecture/PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md`.

### Progress classification
Functional scope, responsibility ownership and L1/L2/L3 boundaries: **owner-approved**. Detailed completion criteria and expected acceptance outcomes: **specified and documented**. Executable test authoring/execution, technology/license/SDK evaluation, candidate/PoC evidence and final Phase 2 owner acceptance: **OPEN**. No production implementation, package adoption, executed test pass, Android/device verification or PDF/print acceptance is claimed by this update.


## Owner decision update — E4 dependency and integration review approved (2026-11-29)

The owner approved the detailed E4 dependency review and its seven architectural recommendations. The controlling dependency record is Section 7.5 of `docs/architecture/PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md`.

### Approved cross-engine contracts

- **E1 — Page & Canvas:** E1 owns page workspace, viewport and raw interaction routing; E4 owns geometry semantics. The shared page-space origin, axis direction, unit, precision/tolerance and conversion contract must be resolved before E4 spatial interfaces are frozen.
- **E2 — Text:** E2 owns text source, shaping, RTL and text measurement; E4 owns geometric anchors and attachment relationships for labels. E4 must not duplicate canonical text.
- **E3 — Mathematics & Matrix:** E3 owns shared mathematical/linear-algebra services; E4 owns geometric meaning, constructions, predicates and constraints. CAS selection and full E3 completion are not prerequisites to E4 foundation.
- **E6 — Assets:** E6 owns stable asset identity and lifecycle. Native geometry remains typed vector/domain data, not an image asset. E6 does not block the geometry core.
- **E7 — Exam & Question:** E7 owns question identity, marks, numbering, order and page-flow semantics; E4 supplies typed geometry content. The minimum question-to-content relationship must be defined before freezing the final embedding adapter.
- **Document Core:** E4 validates geometry-domain semantics and submits typed changes; Document Core remains the sole authority for final document-state acceptance/rejection. Command & History coordinates changes/history; Persistence stores accepted state.
- **PDF & Print:** E4 supplies semantic vector geometry independent of viewport/UI state; PDF & Print owns page mapping and PDF/print generation. Vector fidelity is a release integration gate, not a prerequisite to designing E4's semantic model.

### Execution and phase boundary

- Phase 2 may proceed with geometry schema/model, dependency and constraint contracts, validation, measurement/transformation specifications, candidate-independent fixtures, interface design and bounded technology/PoC evaluation in parallel with the relevant peer-engine contract work.
- Resolve each shared contract before freezing the affected interface; do not wait for complete peer-engine implementations.
- Full operational L2 E4 implementation and L3 hardening remain assigned to Phase 3. This approval does not authorize production implementation early.
- The approval records architecture only. It does not claim implementation, integration, PoC execution, test authoring/execution, Android/device verification or PDF/print acceptance.
- E4 dependency review is approved; cross-engine evidence and final E4 Phase 2 audit closure remain open.



## Update — Seven-engine production-source audit continuation (2026-11-30)

**Branch:** `phase-2-engine-map`  
**Scope:** Read-only comparison of current production source against approved/researched engine requirements, with documentation updates only.  
**No implementation, test execution, GitHub Actions run, or APK build was performed in this update.**

### 1. Evidence now recorded

The following preliminary source-to-requirement findings have been added to the living audit register:

| Engine | Source-audit record | Main current-code finding |
|---|---|---|
| E1 — Page & Canvas | Register §4.8 | Basic A4 scene and page navigation exist; production camera, selection, generic move/resize and shared commit lifecycle are not evidenced. |
| E2 — Text | Register §5.8 | Plain-text RTL question editing and whole-question styles exist; canonical paragraph direction, text runs, inline formatting and semantic PDF parity are absent/not established. |
| E3 — Mathematics & Matrix | Register §6.8 | Standalone TeX/matrix authoring and generic rendering branches exist, but the authoring tool is not integrated into the main editor workflow. |
| E4 — Geometry | Register §7.8 | Standalone basic-shape drawing and a limited generic renderer exist; integrated semantic construction/measurement/constraint behavior is not evidenced. |
| E5 — Chemistry | Register §8.8 | Specification audit is closed at specification level; current code shows a limited standalone equation tool and a basic production display branch, not the approved integrated C1–C4 lifecycle. |
| E6 — Assets | Register §9.12 | Specification audit is closed at specification level; production still uses path-based references and lacks the approved stable-ID asset lifecycle. |
| E7 — Exam & Question | main audit register §15 (migrated from standalone E7 audit) | Generic elements and partial grouping exist; the approved typed question/content model, image composition, marks and numbering engines are not implemented. |

The seven-engine summary table in the audit register was reconciled to reflect these source-audit records without upgrading any engine to implementation-complete or test-passed status.

### 2. Interpretation safeguards

- “Specification audit closed” for E5 and E6 refers only to completeness/consistency of their approved specifications. It does not mean the current production app implements those specifications.
- Standalone tools, generic renderer branches, PoCs and authored tests are counted only in their own evidence classes. They are not treated as integrated production workflows.
- The historical CI record for a separate PoC commit is not a CI pass for the current branch head.
- Source inspection does not establish Android interaction, runtime correctness, PDF/print fidelity, performance or backup recovery.
- The seven-engine audit remains open; no Level 1/Level 2 implementation order is inferred from the order of this review.

### 3. Next audit gates

1. Complete the remaining source trace for E1/E2/E3/E4/E5/E6 integration and shared-system boundaries, including Document Core, Command & History, Persistence, Page Flow and PDF & Print.
2. Reconcile the seven engine source findings against the controlling requirements and owner decisions, especially the E5/E6 specification closures and the E7 approved product requirements.
3. Produce one cross-engine gap/ownership matrix distinguishing: missing production behavior, partial integration, PoC-only evidence, approved-but-unimplemented specification, and unresolved decision.
4. Only after the source audit is complete, derive the dependency-aware implementation roadmap and test gates. Do not design or implement the grading/numbering subsystem before that audit and explicit owner approval.
5. Keep Phase 3 blocked until the Phase 2 closure review is updated and accepted.

**Current phase disposition:** Phase 2 remains OPEN. This update records source-audit progress only and does not authorize production implementation, package adoption, schema migration, Phase 2.5 or Phase 3.


### 4. Shared-system source audit — 2026-11-30

The audit register now also records production-source findings for Document Core, Command & History, Persistence, Page Flow, and PDF & Print in §10.

- **Document Core:** a generic serializable document model exists, but no sole acceptance/validation service is evidenced.
- **Command & History:** no shared production command gateway, reversible command model, or undo/redo lifecycle was found in the tracked source tree reviewed.
- **Persistence:** SQLite save/load is operational for the current schema; the inspected database is version 2 with a narrow v1→v2 migration and replace-style writes. Accepted-state/asset atomicity and revision recovery are not established.
- **Page Flow:** current behavior is fixed question reflow across up to three pages; each question currently produces one segment, and an oversized question is rejected.
- **PDF & Print:** raster PDF export and print hand-off are present, with a separate embedded project payload for recovery. A canonical semantic/vector renderer and per-page physical geometry mapping are not established.

These shared-system gaps are critical to the engine dependency map. They explain why the existence of individual editor tools and generic render branches does not yet amount to a complete integrated seven-engine architecture.

### 5. Current audit baseline

The latest source-audit records are preliminary and evidence-limited. E5 and E6 retain their approved **specification-level** closure status, while their production implementation gates remain open. E7 remains open. No engine is marked implementation-complete on the basis of this source review.

The next work is a cross-engine requirements/ownership reconciliation and a dependency-aware gap matrix. Grading/numbering design remains deferred until that reconciliation is complete and the design is explicitly approved. Phase 2 remains OPEN; Phase 3 remains blocked.


### 6. Cross-engine dependency matrix added — 2026-11-30

The audit register §11 now consolidates the source-backed dependencies and shared integration gaps across E1–E7, Page Flow, Document Core, Command & History, Persistence, E6 asset resolution, and PDF & Print.

The matrix is explicitly preliminary and is **not** an implementation order. It identifies seven recurring blockers: absent shared acceptance authority, absent command/history lifecycle, generic rather than typed content payloads, missing production AssetIds, narrow question-only page reflow, raster-only PDF output, and disconnected E3/E4/E5 authoring tools.

The next step is requirements/decision reconciliation against the controlling owner-approved records, not immediate implementation. No grading/numbering design, code changes, test execution, Actions run, or APK build is authorized by this audit update.


## Shared-system requirement-to-source audit update — 2026-11-30

The five shared systems have moved beyond the preliminary gap inventory. The controlling audit register now contains a requirement-to-production-source trace, provisional L1/L2/L3 disposition, and a test-evidence ledger in §14.7–§14.11 of PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md.

**Source-audit results:**
- Document Core: generic serialization exists; stable page/question entities, typed-content admission, central invariants and sole acceptance authority are not evidenced.
- Command & History: no shared command dispatcher, reversible mutation model, Undo/Redo or common import/restore mutation path is evidenced.
- Persistence: SQLite CRUD and narrow v1→v2 migration exist; accepted-state persistence, coordinated document/asset transactions, revision history and crash recovery are not evidenced.
- Page Flow: local question measurement and question-only reflow exist; the builder emits one segment per question, oversized questions are rejected, and the editor path has a three-page cap.
- PDF & Print: raster PDF creation and print hand-off exist; export forces A4, does not establish semantic/vector output or font parity, and has not been physically print-verified in this audit.

**Level classification caution:** the shared-system section previously did not define independent L1/L2/L3 allocations. The new crosswalk uses the common audit vocabulary (minimum integrated foundation / complete foundational capability / production maturity and future readiness) and is explicitly provisional. Exact L3 acceptance criteria for each shared system remain a documentation gap, not an approved scope expansion.

**Evidence discipline:** source and test files were inspected, but no tests, CI workflows, print jobs or APK builds were run in this update. Test source is recorded as authored, not passed.

**Disposition:** all five shared systems remain OPEN. This update does not authorize implementation, migration, test execution or Phase 3 commencement. The next audit pass must reconcile remaining open specification items and inspect the full acceptance/fixture coverage for legacy migration, backup/restore failure paths, Page Flow boundaries and PDF output geometry.


## Isolated shared-system audit sequence — 2026-11-30

The audit method has been changed from a simultaneous five-system pass to sequential, dedicated audits. Document Core is first. Each shared system will have its own standalone audit record, requirement-to-level trace, production source/call-path inventory, test and fixture evidence ledger, external dependency boundary, open decisions and closure checklist. The next shared system will not begin its detailed audit until the current system's audit disposition is explicitly recorded.

**Current system: Document Core — OPEN, Pass 1 baseline completed.** Dedicated audit: [PHASE-2_DOCUMENT_CORE_FUNCTIONAL_AUDIT.md](PHASE-2_DOCUMENT_CORE_FUNCTIONAL_AUDIT.md). The current source review found a generic serializable model but no production Core acceptance/validation service; editor save, new-document creation, backup restore and legacy import paths inspected can write directly to SQLite. REQ-DATA-001–004 remain PROPOSED, while REQ-DATA-005 is APPROVED + VERIFY. Existing legacy fixtures are synthetic and do not prove compatibility with an authentic historical database.

**Sequence:** Document Core → Command & History → Persistence → Page Flow → PDF & Print. This sequence governs the audit work only; it does not approve implementation order or override technical dependency gates. External E1/E6/E7 contracts remain recorded as bounded dependencies while Document Core is audited in isolation.

No application source, database schema, tests, CI workflows or APK artifacts were changed or executed.


## Document Core admission authority owner decision — 2026-11-30

The project owner approved architectural principle **DC-ADM-001**. Document Core is the sole coordinator/authority for final document-candidate admission; E1–E7 retain their domain validation ownership; Persistence must commit only the exact immutable/versioned candidate bound to a valid Core decision, while retaining durable storage, transaction, concurrency and recovery responsibilities. The decision requires protection against mutation-after-admission and stale-decision/TOCTOU races.

The detailed record is [PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md](PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md). This is an architecture decision, not evidence of implementation or route integration. Document Core remains OPEN; L1/L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. No shared system is closed and no transition to Command & History is authorized.

**Change boundary:** documentation/governance only; no implementation or verification performed.

 
## Document Admission Contract design proposal — 2026-11-30

[DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md](DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md) records DAC-DC-001 v0.1 as a proposed technical design companion to approved decision DC-ADM-001. It defines the admission request/result, owner validator contracts, rejection/blocked semantics, exact-snapshot receipt binding, Persistence commit checks, concurrency requirements, four mandatory producer flows, and 26 future proof cases.

The proposal records direct save calls in the inspected editor, Legacy Import, and Backup Restore paths, and the raw-document save API in ExamDatabase. The full source call graph, including new-document creation, remains open. No implementation or tests are claimed.

DAC-DC-001 is not approved for implementation. This documentation does not alter the approved roadmap, phase scope, sequence, or closure gates. Document Core remains OPEN; L1/L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. No transition to Command & History.

## DAC-DC-001 owner approval and technical decision update — 2026-11-30

The project owner approved DAC-DC-001 v0.1 as an engineering baseline for continued design work only. OPEN-DAC-01 is resolved at design level: use a versioned document-specific canonical JSON representation (exam-document-c14n-v1), RFC 8785 canonical JSON rules, and SHA-256 over trusted canonical UTF-8 bytes; preserve list order and exact strings, cover all persisted semantic fields, reject non-finite numbers, and do not hash the current permissive persistence serialization as a substitute. OPEN-DAC-02 is resolved at design level: Persistence owns DocumentRevision = (generationId, sequence); creates establish a fresh generation at sequence 1, updates compare the expected pair and increment sequence atomically, and delete/recreate uses a new generation to prevent ABA/stale replay. Fingerprint and revision serve distinct purposes and both remain required.

The current ExamDocument model has schemaVersion but no persisted revision contract; the current ExamDatabase.save performs replace semantics without an expected-revision comparison. These remain static source observations, not runtime findings. Physical schema, migration, implementation APIs, and tests are not approved or executed.

OPEN-DAC-03, OPEN-DAC-04, OPEN-DAC-05, OPEN-DAC-06 and OPEN-DAC-07 remain OPEN. Document Core remains OPEN; L1/L2 are not met; no Command & History transition is authorized. No code, schema, migration, test, CI, build, APK, or runtime work was performed or authorized.


## Round 1 — Document Core four-round closure plan progress (2026-11-30)

**Round:** 1 of 4 — admission contract design decisions DAC-03…DAC-07.

**Result:** A consolidated owner-review proposal has been drafted in `DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md`: trusted E1–E7 applicability manifest; opaque exact-candidate receipt and bounded threat model; E6 asset staging/promotion/compensation; versioned warning policy preserving E5 advisory scientific warnings; and independent per-candidate partial-success batch semantics. The proposal adds DAC-27…DAC-32 evidence obligations.

**Approval state:** PENDING PROJECT-OWNER APPROVAL. These items are not finally resolved until the owner approves the recommended defaults. External validator contracts/attestations and implementation evidence remain outstanding.

**Next gate:** obtain one consolidated owner disposition on the five proposed design resolutions. Only after approval is recorded may Round 1 be marked design-closed and Round 2 (identity/relationship contract) begin.

**Boundary:** documentation/design only; no implementation, tests, CI, build, migration or runtime work. Document Core remains OPEN; L1/L2 NOT MET; C-L2-A…E OPEN; no Command & History transition.


## Round 2 — Document Core closure plan progress (2026-11-30)

**Round:** 2 of 4 — identity and relationship contract.

**Output:** DIR-DC-001 v0.1 is recorded in `DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md`. It reconciles the approved ownership map and E7 requirements with source findings; separates document-scoped Questions from Pages and page-bound fragments; proposes ID scopes/issuers and explicit semantic order; defines grade-owner and legacy-preservation invariants; distinguishes restore/import/duplicate; and adds DIR-01…DIR-16 proof obligations.

**Important correction:** the prior §16.1 page-nested Question sketch is superseded by the approved normalized graph. Core owns Document/Page; E7 owns document-scoped Question/Part/order/grade; E6 owns assets and normalized asset references; E1 owns placement; Page Flow owns fragments.

**Approval state:** DIR-DC-001 recommendations are PENDING PROJECT-OWNER DISPOSITION. Existing conceptual ownership and E7 product decisions remain approved and are not being re-requested. C-L2-B remains OPEN; Document Core remains OPEN; L1/L2 NOT MET. No implementation or execution authorization.

**Next gate:** obtain the owner's consolidated decisions listed in DIR-DC-001 §12. Round 3 (evidence unification) must not start until Round 2 is dispositioned and documented.


## Update — Document Core Round 3 evidence consolidation (2026-11-30)

The project owner approved DIR-DC-001 v0.1 and all eight recommended identity/relationship defaults. The approved design is recorded in `DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md` §14. This is conceptual design approval only; DIR-01…DIR-16 remain proof obligations.

Round 3 consolidated C-L2-A…E evidence requirements and reviewed the active production `lib/` write routes. The new record is `PHASE-2_DOCUMENT_CORE_ROUND_3_CLOSURE_EVIDENCE_MATRIX.md`. It inventories new-document creation, editor save, generic PDF import, embedded editable-project PDF replace-content, legacy import and backup restore; records direct Persistence save paths; and maps DAC-01…DAC-32 and DIR-01…DIR-16 to gates and accountable owners.

**Current Document Core disposition:** OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. C-L2-A…E remain APPROVED — SCOPE BOUNDARY ONLY and all OPEN. Authored tests remain distinct from executed results; no test/build/migration/runtime result is claimed.

**Next dependency:** obtain owner-specific contracts/attestations and authentic historical samples; close the evidence gaps only when the exact source/contract/run evidence is available. No transition to Command & History before formal Document Core closure.

**Change boundary:** documentation/review only. No code, tests, CI, builds, APK, migrations, database writes, backup/restore operations or runtime/device validation were performed or authorized.


## Update — Round 4 independent evidence authority review (2026-11-30)

The Round 4 review is recorded in `PHASE-2_DOCUMENT_CORE_ROUND_4_INDEPENDENT_EVIDENCE_REVIEW.md`. It establishes that domain owners must produce and attest evidence for their own rules/resources/lifecycle; Document Core validates applicability and candidate-bound integration and alone issues the final admission decision; Persistence separately proves the exact admitted candidate was durably committed; and the project owner accepts the integrated closure package.

The review reconciles stale PENDING snapshots in governance records with the later explicit owner approval of C-L2-A…E as scope boundary only, and distinguishes `DAC-DC-001` design decisions, `DAC-CASE-01…32` evidence cases and `OPEN-DAC-0x` unresolved technical decisions.

**Disposition unchanged:** C-L2-A…E APPROVED — SCOPE BOUNDARY ONLY, all OPEN. Document Core OPEN; L1/L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. No Command & History transition. Documentation/review only; no implementation or verification execution.

## Update — Round 5 owner evidence request preparation (2026-11-30)

The documentation-only Round 5 register is recorded in `PHASE-2_DOCUMENT_CORE_ROUND_5_OWNER_EVIDENCE_REQUEST_REGISTER.md`. It prepares owner-specific evidence requests for Document Core, E1–E7 and the five shared systems, plus the project-owner scope/waiver/final-acceptance role. Each request is bounded to the existing responsibility map and distinguishes source trace, authored tests, executed results and manual/platform evidence. A common response envelope requires exact contract/version, source commit, candidate/fingerprint, procedure/run, environment, result, artifacts, limitations and an owner attestation.

**Requests are PREPARED — NOT ISSUED.** No messages/issues were sent or created; no individuals or deadlines were invented. This does not create implementation tasks or authorize tests, CI, builds, migrations, data operations, device or print verification.

**Disposition unchanged:** Document Core OPEN; L1/L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. C-L2-A…E remain APPROVED — SCOPE BOUNDARY ONLY and all OPEN. No transition to Command & History before formal Core closure and project-owner acceptance.


## Update — Round 6 adversarial audit and request-register freeze (2026-11-30)

Round 6 completed the adversarial review of the Round 5 owner evidence requests. See `PHASE-2_DOCUMENT_CORE_ROUND_6_ADVERSARIAL_REQUEST_REGISTER_AUDIT.md`. The request register is corrected and frozen as a documentation baseline. Key reconciliations include Core vs E1/Page Flow ID ownership, E7 Content Block identity vs E2 TextBlock/TextRun structure, ACCEPTED/REJECTED vs operational BLOCKED semantics, current E5 F1–F4 scope and F5 shared-service ownership, E6 specification-only closure and unresolved OPEN-DAC-05, owner-approved project deletion/retention behavior, PDF & Print output authority, and the no-transition boundary for Command & History.

**Administrative state:** 12 owner requests are READY — PREPARED; OER-CH-01 is READY WITH PHASE HOLD — PREPARED; all 13 are NOT ISSUED. No external messages/issues were sent or created. No implementation, test, CI, build, migration, DB, backup/restore, runtime/device or output verification was performed or authorized.

**Technical disposition unchanged:** Document Core OPEN; L1/L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E APPROVED — SCOPE BOUNDARY ONLY, all OPEN. DIR-01…DIR-16 and OPEN-DAC-03…07 remain open. No transition to Command & History.

**Fixed remaining rounds:** Round 7 evidence intake/adjudication; Round 8 final integrated closure assessment and recommendation. Round 8 is the final round in this sequence; missing evidence means NOT CLOSED, not a new round.


## Update — Round 7 evidence intake and adjudication (2026-11-30)

See `PHASE-2_DOCUMENT_CORE_ROUND_7_EVIDENCE_INTAKE_AND_ADJUDICATION.md`. The read-only repository sweep found no formal owner response packages. Crucially, the Round 5 requests remain PREPARED — NOT ISSUED, so the correct state is NOT ISSUED — NO RESPONSE WINDOW OPEN; no owner is characterized as having failed to respond.

Pre-existing E1 material was assessed as bounded supporting evidence only: minimum-core branch CI run 45694447757 succeeded on exact commit `fb91be3670de059308895f881663fa6d9fd0a69e`, but physical Android and candidate-bound Core integration evidence remain absent. Draft PR #2's grade-grid artifacts and run 45819757231 are a separate bounded slice, not full E1 or PDF/Print/Core acceptance; PR #2 remains open, draft and unmerged. No other owner evidence package was found.

**Round 7:** repository intake COMPLETE; available-artifact adjudication COMPLETE; formal owner-response adjudication BLOCKED by unissued requests/no submitted packages. C-L2-A…E remain OPEN; Document Core remains OPEN; L1/L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. No implementation or verification execution was performed in this round.

**Next and final:** Round 8 integrated closure assessment and owner recommendation. Missing required evidence means NOT CLOSED. No Round 9.


## Final update — Round 8 integrated closure assessment (2026-11-30)

See `PHASE-2_DOCUMENT_CORE_ROUND_8_FINAL_CLOSURE_ASSESSMENT.md`.

**Final determination: DOCUMENT CORE NOT CLOSED. ROUND 8 COMPLETE.** The agreed eight-round sequence is complete; there is no Round 9. The project owner should withhold final closure acceptance on the current record.

Final statuses: Document Core OPEN; L1/L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E all OPEN; DIR-01…DIR-16 remain proof obligations; OPEN-DAC-03…07 remain OPEN; E6 specification-level closure only with production lifecycle evidence open; E7 audit OPEN; Command & History PHASE HOLD.

The thirteen OER requests remain PREPARED — NOT ISSUED; no response window opened and no owner non-response is inferred. Round 7's pre-existing E1 CI and grade-grid artifacts are bounded support only and do not establish full E1, Core admission, receipt-gated Persistence, or PDF/Print acceptance. The closure blockers include integrated candidate-bound admission reports/receipts, atomic Persistence/CAS/read-back/recovery proof, production identity graph, serialization/evolution and authentic legacy corpus evidence, complete producer-route/no-bypass proof, and owner-bound engine/shared-system attestations.

No implementation or verification work was performed or authorized. Any further activity requires a separate explicit project-owner decision and scope; no ninth round is implied.


## Five shared systems architecture reconciliation — Round 1 (2026-12-02)

The new standalone document `PHASE-2_FIVE_SHARED_SYSTEMS_ARCHITECTURE_RECONCILIATION.md` begins a three-round, documentation-only cross-system reconciliation after the bounded system audits/planning tracks.

**Round 1 complete (1/3 — 33%).** Ownership, authority principles, current bounded-audit versus technical dispositions, and stale historical status snapshots have been reconciled against the controlling records. Round 2 will adjudicate dependency edges; Round 3 will finalize the integrated map and carry-forward register.

This is not G3, not implementation planning authorization, and not technical closure. No contracts, OERs, interface freezes, code, tests, CI/build, migrations, runtime/device checks or PDF/print verification are authorized.


## Five shared systems architecture reconciliation — Round 2 (2026-12-02)

**Round 2 complete (2/3 — 67%).** The five-system dependency directions and conditionality have been reconciled. The key corrections are the accepted-unsaved snapshot path to PDF & Print, mediated Core/Page Flow relationship, non-assumed direct Command & History/Page Flow interface, and conditional E3/E4/E5/E6 Page Flow inputs.

No ownerless critical dependency or need for an additional engine/system was identified. Unverified technical interfaces remain open and are not promoted to implementation facts. Round 3 will consolidate the final map and carry-forward register. No contract, OER, implementation or verification is authorized.

## Five-system architecture reconciliation — final disposition (2026-12-02)

**Bounded reconciliation: COMPLETE — 3/3 = 100%.** The final integrated map and carry-forward register CF-01…CF-12 are recorded in PHASE-2_FIVE_SHARED_SYSTEMS_ARCHITECTURE_RECONCILIATION.md §13. The reconciliation is documentation-only and identifies no ownerless critical dependency or need for an additional system/engine.

This result does not technically close any of the five systems and does not alter their existing dispositions:
- Document Core: OPEN / NOT CLOSED; L1/L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE.
- Command & History: bounded audit CLOSED; implementation PHASE HOLD; IG-01…IG-08 OPEN.
- Persistence: audit review CLOSED for audit purposes only; production conformance NOT ESTABLISHED.
- Page Flow: bounded audit CLOSED; L1 PARTIAL, L2 NOT MET, L3 NOT ASSESSABLE; PF-CF-01…09 OPEN; PF-E6 conditional/provisional.
- PDF & Print: bounded audit CLOSED; L1 PARTIAL, L2 NOT MET, L3 NOT ASSESSABLE; NOT READY / NOT ACCEPTED.

No contracts, OERs, interfaces/schemas, implementation order, code, tests, builds, migrations, runtime checks, PDF inspection or physical print verification were created, executed or authorized. Any next phase requires a separate explicit Project Owner decision and scope.


## Five-system audit-register integration — 2026-12-02

The completed five-system architecture reconciliation has now been incorporated into the controlling `PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` §18. The integration includes the reconciled five-system audit-versus-technical status table, E1–E7/shared-system ownership map, canonical mutation and asset/layout/output/import lifecycles, canonical-versus-derived classification, settled/deferred decisions, and the full CF-01…CF-12 carry-forward register.

The introduction and scope summary of the shared-system register were corrected: **all five bounded audits are CLOSED**, including PDF & Print (five rounds, final disposition in its audit plan §12.6). This does not change any technical disposition: Document Core remains OPEN/NOT CLOSED; Command & History remains PHASE HOLD; Persistence production conformance is NOT ESTABLISHED; Page Flow remains L1 PARTIAL/L2 NOT MET/L3 NOT ASSESSABLE; PDF & Print remains NOT READY/NOT ACCEPTED.

The reconciliation document and detailed shared-system/engine edge ledger remain preserved as independent specialist records. Their full chronological histories, edge-level evidence, and source-specific detail were not duplicated wholesale; the audit register now contains the integrated controlling map and carry-forward summary with explicit source references. No file was deleted or renamed.

**Change boundary:** documentation-only. No contracts, OERs, interface/schema freezes, implementation, tests, CI/build, migrations, runtime/device checks, PDF inspection, physical printing or phase transition were created, executed or authorized.

---

## Owner-approved Future Expansion Without Core Rebuild — matrix authored (2026-12-02)

The owner-approved governing standard is recorded in `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` §50. The separate **Future Compatibility Matrix (E1–E7)** has now been authored:

`docs/architecture/PHASE-2_FUTURE_COMPATIBILITY_MATRIX_E1-E7.md`

The matrix translates the standard into an engine-by-engine and shared-system assessment. A requirement-to-source traceability crosswalk (§9.1 of the matrix) has also been added, identifying the controlling engine, E4 research, E6 maturity, E7, roadmap, shared-system and Document Core records; roadmap references were checked and corrected. It distinguishes approved architecture requirements, approved deferred capabilities, specified maturity capabilities, unapproved candidates and open technical decisions. For each engine it records known future capabilities, the minimum Phase 2 foundation, Phase 3/post-launch/separate approval gates, cross-engine dependencies, compatibility risks and proposed architecture verification cases.

### Key scope controls carried into the matrix

- The seven-engine functional audit remains closed at 21 approved levels; this compatibility assessment does not reopen or change E1–E7 responsibilities or level boundaries.
- The three teacher-requested features (question image editing, move/swap/reorder questions, and character/span enlargement) receive Phase 2 contract preparation only; implementation remains early Phase 3 after E1/E2/E6/E7 contracts stabilize.
- Multi-page exam/page-flow compatibility is prepared architecturally; the separate grading and multi-page-total package remains held for the first upcoming handset build trigger, pending the owner's explicit notice.
- Yemen multi-track curriculum support uses one shared content/reference foundation with curriculum/edition/year/track metadata; it does not create separate engine forks.
- E4 operational 3D, E5 L3-A candidates, E6 L3-A candidates, E7 cloud/AI/collaboration/analytics/adaptive/OCR/audio-video/plugin candidates and the possible AI assistant outside E1–E7 retain their existing separate-approval boundaries.
- The five shared systems remain distinct and their current technical dispositions/holds are unchanged.

### Progress and evidence boundary

- Future-compatibility matrix: **AUTHORED — INITIAL CONSOLIDATED PASS**.
- Requirement-to-source traceability, detailed owner contracts and test authoring/execution: **OPEN**.
- Phase 2: **OPEN**; Phase 3: **not started / remains gated by Phase 2 closure**.
- This update is documentation-only. No engine level, functional scope, template, storage decision or implementation sequence was changed. No production code/schema/dependency, executable test, CI/build, migration, runtime/device, PDF or print verification was performed or claimed.

**Next bounded action:** review the matrix's requirement classifications and traceability, then convert only the confirmed Phase 2 foundations into owner-assigned contract work packages while respecting the five-system prerequisites and existing execution order.


## Official audit-path update — three-level and cross-boundary review opened (2026-12-02)

- The prerequisite bounded audits for **Page Flow** and **PDF & Print** are both complete (five rounds each), as recorded in the controlling unified register's §56 and current status in §18.1.
- The previously deferred **Phase 2 Three-Level Separation & Cross-System / Engine Boundary Audit** is now OPEN. Its working record is `PHASE-2_THREE_LEVEL_AND_CROSS_BOUNDARY_AUDIT.md`.
- Round 1 established the controlling baseline, confirmed the entry gate, recorded the 12-owner authority map, and identified a material cross-track L1/L2/L3 taxonomy conflict requiring reconciliation before final execution waves can be declared.
- This is documentation-only. No contracts, OERs, interface/schema freeze, code, tests, CI/build, migrations, runtime/device/PDF/print verification, technical closure or production acceptance are authorized or claimed.
- The current technical dispositions of all five shared systems and seven engines remain unchanged. In particular, Page Flow and PDF & Print are audit-closed but not technically closed; Document Core remains technically OPEN; Command & History remains PHASE HOLD; Persistence production conformance remains unestablished.
- **Next bounded action:** Round 2 owner-by-owner vertical allocation audit, starting with E1/E2/E3/E7 approval and classification status, then reconciling E4/E5/E6 and the five shared systems against the same cross-track taxonomy.
