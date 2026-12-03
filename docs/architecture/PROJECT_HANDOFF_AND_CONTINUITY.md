# Exam Editor Pro — Project Handoff & Continuity Document

**Document type:** Authoritative working handoff / continuity checkpoint  
**Last updated:** 2026-12-03  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Working branch:** `phase-2-engine-map`  
**Project phase:** Phase 2 — Engine Map & Technology Research  
**Overall status:** In progress; Phase 1 closed; Phase 3 not started.

> This document is the first-read checkpoint for resuming work in a new conversation. It records verified project direction and the known working state at the date above. When source files or GitHub state disagree with this document, inspect the repository and update this document; do not silently assume either is current.

---

## Current continuation checkpoint — 2026-12-03

This section is the current first-read status. Older dated checkpoints below remain as historical evidence and must not override these later verified states.

- **Phase structure:** Phase 1 CLOSED; Phase 2 OPEN; Phase 3 NOT STARTED; Phase 4 reserved for integration/operationalization. Phase 2.5 is abolished and is not a gate.
- **Current workstream:** Phase 2–3 Comprehensive Decision & Feature Inventory, rounds 35–49. Round 48 completed the 48-branch recursive tree census and path/blob comparison; Round 49 reconciled new E1–E7 branch evidence without changing specification status or promoting branch-local CI into production acceptance. SRC-NEW-164 records Round 49. Current progress remains R0 91%, R1 99%, R2 99%, overall 85%; these are inventory/source-reconciliation measures only.
- **Inventory scope:** 318 unique INV records are retained (165 INV-OLD and 153 INV-NEW), together with 250 SRC identifiers (94 SRC-OLD and 156 SRC-NEW after Round 49). The 48-branch tree census and E1–E7 evidence reconciliation are complete at their declared documentation scope, but semantic review of all branch deltas, remaining historical/late-decision reconciliation, duplicate/supersession adjudication and the final omission sweep remain open. Do not treat this as implementation or production acceptance.
- **Latest completed audits:** Round 43 reconciled legacy branch feature source pins; Round 44 completed asset/font/dependency parity; Round 45 corrected current Phase 3/ADR phase-gate wording; Round 46 reconciled branch-only E1/PDF/G3 sources; Round 47 repaired inventory consistency; Round 48 completed all 48 recursive branch-tree scans; Round 49 reconciled branch-only evidence against E1–E7. See `audits/ROUND-43_...` through `audits/ROUND-49_...`, especially `ROUND-48_BUILD_BRANCH_TREE_AND_SOURCE_PIN_AUDIT.md` and `ROUND-49_ENGINE_BRANCH_EVIDENCE_RECONCILIATION.md`.
- **Current branch:** `phase-2-engine-map`. Round 48's final multi-file documentation reconciliation is committed on this branch; fetch live HEAD before any subsequent write. The pre-reconciliation checkpoint was `e698868725726a13e6a5252d4749412cf657f90b`.
- **Build PR #2:** OPEN / DRAFT / UNMERGED; head `1b16ea901506bfaf7c35c567cef6df52904bac42`. Run #198 (ID `45824714280`) passed Analyze, the complete test suite, APK build and artifact upload on that exact head. The PR remains draft and physical Android visual verification remains outstanding; CI success does not establish merge or full acceptance.
- **Build PR #22:** OPEN / DRAFT / UNMERGED; head `2d8031babb045acb15ce58fdf50975f7f4a4eba8`, base `g3-closeout-work-2026-12-01`. No exact-head push or pull_request run was found. The bounded Core/G3 scope keeps Core OPEN and G3 NOT MET.
- **Coordinate decisions:** P1 DECIDED (top-left, +X right, +Y down); P2 DECIDED for explicitly versioned new schema (PDF points; schema v1 frozen/preserved); P3 mandatory non-destructive preservation/no automatic migration. P4 OPEN; P5 DEFERRED; P6/P7 OPEN; P8 BLOCKED pending independent PDF renderer and print evidence.
- **Release control:** the minimum owner-controlled Remote Release & Update Gate remains a Phase 2 hard prerequisite before the first public APK. This does not revive Phase 2.5 or a standalone Monetization-Ready phase gate.
- **CI evidence distinction:** current workflow blob `e01a6e4d104a55bf5c8cb36830aaf1855f9abc95` still runs root-level `flutter analyze`. Automatic push Run #1278 (ID `46994886084`) failed at Analyze on head `59ec1ed9e0f33d5518c9a3cc033a1f861f4e0d87`; automatic Run #1279 (ID `47030732764`) also failed at Analyze on head `e698868725726a13e6a5252d4749412cf657f90b`. Test/Build were skipped in both and no artifact was produced. The run-specific annotation for these failures was not retrieved; do not assert the same detailed cause as Run #1265. The separate G3 Run #932 success remains branch-specific and does not apply to the current branch or PR #22. The `fix/ci-isolate-root-analysis` workflow candidate splits analysis into `lib` and `test`, but has no run, triggers only `main`, and was not adopted.
- **Authorization boundary:** no L1/L2/L3 reallocation, Phase 3 opening, implementation, schema/API freeze, test authoring/execution, manual CI dispatch, merge or APK build/distribution occurred during Rounds 46–49. GitHub automatically ran Analyze in Runs #1278/#1279 after documentation pushes; both failed before Test/Build. Round 49 ran no tests/CI/builds. The legacy repository remains unchanged.
- **Identifier audit:** 318 INV definitions and 249 SRC definitions; all SRC references resolve. The only previously invalid INV reference was corrected from `INV-NEW-163` to the existing `INV-OLD-163`. `INV-OLD-068/069` remain documented unused numbering gaps, not missing items.
- **Next bounded action:** Round 50 — investigate the distinction and authority chain between Source of Truth and Document Core across both repositories and relevant branches. Separate authoritative product/business facts and provenance from the canonical committed document snapshot, and from engine-owned semantic interpretation. Preserve current Core ownership decisions; do not infer a schema/API or implementation order. The three-level/cross-boundary planning audit is COMPLETE at R7B; do not reopen it. Keep inventory omission/semantic reconciliation open and do not begin implementation.

---

## 1. Project identity and product boundary

Exam Editor Pro is a specialized Android exam-authoring application. It is **not** a general-purpose word processor, presentation tool, Canva clone, or unrestricted document editor.

The current product release is an exam editor. Its authoring tools must be purpose-built for exam composition: page setup, Arabic text, mathematical and scientific notation, geometry diagrams, images/assets, questions and exam structure, and reliable print/PDF output.

The product must be engineered for substantial future growth without implementing every future feature now.

## 2. Long-term product vision — School Pro

The architecture must be future-proof for a broader school-management suite with these 15 domains:

1. Exam editor.
2. Automation and Bubble Sheet editor.
3. Monthly grades.
4. Term plan.
5. Daily lesson plan.
6. Attendance and absence.
7. Final results.
8. Student ID cards.
9. Progress cards.
10. Certificates.
11. Books and study-notes editor.
12. Official school correspondence.
13. School accounting.
14. Management of multiple independent schools.
15. Additional tools.

**Interpretation:** This is an architectural compatibility requirement, not a requirement to implement all 15 domains in the current release. Current implementation remains focused on exam authoring. Data boundaries, identity, permissions, storage, migrations, backup/restore, offline behavior, subscriptions and reporting must not make future expansion require rebuilding the core.

## 3. Non-negotiable engineering principles

- Do not omit an engine, technology, or capability that materially improves robustness, durability, correctness, stability, or future extensibility merely to reduce short-term effort.
- Do not add complexity without a defined product or engineering benefit. Evaluate technologies against requirements and evidence.
- The assistant owns technical discovery and recommendations. Do not ask the user to make engineering decisions that can be resolved through research, source inspection, and sound engineering judgment.
- Do not silently change approved decisions. Record alternatives, trade-offs, consequences, and migration implications.
- Keep semantic document data independent from rendering, viewport state, and third-party package models.
- Prefer product-owned domain models and adapter boundaries; third-party libraries must be replaceable.
- Distinguish research recommendations, written test cases, executed tests, and device/manual evidence. Never report an unexecuted test as passed.
- Keep work traceable in GitHub. Verify every created or updated document after writing it.
- Before major transitions, update this handoff and the relevant engine/roadmap documents.

## 4. Confirmed architecture and storage direction

### 4.1 Hybrid storage

Approved direction:

- Application data and the exam database live in the application's private storage area under `Android/data`.
- Media assets and backup/restore files live under `Android/media`.
- Maintain clear ownership, stable IDs, validation, and safe migration between these storage responsibilities.
- Design entitlement/subscription behavior so expiration does not cause user data loss. Subscription access may affect features, but must not destroy or silently erase user-created data.

### 4.2 Assets and image lifecycle

The image lifecycle direction has been approved:

1. Receive image from camera or gallery.
2. Recover a pending picker result if Android closed/recreated the activity during selection (including lost-result recovery).
3. Validate MIME/type, file size, dimensions, and decodability.
4. Copy accepted image bytes into managed durable app media storage.
5. Assign a stable asset ID independent of file path.
6. Reference assets from exam elements by ID, not fragile absolute paths.
7. Include only assets actually referenced by the exported/backup payload.
8. Prevent deletion of referenced assets unless references are safely removed or replaced.
9. Validate checksums/integrity and handle missing/corrupt assets explicitly.
10. Make imports/restores atomic or safely recoverable; a failed restore must not corrupt the existing exam.
11. Support deduplication where appropriate without conflating identity and physical path.
12. Preserve required image quality for editing and print.

The detailed approved lifecycle is recorded in the central Phase 2 research document, including its Assets section. Re-check the latest file before changing this contract.

## 5. Current phase and seven engines

Phase 1 — Foundation: **closed**; its existing approved document remains authoritative.

Phase 2 — Engine Map & Technology Research: **in progress**.

Phase 3 — Implementation: **not started**. Do not begin Phase 3 until Phase 2 closure criteria have been satisfied and recorded.

The seven confirmed engines:

1. E1 — Page & Canvas Engine.
2. E2 — Arabic Text Engine.
3. E3 — Mathematics & Matrix Engine.
4. E4 — Geometry Engine.
5. E5 — Chemistry Engine.
6. E6 — Assets Engine.
7. E7 — Exam & Question Engine.

PDF & Print is a critical shared output/integration system. It must be researched and contracted; it must not be ignored merely because it is outside the original seven-engine list.

### Critical boundary: Page & Canvas is not Geometry

- Page & Canvas owns page workspace, page-space/viewport transforms, camera, zoom/pan, interaction routing, selection, hit testing, transform overlays, snapping/alignment orchestration, and multi-page presentation.
- Geometry owns semantic geometric objects, mathematical calculations, construction/measurement semantics, and geometry-specific validity.
- They share coordinate/rendering/interaction contracts but remain separate engines.

## 6. Current research sequence and state

The corrected working sequence is:

1. Text Engine.
2. Mathematics & Matrix Engine.
3. Chemistry Engine.
4. Page & Canvas Engine.
5. Geometry Engine.
6. Assets Engine.
7. Exam & Question Engine.
8. PDF & Print.
9. Cross-engine architecture and shared contracts.
10. Dependency, SDK, and license audit.
11. Proof-of-concept and test evidence matrix.
12. Phase 2 closure document and approved Phase 3 plan.

This is the working research sequence, not a claim that any engine is complete.

### 6.1 Page & Canvas — research underway

Dedicated file:
`docs/architecture/PHASE-2_PAGE_CANVAS_ENGINE_RESEARCH.md`

Recorded direction and contracts include:

- Product-owned finite page workspace; the canonical exam is a finite page document, not an infinite whiteboard.
- Separate Document Space, Viewport/Camera, and Interaction Layer.
- Uniform scale plus translation as the initial transform contract:
  - page-to-viewport: `p_v = k * p_d + t`
  - inverse: `p_d = (p_v - t) / k`
- Use a consistent Flutter matrix/transform convention and explicit document-space vs viewport-space types at API boundaries.
- Camera state is transient and must not be serialized as exam content.
- Focal-point zoom invariant, fit-page/fit-width, center/reset, finite bounds, and inverse-transform hit testing are required.
- Gesture arbitration must be explicit. Text editing has priority; handles/tools/selected-object transforms and camera gestures must not compete unpredictably.
- Drag/transform preview must not continuously persist. Commit once through a command/history boundary; cancellation discards preview.
- Snapping and touch affordances are viewport-stable; convert thresholds to document units using camera scale.
- Flutter native InteractiveViewer/TransformationController is a PoC baseline, not an approved final production dependency. A challenger is considered only if native behavior fails requirements.
- Legacy source audit identified `ExamPage` defaults around 595×842 and element coordinates; existing PDF export path captures a rendered widget as a raster image. This is source-inspection evidence, not runtime validation.
- PDF/print must not be architecturally tied to a screenshot of the visible editor viewport.
- ISO paper preset and PDF-point conversion research exists. Canonical page-unit recommendation remains a cross-engine decision requiring review by Document Core, Text and PDF/Print.

Page & Canvas remains open pending PoC/device evidence and cross-engine contract closure.

### 6.2 Geometry — research underway; current resume point

Dedicated file:
`docs/architecture/PHASE-2_GEOMETRY_ENGINE_RESEARCH.md`

Geometry is a semantic math engine, not merely a shape painter. Its scope includes points, lines/segments/rays, circles/arcs, angles, triangles/polygons, measurements, intersections, constructions, validity, hit-test geometry and deterministic vector paths.

Current product recommendation:

- Build a product-owned semantic model and kernel boundary.
- Use third-party pure-Dart geometry libraries only behind adapters.
- Keep v1 objects semantic and editable.
- Support essential construction operations (e.g. midpoint, perpendicular foot, bisectors and intersections) with explicit provenance.
- Reserve stable source IDs and typed construction metadata for future dependencies.
- Defer full dynamic recomputation/constraint graph, loci, theorem proving, and 3D until justified by a validated educational use case.
- Do not imply dependent objects update live unless that feature is actually implemented.

Numerical robustness requirements now recorded:

- Distinguish topological predicates (orientation, collinearity, inside/outside, intersection classification) from coordinate constructions (intersection coordinates, distances, angles).
- Use double precision for ordinary geometry, with centralized operation/scale-aware tolerance policy.
- Never rely on raw floating-point equality or a scattered arbitrary epsilon for topology decisions.
- Consider robust/adaptive predicates when a result is near numerical uncertainty.
- Distinguish geometric classification tolerances from viewport hit-test tolerances.
- Represent intersection outcomes explicitly: none, tangent/single point, two points, overlap/coincident, invalid/degenerate.
- Test coincident points, zero-length segments, parallel/coincident and near-parallel lines, overlaps, tangencies, duplicate polygon vertices, collinear/nearly-collinear triangles, edge/vertex containment, angle wraparound, invalid radii and non-finite values.
- Preserve intersection branch identity if dependent constructions are ever implemented.

Candidate dispositions (none adopted):

- `geometry_kit`: first candidate for a narrow utility audit/PoC.
- `Ramanujan`: analytical/path/intersection challenger.
- `Jet CAD 2D`: spatial-index/picking/snapping/command architecture reference only; CAD model must not become canonical.
- `industrial_drawing_flutter`: feature reference only.
- `mafs_flutter`: possible specialized graph/plot visualization, not core geometry.
- `regula2`: advanced dynamic-geometry architecture reference, not a current direct dependency.

Next Geometry actions:
1. Inspect source, APIs, tests, changelogs, versions, license and transitive dependencies of geometry_kit and Ramanujan.
2. Build a focused comparison matrix using the degeneracy/intersection corpus above.
3. Determine whether package behavior is robust and sufficiently aligned; do not decide from feature count alone.
4. Define Geometry-to-Canvas hit-test/snapping contracts and Geometry-to-PDF vector path contracts.
5. Record PoC code/tests as authored until actually executed in a runtime environment.
6. Keep Geometry open until decision gates and evidence are complete.

### 6.3 Other engines

The following research artifacts already exist; their presence does not mean their engines are closed:

- `docs/architecture/PHASE-2_CHEMISTRY_ENGINE_RESEARCH.md`
- `docs/architecture/PHASE-2_TEXT_ENGINE_RESEARCH.md`
- `docs/architecture/PHASE-2_TEXT_ENGINE_RTL_PDF_SHAPING_RESEARCH.md`
- `docs/architecture/PHASE-2_MATH_ENGINE_CANDIDATE_RESEARCH.md`
- `docs/architecture/PHASE-2_PAGE_CANVAS_ENGINE_RESEARCH.md`
- `docs/architecture/PHASE-2_GEOMETRY_ENGINE_RESEARCH.md`
- `docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md`
- `docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md`

Read each current file from GitHub before making a new decision. This handoff summarizes, but does not replace, those detailed records.

## 7. PDF & Print — shared critical system

PDF & Print must be treated as a first-class shared system, not a final screenshot/export button.

Required research/architecture concerns:

- Vector output for geometry and other vector-capable elements.
- Correct Arabic shaping, RTL ordering, fonts and glyph coverage.
- Math and chemistry fidelity.
- Image resolution, placement, clipping and color/print behavior.
- Physical page dimensions, margins, page breaks and deterministic output.
- Separation from editor viewport, zoom, selection chrome and screen resolution.
- Reproducible output and regression corpus.
- Safe export and error handling.

The legacy raster capture path is a migration concern, not an acceptable constraint for the future architecture.

## 8. Phase 2 closure gates

Phase 2 cannot close until the following are resolved or explicitly deferred with documented rationale:

- [ ] Responsibility boundaries for all seven engines and PDF & Print.
- [ ] Canonical document model, IDs, page-coordinate and unit contracts.
- [ ] Cross-engine dependency, mutation, command/history and renderer contracts.
- [ ] Storage, backup/restore, offline recovery, schema migration and legacy compatibility strategy.
- [ ] Technology decisions with alternatives, versions, SDK compatibility, licenses and transitive dependency audit.
- [ ] Arabic RTL, font, text shaping, math, chemistry, geometry, assets and question composition test corpora.
- [ ] PDF/print architecture independent from viewport screenshots.
- [ ] Evidence ledger separating proposed design, authored tests, executed tests, and Android device/manual evidence.
- [ ] Performance, memory, APK size, reliability and recovery risks.
- [ ] Implementation dependency graph, sequence, acceptance criteria and deferred scope.
- [ ] Final Phase 2 closure document and Phase 3 plan committed and reviewed.

## 9. Tooling and evidence limitations

At the last checkpoint, the assistant session could inspect/update GitHub documents, but did not have a verified Flutter/Dart runtime or Android device test environment.

Therefore:
- GitHub file content and commits can be verified.
- Source inspection can be reported as source inspection.
- Test source can be reported as authored.
- Do not report compilation, runtime tests, performance benchmarks, or device behavior as passed unless a real execution result is obtained.
- Re-check available tools/environment at the time of resumption; do not assume the limitation is permanent.

## 10. Working with GitHub

Repository: `mmnmmn3232-stack/exam-editor-pro-build`  
Working branch: `phase-2-engine-map`

Useful paths:

- `docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md`
- `docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md`
- `docs/architecture/PHASE-2_PAGE_CANVAS_ENGINE_RESEARCH.md`
- `docs/architecture/PHASE-2_GEOMETRY_ENGINE_RESEARCH.md`
- `docs/architecture/PHASE-2_TEXT_ENGINE_RESEARCH.md`
- `docs/architecture/PHASE-2_TEXT_ENGINE_RTL_PDF_SHAPING_RESEARCH.md`
- `docs/architecture/PHASE-2_MATH_ENGINE_CANDIDATE_RESEARCH.md`
- `docs/architecture/PHASE-2_CHEMISTRY_ENGINE_RESEARCH.md`

Recent verified changes at this checkpoint:

- Geometry research expansion commit: `563f19cedbb06151fcfdc66f7bbb0e38e1a69dfb`
- Roadmap geometry update commit: `29ce1f34010ac6fd99a66789c614d9ac8320074c`

These commits updated the Geometry research and roadmap respectively. The documents were fetched again after writing and their new sections were confirmed present.

## 11. Exact resume instructions for the next session

When resuming:

1. Read this handoff first.
2. Fetch the current branch and the latest contents of the central engine map, roadmap, Geometry research, and any engine document relevant to the next action. Do not rely only on this summary.
3. Confirm the active branch and current file SHAs before editing.
4. Continue Geometry research at the package-source/test/license audit and focused geometry_kit vs Ramanujan comparison; do not restart the initial engine overview.
5. Update the Geometry research document with findings and explicit evidence status.
6. Update the roadmap only when status or sequencing materially changes.
7. Verify every GitHub write by fetching the changed file.
8. Keep Phase 3 unstarted until Phase 2 closure gates are met.
9. If signs of context degradation appear—forgotten decisions, contradictory recommendations, repeated questions, confusion between files/engines, or loss of the next step—update this handoff immediately before continuing.

## 12. Change log

- **2026-11-19:** Initial continuity handoff created. Captures product vision, non-negotiable engineering principles, storage/assets direction, seven-engine scope, corrected Phase 2 sequence, Page & Canvas and Geometry research status, PDF/Print requirements, closure gates, evidence limitations and exact resume instructions.

---

**Current single next task:** Continue the Geometry Engine source-level audit and comparative PoC planning for geometry_kit vs Ramanujan, then document findings and verify them in GitHub. Do not begin implementation phase.


## 13. Verified continuation checkpoint — 2026-11-19 17:xx +03

### Repository state rechecked

- Working branch remains `phase-2-engine-map`, HEAD `6b6dc27ff751292df5a0f6fa364143c4a4b6351d` (handoff checkpoint commit).
- `main` HEAD is `584393bc48ee25e2b31fd08186d62026211382ad`.
- **SUPERSEDED / INCORRECT STATUS SNAPSHOT:** this dated checkpoint described PR #2 as merged and as an official A4-template PR. The live PR #2 is the E1 grade-grid correction and is OPEN / DRAFT / UNMERGED as of 2026-12-03; current head `1b16ea901506bfaf7c35c567cef6df52904bac42`. Use the current continuation checkpoint above and Round 41, not this historical status line.
- `feature/official-exam-template` still exists at `ffdeb02fc5861d8d73c3cc2011d25ed7016667f8`; it is not the Phase 2 working branch.
- The Phase 2 architecture documents and this handoff are present on `phase-2-engine-map`; the current `main` docs directory does not contain this architecture set. Continue on the dedicated Phase 2 branch.

### Geometry source-audit findings

- geometry_kit has advanced to published version 1.3.0. Source is available in `samderlust/geometry_kit`, package path `packages/geometry_kit`; the current source tree includes per-type tests. Source review found fixed absolute tolerances/exact predicate comparisons, tangent boolean inconsistency, and degenerate-input gaps. SDK floor 3.5.0 vs this app's declared lower bound 3.4.0; MIT metadata.
- Ramanujan is published as 1.0.0 with BSD-3-Clause metadata, Dart 3.12 minimum and `fraction`/`polynomial` dependencies. Its linked GitHub repository `tejainece/ramanujan` returns 404, so source/tests/CI could not be audited. Publisher is marked unverified; no adoption.
- Neither package is approved. No packages were installed and no tests were executed.

### Contracts drafted

Geometry remains semantic and package-independent. Canvas owns camera, gesture routing, selection, screen-stable hit/snap thresholds and command lifecycle; Geometry operates only in document/page space and returns semantic hit/snap/path data. Text owns label content, fonts, bidi/shaping, editing and measurement; Geometry owns label association and anchor placement only. PDF & Print consumes renderer-neutral vector geometry from canonical document data; it owns page clipping/MediaBox/export and must not rasterize the editor viewport as the geometry source. Canonical coordinate units and physical stroke mapping remain cross-engine decisions.

### Exact next actions

1. Continue the Ramanujan source/provenance investigation only if a verifiable release archive/source can be obtained; otherwise record a formal exclusion rationale.
2. Expand geometry_kit source review to the remaining primitives and relevant test files; separate confirmed defects from untested risks.
3. Build the shared degeneracy fixture matrix and mark it as authored until actually executed with Dart.
4. Review the drafted Canvas/Text/PDF contracts against Document Core, Text, Page & Canvas and PDF research. Do not finalize page units independently.
5. Update this handoff, Geometry research and roadmap after any material decision. Verify each GitHub write by fetching the changed file.
6. Keep Phase 3 unstarted until every Phase 2 closure gate is satisfied or explicitly deferred and the closure document is reviewed.

**Current status:** Phase 2 in progress; Geometry research open; no production implementation authorized.


## 14. Continuation update — intersection audit and Geometry/Canvas boundary (2026-11-19)

### Source review completed in this pass

Reviewed current upstream implementation and matching test files for geometry_kit Line, Circle, Ray, Polygon, Ellipse, Arc and Point. Important confirmed source findings are recorded in Geometry Research Section 17:
- segment overlap/collinearity collapses to null; exact determinant-zero checks and fixed absolute tolerances;
- zero-length segment can reach division by zero in segment-circle intersection;
- circle-circle tangent boolean and point result disagree; equal concentric circles return empty point list;
- zero-direction ray is not safe in ray-circle intersection;
- polygon constructor does not validate simple/non-degenerate topology; ray-casting boundary behavior requires hardening;
- ellipse zero axes are unguarded and ellipse rotation only rotates center, not ellipse orientation.

The upstream package manifest says 1.3.0 / Dart >=3.5.0, but the pub.dev index result available during this review showed 1.2.2. Treat 1.3.0 as repository HEAD source version until its publication is independently verified.

### Test evidence status

Upstream tests cover ordinary crossings and some tangent/interior cases. They do not establish collinear overlap, zero-length inputs, internal tangency, near-tangent perturbations, large/small scale robustness, invalid radii, polygon self-intersection, metamorphic invariants or fuzz/property behavior. The tests were read, not run. Do not report test execution or runtime behavior as verified.

### Geometry ↔ Canvas contract refinement

- Canvas owns camera, gesture, viewport, selection/z-order and screen-stable interaction thresholds.
- Canvas inverse-transforms pointers into canonical page coordinates before Geometry calls.
- Geometry accepts finite document-space inputs only; it does not receive screen coordinates or camera state.
- Geometry returns typed intersection/hit/snap/bounds/path/construction results; booleans derive from shared classified outcomes.
- Screen hit/snap tolerance is converted to page-space for interaction queries only and never changes topology or persisted values.
- Geometry preview is transient; Canvas commits one accepted command on gesture end.

### Exact next actions

1. Create the product-owned intersection fixture specification with expected classifications and scale variants.
2. Continue reviewing all geometry_kit tests and remaining primitives for hidden assumptions; do not infer correctness from test names.
3. Verify Ramanujan source provenance; if still unavailable, formally exclude it from candidate selection.
4. Review Geometry/Canvas contract against the complete Page & Canvas research and Document Core coordinate decision.
5. Run the product-owned fixture suite against any candidate implementation once a Dart runtime/PoC is available. Until then mark it authored/unexecuted.
6. Update this handoff and roadmap after the fixture matrix and cross-engine review; Phase 3 remains blocked.

**Current status:** Phase 2 in progress; Geometry remains open; no library approved; no package installed; no runtime test executed; no production implementation authorized.


## 15. Continuation update — product Geometry intersection matrix (2026-11-19)

### Verified work added

Created:
`docs/architecture/PHASE-2_GEOMETRY_INTERSECTION_TEST_MATRIX.md`

The document defines the product-owned typed intersection result vocabulary and fixture specification for:
- segment/segment, including collinear overlap/coincidence, endpoint contact, zero-length and near-parallel cases;
- segment/circle and circle/circle, including external/internal tangency, coincident circles, zero/negative radii and near-tangent perturbations;
- ray/segment and ray/circle, including zero direction, collinear overlap and origin-boundary behavior;
- polygon containment/boundary classification, self-intersection, repeated vertices and polygon boundary contacts;
- ellipse/arc validity and rotation/sweep semantics;
- metamorphic transforms, scale invariance, symmetry, incidence, determinism, finite outputs and seeded property testing requirements.

### Evidence and decision status

- The matrix is a written specification only.
- No executable product tests were added or run.
- No Dart/Flutter build, benchmark, fuzz run or Android-device test is claimed.
- Predicate robustness, construction rounding, Canvas interaction tolerance and serialization precision remain separate policies.
- Canonical page units and final numeric thresholds remain a cross-engine decision with Document Core/PDF.
- geometry_kit remains not approved as the correctness authority; Ramanujan remains unverified at source level.
- No package installed, no production implementation authorized, Phase 2 remains open and Phase 3 remains not started.

### Exact next actions

1. Review the matrix for completeness and resolve policy ambiguities (especially zero-radius primitives, degenerate point-segment semantics, polygon fill rule, and multi-turn arcs).
2. Complete the remaining source/test review for geometry_kit and record any additional behavior against the matrix.
3. Verify Ramanujan provenance/source again only if a live source becomes available; otherwise retain the exclusion/challenger status.
4. Compare the matrix and Geometry↔Canvas contracts with Document Core, Text and PDF coordinate/unit decisions.
5. When a Dart runtime/project test target is available, translate the authored fixtures into executable tests and record actual results separately.
6. Update this handoff after the cross-engine review. Do not start Phase 3.


## 16. Cross-engine coordinate-frame review — 2026-11-19

A focused review of the Page & Canvas and central Engine Map documents found a material unresolved dependency for Geometry: page origin, axis directions, canonical unit and precision are not yet approved. PDF points are proposed as canonical page units, but the recommendation is not final. The legacy page model's 595×842 dimensions are rounded approximations; exact A4 is approximately 595.28×841.89 PDF points and requires an explicit compatibility strategy.

The existing Geometry PoC uses positive arc sweep in Flutter screen coordinates (+Y downward). Treat this as a prototype convention only. Geometry must explicitly separate page-space, local mathematical construction and renderer/viewport frames. Unoriented intersection classifications must remain invariant under coordinate reflection; signed angles, arc sweeps, winding and left/right semantics require explicit orientation rules and reflection tests.

The new intersection matrix records these preconditions. Do not freeze angle/winding fixtures or numeric tolerances until the cross-engine coordinate/unit/serialization contract is reviewed with Page & Canvas, Document Core, Text and PDF & Print.

**Next continuation focus:** complete this cross-engine contract review and audit the remaining candidate evidence. Phase 2 remains open; no dependency approved; no implementation authorized; Phase 3 not started.


## Continuity update — Geometry source audit and candidate decisions (2026-11-19)

The working sequence remains: (1) finish source audit and candidate provenance decisions, (2) expand the product-owned test matrix, then (3) conduct cross-engine coordinate/unit/angle contract review. Do not reorder these steps or begin Phase 3 early.

### geometry_kit
- Expanded static audit reviewed Rectangle, Triangle, Quadrilateral, Ring, Capsule, Polyline, quadratic/cubic Bézier, Spline, Arc and unit helpers, plus their corresponding upstream tests.
- Additional risks are recorded in PHASE-2_GEOMETRY_ENGINE_RESEARCH.md: dimension/radius validation gaps; collinear triangle circumcenter division; fixed scale-dependent epsilons; quadrilateral convexity/containment edge cases; zero-length polyline parameter division; fixed-step Bézier length approximation; Spline alpha not used by interpolation; arc turn/equal-angle semantics; Rad/Deg are aliases rather than strong types.
- Inspected upstream main commit: d8a2def8d2c136be2572ad3c66c5e292acdf407f. Its pubspec declares 1.3.0; pub.dev stable versions currently list 1.2.2. Do not conflate source HEAD with published stable version.
- Decision remains **not approved as correctness authority**. No dependency installed. All upstream tests were inspected statically and not executed.

### Ramanujan
- pub.dev lists 1.0.0, Dart SDK >=3.12, BSD-3-Clause, dependencies fraction and polynomial, and an unverified uploader.
- Published docs advertise analytical geometry/path operations but list generic Segment.isPointOn as unfinished.
- Previously linked GitHub repository tejainece/ramanujan returned 404 on recheck; no authenticated alternate source, tests, CI or commit provenance was established.
- Decision: **excluded from the adoption shortlist pending verifiable source provenance**. Documentation is not implementation evidence.

### Product-owned test matrix
- Expanded with rectangle, triangle/quadrilateral, ring/capsule, polyline, Bézier/spline, arc/unit, and reflection/transform cases.
- Status is specification authored only. No fixtures executed, no fuzz/benchmark/device/PDF evidence.

### Current gates
- Continue remaining source audit and verify candidate provenance before any library selection.
- Complete matrix review and source-audit cross-check.
- Only then review page origin, axis direction, units, precision, angle/sweep/winding semantics across Page & Canvas, Document Core, Text and PDF & Print.
- Geometry and Phase 2 remain open. No package approved, no production geometry implementation started, Phase 3 not started.


### geometry_kit version provenance refinement

Upstream tags verified: geometry_kit-v1.2.3 at 29024bec8bf39d2bf002da44a2401e418f9cda92 and geometry_kit-v1.3.0 at d8a2def8d2c136be2572ad3c66c5e292acdf407f. pub.dev's published stable version listing remains 1.2.2; the upstream 1.2.3 tag is not a published-release claim. Compare reports 19 commits from 1.2.3 to 1.3.0. The inspected package changes are mainly Geometry interface/API/equality adjustments and test relocation/addition; the Spline interpolation still does not use alpha. The exact published 1.2.2 archive has not been independently audited. Keep this version/artifact gap explicit.


## Continuity update — Matrix integrity and cross-engine coordinate review (2026-11-19)

The matrix was audited before contract review. Rectangle test IDs were renamed to RECT-01…RECT-07 to avoid collision with Ray/Circle RC- identifiers; duplicate section numbering was corrected; the execution ledger now lists the added primitive-family suites. All cases remain unexecuted and any expected result containing alternatives is a decision prompt, not an executable assertion.

A new review artifact is available: `PHASE-2_COORDINATE_UNIT_ANGLE_CONTRACT_REVIEW.md`. It reconciles Page & Canvas, Document Core, Geometry, Text and PDF & Print. It proposes a top-left/+X-right/+Y-down page frame, PDF-point page units with double precision, exact-mm presets, explicit preservation of legacy 595×842 values, a Y-up local mathematical frame with an explicit reflection adapter, and PDF output independent of viewport state.

Important conflict recorded: Geometry PoC positive sweep currently follows Y-down screen coordinates, whereas geometry_kit Arc documents mathematical counter-clockwise sweep. The adapter and serialization frame must be explicit.

**SUPERSEDED STATUS SNAPSHOT:** the blanket statement that P1–P8 are all open is no longer current. The later Engineering Decision Record in `PHASE-2_COORDINATE_UNIT_ANGLE_CONTRACT_REVIEW.md` decides P1, P2 and P3; P4 remains open, P5 deferred, P6/P7 open and P8 blocked. See the current continuation checkpoint above. No implementation or migration completion is inferred.

### Additional contract review — Document Core and PDF & Print

The coordinate review was cross-checked against the current legacy model and export path. ExamDocument is versioned JSON in SQLite; ExamPage defaults to 595×842 logical units and ExamElement carries flat geometry/style/content fields. Typed question/page-fragment schema is not approved. Existing values must be preserved through an explicit compatibility adapter.

Current PDF export captures the rendered page as an image and embeds it in PDF with an editable project payload. It is a raster visual export, not vector/text PDF proof. Exact MediaBox, selectable text, Arabic shaping parity, font embedding, extraction and physical-print behavior remain unverified. P2/P3/P7/P8 remain open; no migration or production changes authorized.


## Continuity — source-backed coordinate contract disposition (2026-11-19)

Read `lib/models/exam_document.dart`, `lib/features/editor/exam_editor_page.dart`, document round-trip tests, RTL Text PoC and Text/PDF research notes.

Key facts:
- ExamPage defaults to 595×842 doubles; ExamElement persists x/y/width/height doubles. Neither stores unit ID, origin, axis direction or frame version.
- ExamDocument schemaVersion defaults to 1; page/settings data are JSON in document_json. Existing tests cover ordinary round-trip but not broad fractional/legacy migration precision.
- Generic PDF import normalizes text bounds using 595/sourceWidth and 842/sourceHeight.
- PDF export captures the on-screen RepaintBoundary to PNG and embeds it in fixed PdfPageFormat.a4 using BoxFit.contain. An editable JSON attachment is separate from the raster visual page.
- RTL TextPainter/TextField PoC explicitly sets RTL, but the persisted element model has no paragraph-direction/run/font/line-metric contract. Raster PDF export does not prove PDF shaping or selectable text.
- SDK constraint is Dart >=3.4.0 <4.0.0.

P1 open; P2 open (PDF points not approved); P3 approved only as non-destructive preservation requirement; P4 open; P5 deferred until typed geometry schema; P6 open; P7 open; P8 blocked pending canonical PDF renderer and evidence. No schema or code changes made. Continue with explicit legacy fixture coverage and cross-engine review; do not start migration or Phase 3.


## Continuity — legacy document fixture suite (2026-11-19)

Created `test/fixtures/legacy_documents/` with four synthetic, source-shaped schema-v1 fixtures: defaulted 595×842 page dimensions, custom fractional dimensions/element values, one imported PDF page, and a two-page imported PDF document. Added `test/legacy_document_fixtures_test.dart` to exercise model restore and repeated JSON save/reopen semantics, imported-page flags/background references/text, page order and fractional preservation.

Added PDF baseline tests that create an A4 PDF using the same `pdf` package A4 format as the current editor exporter and inspect saved page bounds via Syncfusion; a separate custom-size PDF is also saved/reopened and checked.

Important limits: fixtures are synthetic and not extracted from a production SQLite backup. The map round-trip is not an SQLite integration test. The PDF A4 baseline does not call the private editor export path or render its widget screenshot; import end-to-end, visual comparison and physical print remain untested. The fixture README records these boundaries.

The Flutter CI workflow was updated to include `phase-2-engine-map` in push/PR branch filters. No Actions run was visible yet, and no test pass is claimed. Next: obtain authentic redacted DB/PDF samples if available, add sqflite-backed integration coverage, run Flutter CI on this branch, then add editor-export widget/integration and physical print checks.

## 17. Continuity update — inventory closed; Phase 2 Text Engine is next (2026-11-20)

The repository inventory is closed on main; see `docs/project/PROJECT_AUDIT_REGISTER.md`, Section 16. Do not repeat the inventory unless live GitHub state materially changes.

### Current Phase 2 checkpoint

- Work/research branch: `phase-2-engine-map`, head `7b0be7bc406f83fd877bd1ae4941263f48fb625c`.
- Relative to main's inventory comparison head `6a8120a04f243e2c0058fd4be2f00b481693534b`: 167 ahead / 31 behind. It is not safe to merge wholesale.
- The branch's requirements file is v1.1; the authoritative approved requirements are v1.2 on main. All new Phase 2 work must use v1.2.
- CI run `44625494862` for the exact Phase 2 head passed dependency resolution, Analyze, Test, release APK build and artifact upload. Artifact ID `14579586553` (31,393,195 bytes). No physical install/launch, PDF inspection or print evidence is established by that run.
- Phase 2 remains NOT CLOSED. Phase 3 remains NOT STARTED / DEFERRED.

### Corrected resume point

The older next-action list to continue geometry_kit source review is superseded: the static source audit and Ramanujan exclusion are documented; the product-owned geometry matrix remains authored but unexecuted. The current next task is **Text Engine requirements v1.2 alignment**, particularly Arabic kashida (REQ-TEXT-006), persisted paragraph direction/style runs, mixed bidi behavior, Android IME/cursor evidence, and preview/PDF shaping. See `PHASE-2_TEXT_ENGINE_RESEARCH.md`.

Do not adopt a package, change schema v1, migrate data, alter the protected template, merge the research branch, or begin Phase 3 as part of this research checkpoint. Any production implementation must be separately scoped and reversible.


## Update — Deferred feature registry and Phase 2.5 checkpoint (2026-11-21)

The following requirements are recorded now for architectural compatibility; implementation remains deferred until its scheduled work package:

- **Multi-page exam total:** only multi-page exams change. The last question slot on the final page becomes the overall-total label (Q14 on a two-page exam, Q21 on a three-page exam under current distribution). The penultimate score-grid cell is “المجموع” and the last cell contains the exam total. One-page exams remain unchanged. Exact total wording is pending. No added circle/line below the grid. This is the explicitly approved limited template change; do not expand it into redesign.
- **E2 character/span enlargement for early-grade questions:** allow independent font sizing of a selected character or span, with RTL/Bidi, wrapping, mixed-content, persistence, and reopen fidelity. Treat as text-run/model capability, not a separate hack. Implementation is deferred.

These items must be included in Phase 2 cross-engine impact reviews and checked against E1 page composition, E2 text model, E7 question structure, Document Core/schema, persistence, assets as applicable, validation, and PDF/print. Prepare only the architecture needed now; do not implement prematurely.

### New Phase 2.5 — Application feature consolidation and review
Phase 2.5 is placed **between Phase 2 and Phase 3**. It is a formal scope/dependency/acceptance-planning checkpoint for the additional application features gathered from YouTube/reference material and other approved inputs. Previously ambiguous features are no longer considered to sit informally between Phase 2 and Phase 3.

The exact YouTube-derived feature list is not present in the retrieved continuity records. It must be recovered from the original material before individual features are specified; no list is fabricated. Phase 2.5 exit requires feature-by-feature scope, engine ownership, dependencies/architecture impacts, priorities, implementation order, acceptance criteria, verification plans, and an updated Phase 3 plan.

**Sequence:** Phase 2 closure → Phase 2.5 feature consolidation/review → Phase 3 implementation. Phase 3 must not begin before both preceding gates are satisfied.
## Continuity update — incremental implementation and WebView timing (2026-11-21)

The current user-approved execution strategy supersedes any interpretation of Phase 3 as one serial batch.

- **Phase 2 (current):** establish seven-engine architecture/specifications/contracts. Explicitly define E3/E5 WebView boundaries, Flutter-owned structured data round-trip, offline assets, lifecycle, persistence/recovery, error handling, and output interfaces now. WebView is not deferred from architectural planning until after the seven engines.
- **Phase 2.5:** consolidate the YouTube/reference-derived and other approved feature list; scope each item, assign engine/system, dependencies/architecture impact, priorities, acceptance criteria, verification, and implementation order. Recover the exact YouTube list from original source material rather than inventing.
- **Phase 3:** implement incrementally when each responsible engine's contract is stable. Native Flutter work (E1/E2/E4/E6/E7 and shared systems) must not wait for E3/E5 specialist editors. The math editor PoC/integration starts when E3 contracts stabilize; chemistry PoC/integration starts when E5 contracts stabilize. Both remain WebView-confined to E3/E5. Independent work packages may proceed in parallel and receive continuous integration testing.
- **Final integration:** comprehensive cross-engine regression and acceptance, including Arabic/Bidi, math/chemistry, geometry, pagination, save/recovery, offline, PDF/A4 and print/device fidelity. Integration testing begins continuously during implementation, not only at the end.

The work-package timing examples and constraints are captured in the implementation schedule. This update replaces any earlier implication that WebView implementation waits for all seven engines or that native features wait for both specialist editors to finish.
## Continuity update — Level 1/Level 2 separation and teacher-feature timing (2026-11-22)

- **Level 1 is part of Phase 2:** the architectural-impact review of the existing legacy application audit. It maps already-inventoried legacy features to the seven engines/shared systems and checks Document Core, data/state, persistence, storage, assets, text, page composition, PDF/print, contracts, risks and gaps. It is not YouTube feature inventory, not implementation, and not functional acceptance. Preserve existing audit findings; do not restart the inventory.
- **Level 2 belongs to Phase 3:** functional implementation/legacy parity, old-versus-new workflow comparison, acceptance tests, evidence and traceability. It uses Level 1 results rather than repeating Level 1.
- The two levels are not feature categories and are not separate phases; Phase 3's legacy audit work was split into two levels, with Level 1 moved into Phase 2.
- The three teacher features receive architectural groundwork in Phase 2 and early incremental implementation in Phase 3 after the relevant E1/E2/E6/E7 contracts stabilize: (1) dedicated image edit mode to resize/reposition, confirm, return to text mode and lock image against accidental movement; (2) move/swap questions while preserving content/assets/formatting and synchronizing numbering/marks/total; (3) independently enlarge a selected character/text span with RTL/Bidi, wrapping, mixed content, persistence/reopen support.
- **GRADING_AND_MULTI_PAGE_TOTAL is on hold for the first upcoming handset-installed build.** The user will signal when its timing arrives. Do not implement or schedule it ahead of that trigger.
- Official docs: Phase 2 audit `docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md`; closed Phase 3 roadmap `docs/architecture/PHASE-3_EXECUTION_ROADMAP.md`. Phase 3 roadmap stays closed until the user opens Phase 3 or explicitly requests opening it. Future requirements/decisions may be appended without opening it.


## Update — YouTube Source 02 features — table editor, edit-confirmation interaction, and creation-entry requirements (2026-11-22)

These requirements are approved for the plan and are **not implemented**. They belong to Phase 3 functional implementation; Phase 2 must not be disrupted or closed prematurely.

### Table editor work package (Phase 3)
Implement a dedicated table object inside the exam with: create-time row/column selection; changing row/column counts after creation; column operations (insert before a selected column, delete, copy to clipboard, replace from clipboard); individual-cell editing with confirm/cancel; numeric value aggregation where supported and verified; table borders (color/thickness), corner rounding, background, cell text font family/size/weight/color, alignment, cell spacing/padding; placement/insertion relative to content (top/right/left/bottom); a dedicated object tool panel; and paper preview/zoom including page-one/page-two preview. Preserve RTL text behavior, document-space positioning, editability, persistence/reopen, pagination and PDF/print fidelity. Do not claim unverified video details as confirmed requirements.

### Unified edit-confirmation interaction
Selecting/tapping an object must not directly enter editing. Show an edit-pencil affordance as an explicit confirmation step; only pressing the pencil opens edit mode. Apply this consistently to text, images, tables, and other question content. For the future “صل” editor, use the same confirmation rule; its detailed editor behavior remains pending the user's later video.

### Exam creation entry screen
The first creation screen requires only a PDF filename. Subject and grade are selected from within the app later; do not require them on the first screen. Keep “PDF filename” distinct from “exam name.”

### Phase 3 timing
Start these work packages in Phase 3 after Phase 2 closure and the mandatory Phase 2.5 exit gate, dependency-driven as the E1 Page & Canvas, E2 Arabic Text, E7 Exam & Question and PDF & Print contracts stabilize. The table editor is an early native Flutter work package across those boundaries; do not wait for specialist WebView editors unless a real dependency is identified. The edit-pencil interaction is a shared interaction contract and should be established before individual editing work packages are built. “صل” detailed implementation is scheduled only after its reference video is reviewed.


## Continuity update — Source 02 table structure foundation and column-operation work package (2026-11-22)

This update separates the unified YouTube Source 02 list's first two sections into their proper phase locations, without losing either scope or opening Phase 3.

### Phase 2 — architectural foundation (Source 02, Section 1: table structure)
Added **Section 48** to `PHASE-2_ENGINE_MAP_RESEARCH.md`. Phase 2 must address the canonical typed table object; stable table/row/column/cell identity and relationships; structural-mutation contracts; selection-state boundaries; Document Core serialization/schema-versioning/persistence and legacy compatibility; E1/E2/E7 plus shared command/history/PDF & Print ownership boundaries; independent screen/PDF rendering from canonical table data; and PoC/validation planning. This is architectural preparation only—not UI implementation, production migration, or Phase 2 closure.

### Phase 3 — functional column operations (Source 02, Section 2)
Added **Section 10.5** to `PHASE-3_EXECUTION_ROADMAP.md`, under the existing Source 02 table-editor work package. It explicitly tracks independent column selection/identification, insert-before-selected, delete, structured copy to clipboard, replace from clipboard, reusable column data, text/numeric contents and only confirmed/tested aggregation behavior. Acceptance includes target/alignment/data integrity, clipboard edge cases, save/reopen, RTL, recovery/undo where supported, pagination and PDF/print. It clarifies the existing 10.1 scope rather than duplicating the table editor or replacing it.

### Status and sequencing
- Source 02's unified list remains the preserved reference list; these phase documents record the proper architectural foundation and functional work placement.
- No table feature is implemented by this documentation update.
- Phase 2 remains open; Phase 3 remains closed as a planning document and has not been opened.
- Continue respecting Phase 2 contracts/gates, the Phase 2.5 consolidation/exit gate, and Phase 3 dependency-driven implementation timing.
- The separate edit-pencil confirmation and exam-creation-entry requirements from Source 02 remain in the Phase 3 roadmap; this update does not alter them.


## Continuity update — Source 03 visual features and audio transcript (2026-11-22)

**User's mandatory constraint:** The editing interface/editing method must apply uniformly to all question types. Do not create a question-specific editing interface or interaction exception. Shared editing interaction contracts and validation must cover every supported question type; specialized tools may differ only in their content-specific operations.

### Phase 2 — foundation placement
The video features have been placed in Phase 2 as shared architectural groundwork/contracts, in Section 49 of the Phase 2 engine map: universal selection/edit-state and insertion contracts; separate add-question versus add-paragraph semantics; page/display-scale and zoom separation; common navigation state and gestures; all-page/global settings semantics; shared typography/property controls; save/reopen, validation, preview/export contracts; and cross-question PoC/acceptance coverage. This is not implementation and does not close Phase 2.

### Phase 3 — functional implementation placement
The implementation feature list has been placed in Section 10.7 of the Phase 3 execution roadmap: add independent question/save; add paragraph/element with relative placement; PDF view/page selection/external open/Drive/print/share; WhatsApp and system sharing; phone display-scale control; editor zoom and preview; predefined and white backgrounds; page navigation by controls and swipe; global visibility/decoration/ruling settings applied across all pages; and header editing/font family/font size.

### Source and deduplication notes
- Extraction was performed visually, then confirmed with the audio transcript; duplicate visual/audio mentions are consolidated into one requirement per feature.
- Display-size numeric examples (1000, 1250, 1550, 1600, and over 2200) are examples only, not locked preset values.
- Header details beyond what was explicitly shown or spoken remain subject to reference verification.
- These items are documentation/planning updates only; no code or UI was changed.

### Status and phase safeguards
- Phase 2 remains open; this addition does not approve architecture or close gates.
- Phase 3 remains closed as a roadmap/planning document; no implementation is started or authorized by this update.
- Continue following the Phase 2.5 consolidation/exit checkpoint and existing Phase 3 entry gates.


## Owner decision update — permanent release invariant and free pilot (2026-11-24)

**This update supersedes any earlier conflicting release, schedule, or phase-placement statement in this handoff.**

- No version may be released without a reliable, tested owner-controlled remote release/update path.
- Phase 2 must deliver the minimum Remote Release & Update Gate before the first public APK. See `ADR-002-PERMANENT-RELEASE-CONTROL-AND-IN-APP-UPDATES.md` for contracts, Android constraints, security, failure behavior, and acceptance gates.
- After the gate passes, the app may be distributed directly as a free APK pilot outside Google Play, with full editing and no subscription/activation-code requirement.
- The pilot target is approximately 30 days, extendable by the owner; it has no automatic shutdown or fixed expiry.
- The complete mobile-first Arabic RTL dashboard and License Center are built during the free pilot as Phase 3 work. The former 7–10-working-day target is withdrawn.
- Paid activation is blocked until licensing, dashboard, security, data protection, release management, legacy parity, and teacher-workflow acceptance pass and the owner authorizes it.
- Android update flow downloads and verifies the APK in-app, then invokes the official Android installer. Silent installation is not promised. Package name and signing identity must remain stable; versionCode must increase.
- The owner must retain provider-account, stable endpoint, artifact-hosting, and signing-key control. Offline devices cannot receive new commands until they reconnect. Update/service failure must not delete or corrupt exams.
- **SUPERSEDED:** the Phase 2.5 required-gate wording in this dated release-control note is historical residue. Current structure is Phase 1 CLOSED, Phase 2 OPEN, Phase 3 NOT STARTED, Phase 4 integration/operationalization; Phase 2.5 is abolished. The minimum Remote Release & Update Gate remains a Phase 2 prerequisite before the first public APK.


## Document Core architecture decision continuity — 2026-11-30

The project owner approved **DC-ADM-001 — Document Core Admission Authority**. Document Core coordinates and issues the sole final accept/reject decision for document candidates. E1–E7 keep ownership of their own validation rules. Persistence must not store a document as accepted unless the exact candidate/version is bound to a valid Core admission decision; Persistence retains durable storage integrity, transactions, concurrency, recovery and technical consistency. Accepted candidates must be immutable or safely isolated, and changes require re-admission with commit-time exact-candidate verification to prevent TOCTOU races.

Canonical decision record: [PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md](PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md).

This approval covers the architectural principle and responsibility boundaries only. Detailed contract, implementation, tests, CI, builds, migrations and runtime acceptance remain outside authorization. Document Core remains OPEN (L1/L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE); C-L2-A…E remain approved scope boundaries but OPEN pending evidence. No transition to Command & History.

**Change boundary:** documentation-only continuity update; no implementation or verification performed or authorized.

 
## Document Admission Contract continuity — 2026-11-30

The next technical design artifact is [DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md](DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md), contract ID DAC-DC-001 v0.1. It translates approved decision DC-ADM-001 into a proposed contract for candidate snapshots, Core admission, E1–E7 validator attestations, ACCEPTED/REJECTED/BLOCKED evaluation, receipt binding, Persistence commit verification, concurrency/revision handling, four producer flows, and DAC-01…DAC-26 evidence obligations.

Important source findings recorded in the proposal: editor, Legacy Import, and Backup Restore currently call the raw ExamDatabase save path in the inspected files; ExamDatabase.save accepts ExamDocument directly. Full repository-wide write-path tracing is still required. E6 asset staging/compensation on restore remains an open cross-owner design issue.

DAC-DC-001 is proposed for owner review only. It is not detailed-contract approval or implementation authorization. No code, schema, tests, CI, build, migration, or runtime behavior changed. Document Core remains OPEN and no transition to Command & History is authorized.

## DAC-DC-001 owner approval and technical decision update — 2026-11-30

The project owner approved DAC-DC-001 v0.1 as an engineering baseline for continued design work only. OPEN-DAC-01 is resolved at design level: use a versioned document-specific canonical JSON representation (exam-document-c14n-v1), RFC 8785 canonical JSON rules, and SHA-256 over trusted canonical UTF-8 bytes; preserve list order and exact strings, cover all persisted semantic fields, reject non-finite numbers, and do not hash the current permissive persistence serialization as a substitute. OPEN-DAC-02 is resolved at design level: Persistence owns DocumentRevision = (generationId, sequence); creates establish a fresh generation at sequence 1, updates compare the expected pair and increment sequence atomically, and delete/recreate uses a new generation to prevent ABA/stale replay. Fingerprint and revision serve distinct purposes and both remain required.

The current ExamDocument model has schemaVersion but no persisted revision contract; the current ExamDatabase.save performs replace semantics without an expected-revision comparison. These remain static source observations, not runtime findings. Physical schema, migration, implementation APIs, and tests are not approved or executed.

OPEN-DAC-03, OPEN-DAC-04, OPEN-DAC-05, OPEN-DAC-06 and OPEN-DAC-07 remain OPEN. Document Core remains OPEN; L1/L2 are not met; no Command & History transition is authorized. No code, schema, migration, test, CI, build, APK, or runtime work was performed or authorized.


## Continuity checkpoint — Document Core closure plan, Round 1 (2026-11-30)

The owner approved the four-round closure plan and directed work to begin with Round 1. Round 1 reviewed the active E1–E7 ownership register, E6 asset lifecycle/restore rules, E7 question/content/grade requirements and DAC-DC-001. A consolidated design proposal for DAC-03…DAC-07 is recorded in `DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md`; its evidence/owner split is recorded in `PHASE-2_DOCUMENT_CORE_EVIDENCE_TRACEABILITY_REGISTER.md`.

The proposal recommends: (1) Core-derived validator applicability from a trusted typed snapshot inventory and versioned E1–E7 manifest; (2) opaque Core-issued exact-candidate receipt with single-use/reconciliation controls and an explicitly bounded in-process threat model; (3) E6 stage/verify/promote before Persistence document commit, followed by reference-aware compensation/recovery; (4) versioned warning policy that preserves E5's owner-approved advisory scientific warnings and teacher intent; and (5) independent per-candidate import commits with explicit partial-success reporting, while each single-document restore remains atomic at its own acceptance boundary. DAC-27…DAC-32 are proposed future evidence cases.

**Owner disposition is still pending.** The five defaults must not be treated as finally approved merely because the four-round plan was approved. No owner validator implementation/version, E6 attestation, API, schema, migration or test result is inferred. No code, tests, CI, build, APK, migration or runtime action was performed or authorized. Document Core remains OPEN; L1/L2 NOT MET; C-L2-A…E OPEN; Command & History transition remains blocked.


## Continuity checkpoint — Document Core closure plan, Round 2 (2026-11-30)

The project owner approved Round 1 DAC-03…DAC-07. The approval is recorded in `DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md` and the evidence register. It freezes design policy only; validator contracts/versions, E6 attestations and execution evidence remain open.

Round 2 reviewed the approved normalized Core/E6/E7/Page Flow ownership map, E7 owner-approved question/mark/numbering requirements, source identity findings and historical grade evidence. A companion proposal `DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md` (DIR-DC-001 v0.1) records the corrected semantic graph, identity invariants, recommended ID scopes/issuers, explicit order, grade ownership, legacy preservation, restore/import/duplicate semantics, deletion/retention boundaries and DIR-01…DIR-16 proof obligations.

Key correction: Questions are document-scoped E7 semantic entities, not children owned by Pages. Pages own Page identity/order and page-bound placements/fragments; those refer to Questions/Parts. Core owns Document/Page identity and graph integrity; E7 owns Question/Part identity/hierarchy/order/content/grade meaning; E6 owns AssetId and normalized asset-reference records; E1 owns placement geometry; Page Flow owns fragmentation/reflow.

**DIR-DC-001 awaits consolidated project-owner disposition** on recommendations in §12. Existing ownership and E7 product requirements are already approved and are not being reopened. C-L2-B remains OPEN. Document Core remains OPEN; L1/L2 NOT MET; no Command & History transition. No implementation, schema, migration, tests, CI, build, APK or runtime work was performed or authorized.


## 11. Continuity checkpoint — Document Core Round 2 and Round 3 (2026-11-30)

**Active repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Active branch:** `phase-2-engine-map`  
**Reviewed baseline before Round 3 documentation:** `bae56a0b785018246c1f8cf7398288bfe63d3f42`

### Owner decisions now in force

- DC-ADM-001 remains the approved admission-authority principle: Core alone issues the final document candidate accept/reject decision; E1–E7 retain domain validation; Persistence commits only the exact admitted candidate and retains storage/transaction/concurrency/recovery responsibility.
- DAC-DC-001 v0.1 is approved as a design baseline. DAC-03…DAC-07 design policy is approved; implementation and evidence remain open.
- DIR-DC-001 v0.1 and all eight recommendations are approved as a conceptual identity/relationship baseline. The approved defaults are recorded in its §14. DIR-01…DIR-16 remain proof obligations, not executed tests.

### Round 3 result

See `docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_3_CLOSURE_EVIDENCE_MATRIX.md` for the consolidated C-L2-A…E closure matrix, production source route inventory, DAC/DIR crosswalk, owner evidence responsibilities and historical compatibility gate.

The active source inspection found direct Persistence save routes for new-document creation, editor save, generic PDF import, embedded editable-project PDF replace-content, legacy import and backup restore. The inspected database save uses replace semantics without an expected-revision check; no common Core admission receipt is visible in those routes. The production document model inspected still lacks stable Page identity and a first-class Question/Part identity graph. Authentic historical DB/backup evidence is not established.

### Current disposition and constraints

- Document Core: OPEN.
- L1: NOT MET.
- L2: NOT MET.
- L3: NOT ASSESSABLE AS APPROVED SCOPE.
- C-L2-A…E: APPROVED — SCOPE BOUNDARY ONLY; all five remain OPEN.
- Command & History transition: NOT PERMITTED before formal Core closure and owner acceptance.
- Phase 2 remains documentation/research/review; no code changes, tests, CI, builds, APKs, migrations, database mutation, backup/restore execution or runtime/device verification without separate explicit owner authorization.

The next work must obtain the missing owner-specific contracts/attestations and authentic historical samples, and maintain exact evidence provenance. Do not treat this handoff or the matrix as implementation authorization.


## 12. Continuity checkpoint — Round 4 independent evidence authority review (2026-11-30)

See `docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_4_INDEPENDENT_EVIDENCE_REVIEW.md`.

Key control: E1–E7 and shared-system owners produce evidence for their own responsibilities; Document Core verifies candidate-bound completeness and issues the sole final admission decision; Persistence proves receipt-gated commit/revision/recovery; the project owner accepts the integrated closure package. An owner attestation does not replace executed evidence where execution is required.

The review also reconciles earlier PENDING snapshots in the Owner Decision Brief and Evidence Register with the later owner-approved disposition: C-L2-A…E **APPROVED — SCOPE BOUNDARY ONLY**, all OPEN. Naming convention: `DAC-DC-001` for design decisions, `DAC-CASE-01…32` for evidence cases, and `OPEN-DAC-0x` for unresolved detailed decisions.

**Current status:** Document Core OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. No transition to Command & History. Phase 2 remains documentation/review only; no implementation or verification execution authorized or performed.

## 13. Continuity checkpoint — Round 5 owner evidence request preparation (2026-11-30)

See `docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_5_OWNER_EVIDENCE_REQUEST_REGISTER.md`.

Round 5 prepared bounded evidence requests for Document Core, E1–E7, Persistence, Page Flow, Command & History, PDF & Print and the project owner. The register defines a common evidence response envelope (contract/version, exact repository/commit, candidate identity/fingerprint, test/procedure, environment, result, artifacts, limitations and owner attestation), owner-specific proof obligations, cross-owner acceptance routing and response tracking.

**Administrative state:** all requests are PREPARED — NOT ISSUED; no external messages or GitHub issues were sent/created. No named individual, due date, waiver or delivery commitment was inferred. This is governance documentation only.

**Current disposition unchanged:** Document Core OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. C-L2-A…E APPROVED — SCOPE BOUNDARY ONLY, all OPEN. DIR-01…DIR-16 remain proof obligations; OPEN-DAC-03…07 remain OPEN. No transition to Command & History before formal Core closure and project-owner acceptance. No implementation or verification execution authorized or performed.


## 14. Continuity checkpoint — Round 6 adversarial request audit and freeze (2026-11-30)

See `docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_6_ADVERSARIAL_REQUEST_REGISTER_AUDIT.md` and the corrected/frozen `PHASE-2_DOCUMENT_CORE_ROUND_5_OWNER_EVIDENCE_REQUEST_REGISTER.md`.

Round 6 challenged all 13 prepared owner requests against the current Seven-Engine Functional Audit Register, Round 4 authority/crosswalk, DIR-DC-001 and DAC-DC-001. Material corrections were made: BLOCKED is an operational evaluation state, not a third final admission decision; Core owns Page IDs/order while E1/Page Flow own placements/fragments; E7 owns Content Block identity/order while E2 owns text payload structure; PDF & Print owns final output acceptance; E5 scope is current C1–C4/F1–F4 with F5 assigned to shared feedback; E6 specification closure is not production proof and OPEN-DAC-05 remains open; the owner-approved 30-day saved-project deletion/restore/permanent-delete lifecycle and independent PDF retention are preserved; Command & History request is evidence inventory only and does not authorize transition.

**Round 6 disposition:** adversarial audit COMPLETE; 12 owner requests READY — PREPARED and OER-CH-01 READY WITH PHASE HOLD — PREPARED; all 13 NOT ISSUED. No external messages/issues were sent or created. No implementation or verification execution was performed or authorized.

**Status unchanged:** Document Core OPEN; L1/L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E APPROVED — SCOPE BOUNDARY ONLY, all OPEN; DIR-01…DIR-16 remain proof obligations; OPEN-DAC-03…07 remain OPEN; E6 specification audit CLOSED only, production evidence OPEN; E7 audit OPEN. No transition to Command & History before formal Core closure and project-owner acceptance.

**Remaining sequence is fixed:** Round 7 = evidence intake/adjudication; Round 8 = final integrated closure assessment and owner recommendation. Round 8 is the final round; if evidence is missing, record NOT CLOSED and blockers. No Round 9 is implied.


## 15. Continuity checkpoint — Round 7 evidence intake (2026-11-30)

See `docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_7_EVIDENCE_INTAKE_AND_ADJUDICATION.md`. The Round 7 repository intake sweep and available-artifact adjudication are complete. The Round 5 requests remain PREPARED — NOT ISSUED; no response window was opened, no owner response package was submitted, and no issue/message was sent. Correct status is NOT ISSUED — NO RESPONSE WINDOW OPEN, not an owner failure to respond.

Read-only inspection found bounded pre-existing E1 evidence: `feature/e1-minimum-core` has a successful CI run 45694447757 on exact branch head `fb91be3670de059308895f881663fa6d9fd0a69e`; the E1 contract still requires physical Android checks and stable integration evidence. Draft PR #2 has a separate grade-grid acceptance record and successful run 45819757231 on `f1c2106db4546ff0d1ec817bcc549381cfd9e254`; it remains OPEN/DRAFT/UNMERGED, and the documented grade-grid scope does not satisfy OER-E1 or OER-PDF-01. Physical paper output is explicitly not verified. No formal owner evidence envelope or candidate-bound Core report was found.

**Round 7 disposition:** repository intake COMPLETE; available-artifact adjudication COMPLETE; formal owner-response adjudication BLOCKED because requests were not issued and no response packages were submitted. No technical gate closes.

**Status unchanged:** Document Core OPEN; L1/L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E APPROVED — SCOPE BOUNDARY ONLY, all OPEN; DIR-01…DIR-16 remain proof obligations; OPEN-DAC-03…07 remain OPEN; E6 specification closure only, production evidence open; E7 audit open. No transition to Command & History.

**Final sequence:** Round 8 is the final integrated closure assessment. It must recommend NOT CLOSED if the required evidence remains absent. No Round 9.


## 16. Final continuity checkpoint — Round 8 closure determination (2026-11-30)

Final assessment: `docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_8_FINAL_CLOSURE_ASSESSMENT.md`.

**FINAL RESULT: DOCUMENT CORE NOT CLOSED. ROUND 8 COMPLETE.** The agreed eight-round closure sequence is complete; there is no Round 9. The project owner should withhold final closure acceptance on the current evidence record.

Controlling statuses: Document Core OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E all OPEN; DIR-01…DIR-16 remain proof obligations; OPEN-DAC-03…07 remain OPEN; E6 specification audit CLOSED at specification level only while production evidence remains open; E7 audit OPEN; Command & History remains on PHASE HOLD.

The thirteen OER requests remain PREPARED — NOT ISSUED. No owner response window was opened and no owner is deemed non-responsive. Round 7's E1 CI and grade-grid artifacts remain bounded supporting evidence only; they do not close E1, Core admission, Persistence or PDF/Print gates. Principal blockers are missing integrated candidate-bound Core admission evidence, receipt-gated Persistence atomicity/revision/recovery proof, production identity graph, schema/evolution and authentic legacy corpus proof, complete producer-route/no-bypass evidence, and required engine/shared-system attestations.

No code, schema/API, test, CI, build, migration, database, backup/restore, runtime/device, PDF/print, external dispatch or Command & History activity was authorized or performed in Round 8. Any future work requires a separate explicit project-owner decision and scope; it is not an implicit ninth round.


---

## 2026-12-01 — Document Core 38-family / 44-criterion reconciliation checkpoint

The 44 Document Core criteria are identifiable as **14 L1 + 20 L2 + 10 L3 proposal domains**. The existing working-audit §37 already crosswalks those 44 criterion IDs against requirement authority, owner boundaries, source/test observations and evidence state. The ten L3 domains remain proposal-only; the 44 must not be described as 44 approved requirements or 44 Core-owned implementation tasks.

The unresolved side is the **38 named contract families**: no authoritative, complete family list has yet been located in the inspected controlling documents, so no 38-to-44 mapping is claimed. Continue only with a bounded search for that source and assess whether its absence materially changes implementation scope, ownership, dependencies or acceptance. If not, preserve it as a traceability limitation and apply the approved stopping rule.

No contract, requirement status, L1/L2/L3 disposition, code, schema v1, template, test, CI, build, migration or runtime behavior changed in this checkpoint.


---

## 2026-12-01 — Final decision on the 38-family / 44-criterion discrepancy

The 44-side inventory is verified: 14 L1 + 20 L2 + 10 L3 proposal-only domains. Its criterion-to-authority crosswalk in the Document Core working audit §37 records requirement authority/approval, owner boundaries, source/test observations and evidence disposition; §§29–32 and §38 provide the source trace and five-gate ownership split.

No complete authoritative named list of 38 contract families was located in the inspected controlling records. Therefore the 38 count remains **historical / unverified**, and no 38-to-44 mapping is claimed. Under the owner-approved stop rule, close the historical-source investigation as a bounded traceability limitation. It is not a blocker to the execution-definition handoff because implementation scope, ownership and dependencies are already recorded with unresolved proposals and evidence gaps explicitly marked. Do not invent 38 implementation tasks or initiate Round 9. Reopen only if an authoritative source later appears and materially changes scope, contract, ownership, dependencies, sequencing or acceptance.

This closes only the count-source investigation. Document Core remains OPEN; L1/L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E remain OPEN. No code, schema v1, templates, tests, CI, build, migration or runtime behavior changed; no implementation or production acceptance is claimed.


## 2026-12-01 — Final bounded inventory for Document Core audit stopping point

The remaining audit-only work is one consolidated implementation-definition/dependency matrix, not another source-search round. The matrix must give every material work package the seven fields in Working Audit §1.1: authoritative source/status/level; behavior or invariant/contract; accountable owner and consumers; source-backed production gap; prerequisites and parallelization; implementation boundary and later acceptance evidence; and material unresolved owner decision or explicit deferral.

The matrix must distinguish Core-owned admission, document graph integrity, canonical serialization/versioning and Persistence hand-off from E1–E7 and shared-system dependencies. It must carry L1 minimum foundation, L2 integration, and L3 proposal-only scope separately. The existing 44-criterion crosswalk, approved owner boundaries, DAC/DIR design baselines, lifecycle route map and FR-01…FR-23 roadmap map are inputs; they are not to be reopened absent a material contradiction. The 38-family investigation remains closed as a bounded traceability limitation; no Round 9.

Deferred to later separately authorized gates: detailed owner validator contracts/attestations, concrete receipt/API and Persistence verification, E1/E2–E7 technical contracts, E6 production integration, physical schema/ID/order choices, migration adapters/authentic legacy corpus, production no-bypass proof, executed tests/CI/device/PDF/print evidence. The thirteen OER requests remain PREPARED — NOT ISSUED.

**Target audit disposition:** AUDIT SUFFICIENT FOR EXECUTION PLANNING after the seven-field matrix is consolidated and cross-document consistency is verified. This is not technical Document Core closure. Document Core remains OPEN; L1/L2 NOT MET; L3 NOT ASSESSABLE; C-L2-A…E OPEN; Command & History remains on PHASE HOLD. No implementation or verification is authorized by this handoff.


## 2026-12-01 — Document Core final implementation-definition matrix completed

Created and reconciled PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md on branch phase-2-engine-map. It contains eight accountable work packages (DC-PLAN-01…08) and all seven owner-approved execution-definition fields, with L1/L2/L3 separation, Core versus E1–E7/shared-system boundaries, source-backed gaps, dependencies, parallelization, later acceptance evidence and explicit deferrals.

The matrix carries forward the existing 44-criterion crosswalk, C-L2-A…E boundary review, lifecycle routes, FR-01…FR-23 failure/recovery map, DAC/DIR decisions and Package 1/2 findings. The 38-family investigation remains closed as a traceability limitation. No Round 9 or further broad Document Core audit is required.

**Stopping test: SATISFIED.** The Document Core audit-definition track is now **AUDIT SUFFICIENT FOR EXECUTION PLANNING — STOP EXPANDING DOCUMENT CORE AUDIT**.

This is not technical Core closure: Document Core remains OPEN; L1/L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E OPEN — SCOPE BOUNDARY ONLY. Command & History remains on PHASE HOLD pending separate formal Core technical closure and owner acceptance. All implementation, schema, migration, test, CI, build, device, PDF/print and production-acceptance work remains outside this documentation-only update and requires separate authorization.

---

## 2026-12-01 — Independent four-system planning document

A separate, self-contained document has been created at `docs/architecture/PHASE-2_REMAINING_FOUR_SYSTEMS_INDEPENDENT_COMPREHENSIVE_DEFINITION.md` on `phase-2-engine-map`.

It is a standalone companion artifact for Command & History, Persistence, Page Flow and PDF & Print. Its substantive content is not embedded in, appended to, or merged into the seven-engine functional audit register. The register remains the existing controlling inventory/source-audit record; this handoff entry is only a navigation pointer.

The independent document contains 16 work packages and preserves the seven-field definition standard, evidence distinctions, owner boundaries, dependencies, unresolved decisions and explicit non-authorization. The four systems remain OPEN; no implementation or verification is claimed. Phase 2 remains in progress; Phase 3 has not started.


---

## G2 continuity checkpoint — 2026-12-01

**Current workstream:** Command & History G2 — L1 ownership and architecture.  
**Status:** G2 PARTIAL / IN PROGRESS; not closed.

G1 remains closed for source-route discovery only, within the baseline `lib/**/*.dart` scope and authoritative code commit `ca6cf736925e4960113492889c98c0a2c6743a3f`.

G2 Round 2 reconciled the current-state custody map with:
- DC-ADM-001 (Core sole final candidate admission authority; E1–E7 domain validation; Persistence exact admitted-candidate commit);
- DIR-DC-001 (Core Document/Page identity; E7 Question/Part/Content Block identity and semantic order; E6 AssetId and lifecycle; E1/Page Flow placement/fragment boundaries; Persistence revision ownership);
- the four-shared-system implementation-definition matrix;
- the E1–E7 functional ownership records, including E6's approved asset-lifecycle direction.

The reconciliation distinguishes **CONFIRMED** responsibility principles/design baselines from **PROVISIONAL** owner/API details and **BLOCKED** cross-system integrations. It does not approve a new API, freeze a schema, or change the Core technical status.

**Key unresolved dependencies:** Core admission/receipt and technical closure; Persistence revision/commit/recovery handshake; E6 cross-resource staging/promotion/compensation; Page Flow reflow/fragment contract; Command & History mutation-authority and history-lifetime decisions; engine-specific command/inverse declarations.

**Current-state contrast remains unchanged:** the inspected baseline has editor-held working state, direct `ExamDatabase.save` replacement writes, direct import/restore persistence routes, editor-coupled reflow, path-based asset references without the target E6 registry, and raster/A4 PDF output. These are bounded static-source observations, not runtime claims.

**Controlling records updated and verified:**
- `PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md` — G2 Round 2 cross-system ownership/contract reconciliation.
- `PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` — matching G2 status and dependency summary.

**Next action:** continue G2 only on the remaining L1 ownership decisions and their blockers. Do not proceed to G3 or implementation until the G2 exit criteria are met. Document Core remains OPEN; L1/L2 NOT MET; Command & History remains PHASE HOLD. No production, schema-v1, migration, template, API-freeze, device, PDF or print work is authorized by this checkpoint.


---

## G2 Round 3 continuity checkpoint — 2026-12-01

**Status:** G2 PARTIAL / IN PROGRESS — NOT CLOSED. Work was performed against `phase-2-engine-map`; current-source custody findings remain tied to baseline `ca6cf736925e4960113492889c98c0a2c6743a3f`.

Round 3 reconciled the Command & History execution plan with:
- the shared-system ownership boundary and CH-PLAN-01…03 / PERS-PLAN-01 in the four-system definition matrix;
- CS01-L1-001…005 and source-route findings in the controlling Shared Systems Functional Audit Register;
- DC-ADM-001, which keeps Core admission, engine validation, Command & History and Persistence as separate responsibilities.

**Architecture model recorded:** canonical mutation coordination belongs to Command & History; Core alone admits the exact candidate; Persistence alone owns durable commit/revision. Command & History owns logical history identity/order/grouping/undo-redo semantics, while E1–E7 own domain-specific inverse/replay behavior.

**Decision proposals, not approvals:** DEC-CH-G2-01 proposes command-required coordination for all canonical persisted mutations; DEC-CH-G2-02 proposes in-memory per-open-document-session history without persisted crash replay in L1; DEC-CH-G2-03 proposes publishing history only after confirmed durable commit. These have not been promoted to owner-approved decisions.

**Remaining blockers:** Core exact-candidate admission contract and technical closure; Persistence revision/commit/indeterminate-recovery contract; E6 asset compensation; engine inverse/replay declarations. CS01-L1-002 and CS01-L1-005 remain blocked at detailed-contract level.

**Controlling documents updated:** Command & History execution plan and Shared Systems Functional Audit Register contain the complete Round 3 model, decision log, L1 traceability and blockers. Document Core remains OPEN (L1/L2 NOT MET); Command & History remains PHASE HOLD. G2 is not closed; G3 has not started.

**Next action:** resolve DEC-CH-G2-01/02 against existing owner-approved requirements and decision records, then reassess G2 exit. No implementation, schema-v1/persisted-format change, migration, template change, API freeze, CI/runtime/device/PDF/print validation is authorized.


---

## G2 Round 4 continuity checkpoint — 2026-12-01

**Status:** G2 PARTIAL / IN PROGRESS — NOT CLOSED. G3 has not started.

Round 4 checked Round 3's proposals against the four-system implementation matrix (CH-PLAN-01/02), the owner-approved Document Core Admission Authority decision (DC-ADM-001), the Core owner-decision brief, and the execution plan's explicit decision register (DEC-CS-001 and DEC-CS-CH-002).

**Findings:**
- CH-PLAN-01 requires a unified explicit command lifecycle for canonical mutations and no silent editor/import/restore bypass. However, the decision register still leaves command-only versus command-preferred with bounded exceptions to the project owner. No exception policy or exclusive route was silently approved.
- Command & History's history responsibility is established, but session-only versus persisted history and save/reopen/process-restart behavior remain unresolved. The Round 3 session-only model remains a proposal.
- DC-ADM-001 fixes Core's final admission authority and Persistence's exact-candidate commit responsibility; it does not decide command dispatch exclusivity or history lifetime.
- DEC-CH-G2-03 remains a provisional conceptual commit/history ordering; detailed receipt/revision and indeterminate-failure behavior remain blocked.

**G2 L1 status:** L1-001 and L1-003 partial with owner-decision blockers; L1-002 and L1-005 blocked by Core/Persistence (and E6 for assets); L1-004 responsibility split established, transition details deferred. No requirement status was upgraded.

**Next required owner action:** explicitly dispose of DEC-CH-G2-01 (mutation authority/exceptions) and DEC-CH-G2-02 (history lifetime/durability). G2 cannot be closed and G3 cannot start until these choices are recorded. No production/schema/migration/template/API or verification work was performed or authorized.


---

## G2 Round 5 continuity checkpoint — 2026-12-01

**Owner decisions recorded:** the project owner explicitly approved DEC-CH-G2-02 as proposed and DEC-CH-G2-01 with the clarification that the governed canonical-mutation route is mandatory but Undo eligibility is a separate policy. The approval is recorded in the Command & History execution plan and Shared Systems Functional Audit Register.

**Approved policy summary:**
- Every canonical persisted document-state mutation must pass through the governed Command & History mutation path; no silent editor/create/import/restore/engine bypass. Internal/corrective operations may be excluded from user-visible Undo only through an explicit bounded classification, rationale and ownership policy. Presentation-only transient state, read-only work and output projections are outside canonical mutation scope; migration remains separately governed by Core/Persistence.
- Each open document/session has its own in-memory Undo/Redo history. Save does not clear it; close discards it; reopen starts a new history. L1 does not require persisted history or restoration after process restart. Saved document durability and unsaved-data recovery remain separate Core/Persistence obligations.

**Current gate:** G2 remains PARTIAL / IN PROGRESS — NOT CLOSED; G3 has not started. The policy-choice blockers for DEC-CH-G2-01/02 are resolved, but this is not technical verification or automatic G2 closure. CS01-L1-002 and CS01-L1-005 remain blocked by Core/Persistence detailed contracts and E6 compensation; CS01-L1-004 remains partial pending transition/inverse/failure evidence; DEC-CH-G2-03 remains provisional.

**Next action:** continue G2 technical evidence and reassess every exit criterion. Command & History implementation remains PHASE HOLD pending Core technical closure and separate owner acceptance. No production implementation, schema-v1/persisted-format change, migration, template, API freeze or test/CI/build/APK/device/PDF/print validation is authorized by this policy approval.


---

## G2 Round 6 continuity checkpoint — 2026-12-01

**Current gate:** G2 CLOSED — L1 ownership and architecture only. **Next gate:** G3 — L1 contract and failure semantics.

Round 6 synchronized the owner-approved DEC-CH-G2-01/02 decisions into the four-system implementation-definition matrix, reconciled the stale “owner decision required” planning text, and defined the minimum conceptual history model: per-open-document-session scope, document/session association, entry identity, deterministic order, logical group boundary, applied/undone boundary, and engine-owned inverse/replay.

**L1 disposition:** L1-001 has a traceable owner map and approved canonical-mutation route policy. L1-003 has a minimum history model. L1-002, L1-004 and L1-005 have explicit blockers with accountable owners and later gates: Core exact-candidate admission; Persistence revision/commit/indeterminate recovery; E1–E7 inverse/replay declarations; and E6 asset stage/promote/compensation. No CS01 requirement is marked Verified.

**G2 closure meaning:** only the ownership/architecture gate is closed because all five L1 items have traceable definitions or explicit blockers. The overall nine-condition functional audit closure remains for G6. Document Core remains OPEN (L1/L2 NOT MET). Command & History implementation remains PHASE HOLD.

**Next action:** begin G3 with a technology-neutral command input/result/error/state-transition contract skeleton and deterministic examples, without inventing Core/Persistence API fields. Keep exact receipt/revision/commit/recovery and E6 compensation integration blocked pending owner contracts. No production implementation, schema-v1/persisted-format change, migration, template, API freeze or runtime/CI/device/PDF/print validation is authorized.


---

## G3 Round 1 continuity checkpoint — 2026-12-01

**Current gate:** G3 PARTIAL / IN PROGRESS. G2 is CLOSED for L1 ownership/architecture only.

G3 Round 1 produced a technology-neutral command lifecycle and failure matrix using DC-ADM-001, DAC-DC-001 v0.1 (design baseline only), the Core implementation-definition matrix and CH-PLAN-01/02/03. The lifecycle distinguishes operation intent, preconditions, candidate preparation, Core admission, Persistence commit, outcome reconciliation and history publication. The failure matrix distinguishes Core REJECTED/BLOCKED from Persistence non-commit and indeterminate outcomes.

**Critical unresolved case:** Persistence may durably commit a candidate while Command & History fails to publish/update the corresponding in-memory history entry. No safe atomicity/recovery protocol is approved; this remains a named blocker, not an assumed rollback.

**Active blockers:** exact Core receipt/candidate binding; Persistence revision/commit/indeterminate recovery; E6 asset stage/promote/compensation; E1–E7 inverse/replay declarations. DEC-CH-G2-03 remains provisional; non-reversible, compound-failure, redo-branch, resource-limit and stale-state command policies remain open at their assigned gates.

**Next action:** reconcile each Core admission and Persistence commit outcome against document state, history state, user/system result and retry/recovery rule. Keep all concrete API fields, schema, implementation and verification work on hold.

Document Core remains OPEN (L1/L2 NOT MET). Command & History implementation remains PHASE HOLD. No production, schema-v1, migration, template, API-freeze, test/CI/build/APK/device/PDF/print work is authorized.


## Command & History continuity — G3 Round 2 outcome reconciliation (2026-12-01)

G3 Round 2 completed a proposal-level reconciliation of Document Core admission outcomes against Persistence commit outcomes. The detailed matrix and Undo/Redo overlay are in `PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md`; the controlling status summary is in `PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md`.

Key rules: ACCEPTED is not committed; only confirmed COMMITTED permits history publication/cursor advancement. REJECTED/BLOCKED prohibit Persistence. Receipt-invalid, candidate-mismatch, revision-conflict and confirmed-rollback outcomes leave history unchanged. COMMIT_INDETERMINATE leaves durable state unknown and prohibits blind retry or cursor movement. A commit followed by history-publication failure is a critical unresolved consistency gap; no rollback, outbox, replay or compensation mechanism is assumed.

New blockers BLK-CH-G3-01…05 cover indeterminate commit reconciliation, post-commit history recovery, exact candidate/receipt binding, E6/compound side effects, and retry/rebase/idempotency. G3 remains PARTIAL / IN PROGRESS. CS01-L1-002/L1-004 are design-partial; L1-005 and L2-003 remain blocked. No requirement is verified.

**Next action:** inspect only existing Core/Persistence evidence for an already-approved resolution to BLK-CH-G3-01 and BLK-CH-G3-02. If none exists, retain both as blockers; do not invent a recovery mechanism.

Document Core remains OPEN (L1/L2 NOT MET); Command & History implementation remains PHASE HOLD. Documentation-only work; no implementation, schema/API change, migration, test, CI/build/APK, device, PDF or print verification was performed or authorized.


### Command & History — G3 Round 2 upstream evidence follow-up (2026-12-01)

The existing Core/Persistence evidence was checked for approved solutions to the two critical recovery gaps. None was found in the controlling records reviewed.

- DAC-DC-001 v0.1 requires reconciliation of COMMIT_INDETERMINATE before retry, but leaves the actual reconciliation/idempotency/restart-recovery protocol open.
- Core Round 3 source evidence records raw Persistence save routes without visible Core receipt/revision gating, and no integrated E6/Persistence recovery evidence.
- The four-system implementation matrix keeps Persistence receipt/API, revision/CAS, idempotent retry, journal, cross-resource transaction and recovery decisions OPEN.
- The inspected database save uses replace semantics without a visible receipt/revision guard; the backup restore flow does not establish atomic document+asset recovery.

Therefore BLK-CH-G3-01 and BLK-CH-G3-02 remain critical blockers. This is bounded source/contract review, not a repository-wide or runtime claim. G3 remains PARTIAL / IN PROGRESS; L1-005 and L2-003 remain BLOCKED; no requirement is verified.

**Next action:** prepare precise owner questions/evidence requests for Persistence, Core and Command & History, without selecting their recovery design. No implementation or runtime work was performed or authorized.


### Command & History — G3 Round 3 preparation checkpoint (2026-12-01)

Prepared the minimum owner questions and evidence package for BLK-CH-G3-01 (indeterminate commit reconciliation) and BLK-CH-G3-02 (post-commit History publication failure), then tracked them in four separate GitHub Issues (#17–#20). The questions are allocated to Persistence, Document Core, Command & History and the project owner according to their authority boundaries. They request exact commit identity/read-back, idempotency, crash reconciliation, history publication/deduplication, session disposition and failure-injection evidence.

**Administrative state:** Issues #17–#20 are CREATED — OPEN — UNASSIGNED. No external email/chat/message was sent; no individual/team, deadline, milestone or owner commitment was created or inferred. No test or implementation work was authorized.

G3 remains PARTIAL / IN PROGRESS; both blockers remain OPEN; Command & History remains PHASE HOLD. The next step requiring external owner input must not be represented as completed until the owner responses are received and adjudicated.

---

## G3 Round 3 — owner clarification Issues created (2026-12-01)

The four prepared owner clarification requests were created as separate GitHub Issues after explicit project-owner authorization:

- [#17 Persistence — COMMIT_INDETERMINATE reconciliation](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/issues/17)
- [#18 Document Core — admission receipt and exact-candidate binding](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/issues/18)
- [#19 Command & History — unresolved-command lifecycle and post-commit History publication](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/issues/19)
- [#20 Project Owner — session/product policy after committed document but unavailable History](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/issues/20)

**Administrative state:** CREATED — OPEN — UNASSIGNED. No external email/chat/message was sent; no individual/team, deadline, milestone, or label was assigned. Issue creation must not be described as owner notification, owner response, approval, or blocker resolution.

**Current gate:** G3 PARTIAL / IN PROGRESS. BLK-CH-G3-01 and BLK-CH-G3-02 remain OPEN and critical. No requirement is Present/Verified. Document Core and Persistence remain OPEN; Command & History remains PHASE HOLD. The issues can be reviewed now and answered during the appropriate full implementation/verification stage when the requested evidence is available.

**Next bounded action:** perform evidence-only reconciliation of BLK-CH-G3-03, BLK-CH-G3-04 and BLK-CH-G3-05 against existing Core/Persistence, E6 and E1–E7 owner contracts. Record binding guarantees versus proposals, absent declarations and blocked dependencies with exact references. No implementation, schema/API change, migration, test, CI/build/APK, device, PDF or print work.

---

## G3 Round 4 — independent dependency triage checkpoint (2026-12-01)

A bounded review of existing Core/Persistence/E6/engine records was completed for BLK-CH-G3-03…05:

- **G3-03 exact candidate/receipt binding:** governing principle is specified, but receipt representation, Persistence commit-time verification, candidate/revision proof and stable command correlation remain OPEN.
- **G3-04 E6/compound side effects:** E6 ownership, owner-approved maturity allocation, lifecycle safeguards and high-level staging-to-finalization sequence are specified. Concrete cross-store transaction/recovery, reference accounting mechanics and complete engine inverse/replay/compound partial-failure contracts remain OPEN.
- **G3-05 retry/rebase/idempotency:** blind retry for indeterminate outcomes and silent overwrite of stale state are prohibited. Operation identity, idempotency key, duplicate-delivery rules, confirmed-noncommit retry and revision-conflict reload/rebase remain OPEN.

The exact evidence matrix and source references are in PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md under G3 Round 4. This review did not answer the owner questions, execute tests, verify runtime behavior, or authorize implementation.

**Current gate:** G3 PARTIAL / IN PROGRESS. BLK-CH-G3-01 and 02 remain OPEN and critical; BLK-CH-G3-03…05 remain OPEN. No CS-01 requirement is Present/Verified. Document Core and Persistence remain OPEN; Command & History remains PHASE HOLD.

**Next bounded action:** continue only with owner-contract/evidence reconciliation. In particular, identify engine-specific inverse/replay declarations that can be specified independently of the still-open shared command API; retain every missing declaration as an explicit owner dependency. No production code, schema/API change, migration, tests, CI/build/APK, device, PDF or print work.



## G3 Round 5 continuity checkpoint — engine inverse/replay inventory (2026-12-01)

**Status:** G3 PARTIAL / IN PROGRESS; G2 CLOSED for L1 ownership/architecture only. Command & History remains PHASE HOLD.

Round 5 completed an evidence-only E1–E7 inventory of domain inverse/replay declarations. Findings:
- E1: move/resize preview/commit/cancel requirements exist; no explicit domain inverse/replay payload.
- E2: insert/delete/replace/format undo/redo acceptance requirements exist; operation-specific range/identity/replay semantics remain unspecified.
- E3: structured AST edit capability exists and CH owns coordination; no concrete AST/matrix edit inverse/replay declaration. Mathematical matrix inversion is not document Undo.
- E4: dynamic geometry, constraints and transformations require Undo/Redo integration; graph/constraint-aware inverse/replay semantics remain unspecified.
- E5: strongest semantic declaration; undo/redo must restore chemical source, object relationships and teacher-intent decisions, including compound edits. Executable inverse/replay mechanics and grouping details remain open.
- E6: asset bytes must remain protected while history can restore references. This is a binding safety invariant, not an engine semantic inverse; reference accounting and compensation mechanics remain open.
- E7: acceptance requires atomic restoration of question content, order, marks and image relations; concrete identity-safe inverse/replay and copy/duplicate semantics remain incomplete.

**Cross-cutting rule:** Undo/Redo is a new governed mutation requiring Core admission and confirmed Persistence commit before history cursor movement. Database rollback/reconciliation and E6 compensation are not substitutes for semantic Undo. Partial compound durable outcomes have no approved safe cursor transition.

**No status upgrade:** BLK-CH-G3-04 remains OPEN; G3-01/02 remain OPEN and critical; G3-03/05 remain OPEN. CS01-L1-004 remains design-partial; no requirement is Present/Verified. Issues #17–#20 were rechecked and remain OPEN/UNASSIGNED. No implementation, schema/API change, migration, test execution, CI/build/APK, device, PDF or print work occurred.

**Next bounded action:** obtain/record engine-owned inverse/replay declarations for the specific operation families above, starting with the gaps that affect Phase 2 implementation scope and cross-engine atomicity. Keep shared command API, Core/Persistence recovery and E6 compensation unresolved until their owners provide the required contracts. Do not invent payload formats or execute implementation/tests.


## G3 Round 6 continuity checkpoint — owner declaration package (2026-12-01)

Round 6 translated the E1–E7 inverse/replay gaps into bounded owner declaration requirements, recorded in the Command & History Execution Plan §G3 Round 6:
- Common declaration fields: operation inventory and canonical/transient boundary; inverse meaning; replay meaning; identity/references; derived-state recomputation; compound boundary; stale/unavailable/failure behavior; fixtures and test traceability.
- E1: page-space transforms, alignment/order and canonical interaction mutations.
- E2: text-source/range/style/block restoration, anchors and committed composition semantics.
- E3: AST/matrix source-edit topology and pure-computation exclusion.
- E4: constraint/dependency graph restoration and deterministic recomputation.
- E5: chemical source/relationships/teacher-intent restoration and compound grouping.
- E6: asset relation/byte retention and safe replacement/delete/purge; compensation remains distinct from Undo.
- E7: question/part identity/order/marks/content/image relations; move versus copy/duplicate identity rules.
- Cross-engine declaration required for compound actions; CH coordinates history, Core admits candidates, Persistence confirms durable commit.

**Important:** This is a requirements checklist, not a received owner declaration or approved contract. No owner has been contacted or assigned by this round; no new GitHub Issues were created. No API/schema/payload design, implementation, migration, tests, CI/APK, device, PDF or print work was performed.

**Status unchanged:** BLK-CH-G3-04 OPEN; CS01-L1-004 PARTIAL; G3 IN PROGRESS; G3-01/02 critical OPEN; G3-03/05 OPEN; Document Core and Persistence OPEN; Command & History PHASE HOLD. No requirement is Present/Verified.

**Next bounded action:** prepare a traceable response/evidence worksheet against each engine checklist, then reconcile received declarations with existing test definitions and cross-engine atomicity. Do not interpret a blank declaration as owner approval or infer implementation details.


---

## G3 Round 7 continuity checkpoint — traceable engine evidence worksheet (2026-12-01)

Round 7 created and linked `PHASE-2_G3_ENGINE_INVERSE_REPLAY_EVIDENCE_WORKSHEET.md`. It provides 56 engine-by-declaration dispositions across E1–E7, exact reviewed source section/line references, mapped acceptance-test IDs and their limits, five cross-engine compound scenarios, a shared-system authority boundary, and a blank owner-response ledger.

**Key result:** the engine specifications contain uneven levels of semantic Undo/Redo intent. E5 gives the strongest source/relationship/teacher-intent restoration outcome but leaves executable inverse/replay mechanics and grouping open. E7-L2-T12 specifies atomic restoration of question content, order, marks and image relations but does not define an identity-safe inverse/replay implementation. E1/E2 have general Undo/Redo acceptance targets without operation-specific inverse/replay semantics; E3/E4 similarly lack domain inverse/replay mechanics. E6 defines AssetId/byte-retention safety but is not the owner of the referencing engine's semantic inverse; reference accounting and compensation remain open.

All E1–E7 owner declarations remain NOT RECEIVED. Test definitions are not execution evidence. No cross-engine scenario is closed.

**Status unchanged:** G3 PARTIAL / IN PROGRESS; G2 CLOSED for L1 ownership/architecture only; BLK-CH-G3-04 OPEN; CS01-L1-004 PARTIAL; G3-01/02 critical OPEN; G3-03/05 OPEN; Document Core and Persistence OPEN; Command & History PHASE HOLD; no requirement Present/Verified.

Issues #17–#20 were rechecked on 2026-12-01 and remain OPEN / UNASSIGNED. No external owner notification, response or approval is claimed.

No API/schema/payload format, persistence model, cursor behavior, implementation, migration, tests, CI/build/APK, device, PDF or print work was selected or performed.

**Next bounded action:** obtain the seven actual owner declarations and reconcile them against the worksheet, acceptance definitions and cross-engine atomicity requirements before proposing any contract or test work.


---

## G3 Round 8 continuity checkpoint — inverse/replay requests routed to existing owner issues (2026-12-01)

Round 8 posted the Round 6 inverse/replay declaration requirements as supplemental comments on the seven existing engine evidence issues: E1 #5, E2 #6, E3 #7, E4 #8, E5 #9, E6 #10, E7 #11. No duplicate Issues were created. Comment IDs: 7303802585, 7303803489, 7303804297, 7303805045, 7303806039, 7303806782, 7303807527. The existing Project Owner issue #16 received a routing comment 7303825168 requesting one named accountable delegate per engine.

At verification, #5–#11 remained OPEN and UNASSIGNED, each had one supplemental comment and no owner response. #16 remains the existing route for project-owner delegate identification; no named delegate or due date is invented. No standard CODEOWNERS file was found in the reviewed locations. Therefore the requests are POSTED, but actual E1–E7 declarations remain NOT RECEIVED.

**Five-system route verified:** the controlling shared-system register is PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md. Its five shared systems are Document Core, Command & History, Persistence, Page Flow, and PDF & Print. E1–E7 are separate domain engines whose inverse/replay declarations are inputs to CS-01 G3, not a replacement workstream. This remains G3 audit/evidence collection after G2 closure for L1 ownership/architecture only. It is not production Command & History implementation or Undo/Redo acceptance; the existing PHASE HOLD pending formal Document Core technical closure remains in force. No G4 transition or technical gate closure is claimed.

**Current status:** G3 PARTIAL / IN PROGRESS; BLK-CH-G3-04 OPEN; CS01-L1-004 PARTIAL; Document Core and Persistence OPEN; Command & History implementation PHASE HOLD; no requirement Present/Verified. No API/schema/payload format, cursor behavior, implementation, migration, test execution, CI/build/APK, device, PDF or print work occurred.

**Next bounded action:** obtain the named delegate decisions through issue #16, then intake and adjudicate the seven owner declarations against the worksheet. Until then, keep owner response status NOT RECEIVED and blockers open.


---

## G3 Round 9 — live owner-response intake check (2026-12-01 10:19 +03:00)

**Purpose:** Verify whether the seven Round 8 requests have produced actual E1–E7 declarations before any Undo/Redo design work.

**Live GitHub check:** Re-fetched Issues #5–#11 and #16 and their comment collections.
- E1 #5, E2 #6, E3 #7, E4 #8, E5 #9, E6 #10, E7 #11: all **OPEN / UNASSIGNED**; each has exactly one comment, which is the Round 8 supplemental request authored by the project integration account. No owner/delegate response is present.
- Project Owner #16: **OPEN / UNASSIGNED**; exactly one comment, the routing request asking the project owner to identify one accountable delegate per engine. No delegate decision is present.
- No named delegates, response window, due date, or owner approval can be established from the live records. Do not characterize any engine owner as late or non-responsive because no accountable delegate/response window has been established.

**Actual declaration intake:** E1–E7 = **0 of 7 received**. Round 8 dispatch is confirmed, but no acknowledgement or declaration has been obtained. The owner-response ledger remains NOT RECEIVED for all seven engines. No declaration may be synthesized from the project-authored specification, test definitions, or the supplemental request itself.

**Five-system route revalidated:** This work remains within **CS-01 Command & History / G3**, as evidence and dependency collection only. The five shared systems remain Document Core, Command & History, Persistence, Page Flow, and PDF & Print. E1–E7 are separate domain engines providing owner declarations to the CS-01 audit; the seven-engine functional audit remains the source of their functional scope and acceptance-test definitions. This does not reopen or replace that audit.

**Gate and exclusions unchanged:** G2 is closed only for L1 ownership/architecture. G3 remains IN PROGRESS; BLK-CH-G3-04 OPEN; CS01-L1-004 PARTIAL; Document Core and Persistence OPEN; Command & History implementation PHASE HOLD. No G4 transition. No Undo/Redo design, shared API/payload design, schema change, migration, production code, test authoring/execution, CI/APK, device, PDF, or print work is authorized or claimed.

**Next required input:** the project owner must identify/confirm the accountable responding delegate for each E1–E7 (or explicitly state that one named delegate is authorized to answer for multiple engines). Only after routing is established can actual declarations be collected and adjudicated against the worksheet's eight declaration dimensions, mapped acceptance tests, and five compound scenarios.


---

## G3 Round 10 — repository-wide authority and engineering-delegation reconciliation (2026-12-01)

**Trigger:** Repository-wide review requested after Round 9. Reviewed the complete recursive branch tree (139 entries), the controlling handoff, seven-engine register, five-system register, Command & History execution plan, Document Core owner-decision records, owner evidence-request register, README and the branch's recent commit history.

**Verified authority findings:**
1. The named project decision authority is **Muhammad Abdulhakim Al-Awlaki (محمد عبدالحكيم العولقي)**, explicitly identified in the Document Core Owner Decision Brief §§13–14 and the Seven-Engine Register §20. The project owner retains final authority over scope, waivers, consolidated priorities and implementation authorization.
2. The project handoff §3 explicitly assigns the assistant responsibility for **technical discovery and recommendations**. This is the recorded engineering delegation: the assistant should resolve research/source-inspection questions and produce technical recommendations rather than returning routine engineering analysis to the project owner.
3. The repository's approved ownership model assigns responsibilities to domain systems/engines E1–E7 and shared systems; it does not provide a verified roster of seven named human engine owners. The Round 5 Owner Evidence Request Register §2.1 explicitly says a responding owner must be a named responsible person or formally authorized delegate and must **not** be inferred from a GitHub account. The reviewed tree contains no CODEOWNERS file. The recent 100-commit sample shows the same GitHub author account, but this is not evidence of seven domain-owner identities or authority to attest for them.
4. The project owner's role is decision/acceptance authority; the assistant's role is technical discovery/recommendation; each engine retains domain-semantic authority. These roles must not be collapsed into one another.

**Correction to Round 9 next-action wording:** It is not justified to make identification of seven separate people a prerequisite for the assistant to continue technical work. The handoff already delegates technical discovery and recommendations to the assistant. The project owner need not supply a human roster merely for the assistant to prepare evidence-based technical declarations/recommendations.

**Declaration integrity boundary:** This finding does not create seven actual owner attestations. E1–E7 remain **OWNER-ATTESTED DECLARATIONS NOT RECEIVED (0/7)**. The assistant may prepare seven clearly attributed, evidence-backed technical declaration drafts from approved contracts, source inspection and acceptance definitions; it must not label them as owner-submitted/owner-approved or sign on behalf of an engine owner. Any domain-owner attestation or project-owner ratification must be recorded under its actual author and authority.

**Correct next action:** continue within CS-01 / G3 by preparing and reconciling the seven technical declaration drafts against the existing worksheet, engine audit, acceptance definitions and five compound scenarios. Keep the owner-attestation column separate. Do not ask the project owner to repeat technical research; request a named domain attestation only if a material fact cannot be established from repository evidence or the project owner must explicitly ratify a proposed boundary.

**Five-system route and hold:** unchanged. This remains CS-01 G3 evidence/dependency work; E1–E7 remain domain inputs, not additional shared systems. Document Core and Persistence remain OPEN; Command & History production implementation and Undo/Redo acceptance remain PHASE HOLD. No API/schema, migration, production implementation, test execution, CI/APK, device, PDF or print work is authorized or claimed.


---

## 17. Continuity checkpoint — G3 Round 11: Document Core / Command & History architecture reconciliation (2026-12-01)

The project owner requested expanded external research and repository-source verification before accepting an architectural interpretation that could cause later rework.

### Verified result

The current owner-approved decision DC-ADM-001 makes Document Core the sole coordinator and authority for the final ACCEPTED/REJECTED decision on each document candidate. It does not merge Core with Command & History: the decision explicitly says admission is not command dispatch, history recording, undo or redo.

The Core implementation-precedence decision and final implementation-definition matrix reinforce the same boundary:
- Core: canonical document envelope, Core-owned identity/graph integrity, document-wide invariants, validator coordination, final candidate admission and accepted-state hand-off.
- Command & History: operation/command lifecycle orchestration, ordering/grouping, undo/redo and mutation history.
- E1–E7: domain payload semantics, validation and semantic inverse/replay.
- Persistence: durable commit, revision/CAS, transaction, concurrency, recovery and storage integrity.
- Page Flow and PDF & Print retain their separate layout/output responsibilities.

### Source audit at branch head

Inspected `phase-2-engine-map` at `29311e28fbbdd30e290f4af238e7c57d1f2fc191`, recursive tree 139 entries, and all 19 `lib/**/*.dart` production files. Key findings:
- `ExamHomePage._create` saves a newly constructed document directly through `ExamDatabase.instance.save` (`lib/features/exams/exam_home_page.dart:32-45`).
- Editor mutation/save constructs an `ExamDocument` snapshot and calls the database directly (`lib/features/editor/exam_editor_page.dart:87-107`).
- Embedded editable-project restore and generic PDF import modify editor state and use the editor save route (`exam_editor_page.dart:196-280, 378-425, 560-585`).
- Legacy import directly saves the constructed document (`lib/data/legacy_import_service.dart:177-190`).
- Backup restore reconstructs documents and assets, then directly saves the document (`lib/data/backup_service.dart:58-108`).
- `ExamDatabase.save` accepts raw `ExamDocument` and uses `ConflictAlgorithm.replace` (`lib/data/exam_database.dart:47-50`).

The inspected production source does not demonstrate a shared Core admission boundary or a shared Command & History lifecycle. This is a verified source-level gap, not evidence that the target architecture should allow bypasses. The bounded scan did not prove the absence of all generated/external/runtime paths; later full route closure must remain evidence-based.

### External research and architecture comparison

Primary references reviewed: Microsoft DDD Aggregate Root; Microsoft command/application-layer guidance; ProseMirror Guide; Slate History; Apple UndoManager; Martin Fowler CQRS; Microsoft Azure Event Sourcing; Redux Undo History. Their URLs, findings and limitations are recorded in the Command & History Execution Plan, Round 11.

The research supports separating aggregate/document consistency from application command orchestration and history mechanics. It does not justify transferring every command/history responsibility into Document Core or adopting Event Sourcing by default.

**Recommended interpretation, consistent with existing owner approval:** Document Core is the sole authority for canonical document truth and final admission; Command & History is the shared coordinator for command lifecycle and history; producers and engines may prepare candidate changes but cannot independently promote a candidate to accepted canonical state or bypass Core admission. Persistence commits only the exact admitted candidate.

### Disposition

This is an evidence/research reconciliation, not a new owner decision and not an amendment to DC-ADM-001. No API/schema, migration, code, tests, CI/build/APK, device, PDF or print work was performed or authorized.

**Status unchanged:** Document Core OPEN; Persistence OPEN; G3 IN PROGRESS; BLK-CH-G3-04 OPEN; CS01-L1-004 PARTIAL; Command & History implementation PHASE HOLD; no G4 transition. E1–E7 owner attestations remain NOT RECEIVED (0/7).

**Next action:** continue CS-01/G3 evidence work by preparing the assistant-attributed E1–E7 inverse/replay declaration drafts and completing the mutation-route dependency trace. Do not redesign the approved authority split or begin implementation/Undo/Redo design before the required Core closure, owner acceptance and audit gates.


---

## Continuity checkpoint — G3 Round 12 (2026-12-01)

**Completed:** prepared seven assistant-attributed E1–E7 inverse/replay technical drafts in the G3 worksheet, reconciled against the eight-dimension checklist, Seven-Engine Register and existing acceptance definitions. Added cross-engine compound-boundary recommendations, including shared-asset retention across multiple consumers.

**Integrity boundary:** These are technical recommendations only, not engine-owner declarations or approved contracts. Actual owner attestations remain 0/7. No owner identity or authority was inferred.

**Technical summary:** E1 page-space geometry; E2 logical text source/structure; E3 AST/matrix topology; E4 construction graph/constraints/dependencies; E5 accepted chemistry source/decisions; E6 stable AssetId/byte retention (not consumer semantic inverse); E7 logical question hierarchy/order/marks/content/media. Derived views/fragments are recomputed.

**Next step:** complete mutation-route inventory and reconcile each route with Core admission, Persistence durable commit/reconciliation and E6 asset retention.

**Gate/status:** G3 IN PROGRESS; BLK-CH-G3-04 OPEN; CS01-L1-004 PARTIAL; Document Core OPEN; Persistence OPEN; Command & History implementation PHASE HOLD; no G4. No API/payload design, schema, migration, production code, tests, CI/APK, device, PDF or print work occurred. No owner-attestation count is upgraded.


---

## Continuity checkpoint — G3 Round 13 (2026-12-01)

**Completed:** scanned all 19 production Dart files under lib/ and traced the document mutation and asset/file routes. Recorded new-document creation, editor edits, question/page deletion, page addition, sheet metadata/logo changes, embedded-project PDF restore, generic PDF import, legacy import and backup restore. Distinguished export-only PDF/backup operations from import/restore mutations.

**Key findings:** all observed candidate document routes ultimately use direct ExamDatabase.save or editor _save; the database accepts raw ExamDocument and uses replace-style insertion without an evidenced Core admission receipt/revision check. Editor-local queued saves are not shared command history. Asset files are written before/alongside document saves in several flows, with no established cross-store atomicity/compensation/AssetId retention protocol. ExamDatabase.delete exists, but no production caller was found in the bounded 19-file scan.

**Scope limit:** static inspection of lib/ production Dart files only; no runtime behavior or tests are claimed. No implementation or schema change was made.

**Next step:** use this route inventory to close the G3 cross-system dependency ledger and identify which route families still need authoritative contract/owner decisions. Keep the Core/Persistence/CH gates and implementation hold unchanged.

**Status:** G3 IN PROGRESS; BLK-CH-G3-04 OPEN; CS01-L1-004 PARTIAL; Document Core OPEN; Persistence OPEN; Command & History implementation PHASE HOLD; no G4.


---

## Continuity checkpoint — G3 Round 14 (2026-12-01)

**Completed:** mapped the 13 bounded mutation/output/transient route classes from Round 13 across Document Core, Command & History, Persistence, E6 Assets, Page Flow, PDF & Print and E7 question semantics. Recorded universal Core admission for canonical candidates, CH lifecycle coordination, Persistence durable commit/reconciliation, E6 byte retention, and the separate Page Flow/PDF responsibilities.

**Critical dependencies still unresolved:** Core admission receipt/exact candidate; Persistence revision/commit/reconciliation; E6 AssetId/retention/compensation; E7 identity/inverse; CS-03 page identity/fragment policy; CS-04 PDF import/export snapshot; document-delete lifecycle; multi-document backup restore recovery.

**Next step:** verify the existing owner-request and blocker records against this dependency map, then reconcile which G3 exit conditions are satisfied versus still blocked. Do not invent API/payload/transaction designs or lift implementation hold.

**Status unchanged:** G3 IN PROGRESS; BLK-CH-G3-04 OPEN; CS01-L1-004 PARTIAL; Document Core OPEN; Persistence OPEN; Command & History implementation PHASE HOLD; no G4.


---

## Continuity checkpoint — G3 Round 15 (2026-12-01)

**Live intake recheck:** E1–E7 issues #5–#11 remain open and contain only the integration account's supplemental request; Project Owner #16 contains only the routing request; OER-CH-01 #14 remains open with no comments. No owner/delegate response, named delegate, response window or due date is recorded. Actual E1–E7 declarations remain 0/7 NOT RECEIVED.

**Next step:** continue technical discovery from the Round 14 dependency map without fabricating owner decisions. Keep owner-attestation intake separate and maintain the Core/Persistence/CH implementation gates.

**Status:** G3 IN PROGRESS; BLK-CH-G3-04 OPEN; CS01-L1-004 PARTIAL; Document Core OPEN; Persistence OPEN; Command & History implementation PHASE HOLD; no G4.

 
---

## Continuity checkpoint — G3 Round 16 (2026-12-01)

Live verification of Issues #17–#20 found all four OPEN with zero comments and no recorded response. They cover Persistence commit-indeterminate proof, Core exact-candidate admission receipt, CH post-commit history publication recovery, and Project Owner policy for unavailable History after commit.

The five G3 blockers remain unresolved; E1–E7 owner declarations remain 0/7. The Round 12 assistant-prepared drafts and Rounds 13–14 route/dependency maps do not substitute for owner decisions or contracts.

**Next action:** continue only with evidence-backed blocker adjudication and bounded contract reconciliation; do not invent receipt fields, commit lookup keys, retry/rebase rules, or cross-store compensation. Maintain implementation hold.

**Status:** G3 PARTIAL / IN PROGRESS; BLK-CH-G3-04 OPEN; CS01-L1-004 PARTIAL; Document Core OPEN; Persistence OPEN; Command & History implementation PHASE HOLD; no G4.


---

## Continuity checkpoint — G3 Round 17 (2026-12-01)

**Completed:** reconciled BLK-CH-G3-03 against DC-ADM-001 and DAC-DC-001 v0.1.

**Result:** exact-candidate admission and commit-time binding are binding architectural requirements. The owner-approved DAC v0.1 design baseline elaborates conceptual candidate snapshot, identity, base revision, Core-derived fingerprint, admission receipt and Persistence checks, but is design-only. Concrete canonicalization/fingerprint, receipt capability, revision/CAS transaction, indeterminate-commit proof and production enforcement remain open. Current ExamDatabase.save still accepts raw ExamDocument and replace-writes; no Core receipt/revision verifier is evidenced in the scanned source.

**Disposition:** BLK-CH-G3-03 OPEN at concrete contract/enforcement level; BLK-CH-G3-01/-02/-04/-05 remain open; G3 PARTIAL / IN PROGRESS; CS01-L1-004 PARTIAL; CS01-L1-005 BLOCKED; Document Core/Persistence OPEN; Command & History implementation PHASE HOLD; no G4.

**Next step:** reconcile BLK-CH-G3-01, -02 and -05 against the approved Core/Persistence design baselines, keeping the missing recovery/idempotency decisions explicit. No API/schema, code, tests, migration or implementation is authorized.

---

## Continuity checkpoint — G3 Round 18 (2026-12-01)

**Completed:** reconciled BLK-CH-G3-01, -02 and -05 against DAC-DC-001 v0.1, DC-ADM-001, the Four Shared Systems Implementation-Definition Matrix (including the owner-approved session-only history policy), and live Issues #17–#20.

**Key result:** no-blind-retry after COMMIT_INDETERMINATE, no silent stale overwrite, exact-candidate commit verification and separation of Core admission from Persistence durability are established constraints. A revision conflict requires reload/rebase and fresh Core admission. The approved history policy is session-only; it does not resolve a publication failure after a successful commit in the still-open session.

**Still open:** Persistence's authoritative commit lookup/proof and linearization point; operation identity/idempotency and retry eligibility; domain-aware rebase; CH history publication/deduplication/recovery; and the Project Owner's post-commit session/user policy after technical options are evidenced. Issues #17–#20 remain OPEN without owner answers. E1–E7 owner attestations remain 0/7.

**Disposition:** BLK-CH-G3-01/-02/-05 OPEN / CRITICAL; BLK-CH-G3-03/-04 OPEN; G3 PARTIAL / IN PROGRESS; CS01-L1-004 PARTIAL; CS01-L1-005 BLOCKED; Document Core/Persistence OPEN; Command & History implementation PHASE HOLD; no G4.

**Next action:** focused source-evidence pass on Persistence's actual revision, transaction, commit-result, journal and recovery primitives plus the current write paths, to determine what exists and what is absent within inspected scope. No new mechanism, API/schema, code, migration, tests, CI/APK, device, PDF or print work is authorized.

---

## Continuity checkpoint — G3 Round 19 (2026-12-01)

**Completed:** bounded static scan of all 19 production Dart files under `lib/` for Persistence commit/revision/recovery/idempotency capabilities, plus detailed inspection of database, creation, editor, legacy-import and backup-restore routes and the authored database integration test.

**Finding:** current Persistence is SQLite schema v2 with basic CRUD and one grade-column migration. Raw `save(ExamDocument)` uses replace semantics and exposes no receipt/revision/operation result. No explicit application transaction/batch, CAS, durable operation identity/idempotency ledger, journal/outbox, commit lookup or recovery primitive was found in the inspected production scope. Backup restore writes files before individual document saves without an evidenced compensation path. The authored database test covers CRUD/save-reopen/replace/delete only; it was not run.

**Blocker disposition:** no current production capability resolves BLK-CH-G3-01/-02/-05; all remain OPEN / CRITICAL. BLK-CH-G3-03/-04 remain OPEN; G3 PARTIAL / IN PROGRESS; CS01-L1-004 PARTIAL; CS01-L1-005 BLOCKED; Document Core/Persistence OPEN; Command & History implementation PHASE HOLD; no G4.

**Next action:** reconcile all five G3 blockers against the formal G3 exit conditions and the owner-request register; determine whether any bounded audit item can close independently or whether the critical cross-owner contracts keep G3 blocked. Do not design or implement a substitute recovery mechanism.

---

## Continuity checkpoint — G3 Round 20 (2026-12-01)

**Completed:** reconciled G3's formal exit condition, CS01 L1 dispositions, all five blockers, nine overall closure conditions, and current GitHub owner-evidence intake.

**Finding:** G2 is closed only for L1 ownership/architecture. CS01-L1-001/-003 are defined at minimum architecture level; -002 is partial/blocked; -004 is partial/blocked; -005 is blocked. The G3 exit condition fails because unresolved commit/history/retry ambiguity still affects state integrity and implementation sequencing. G6 is not ready.

**Live intake:** #5–#11 open/unassigned with assistant-authored supplemental requests only; #14 open with no comments; #16 open with assistant-authored routing request only; #17–#20 open with no comments. No owner declarations, named delegates, assignees, due dates or accepted resolutions. E1–E7 remains 0/7.

**Administrative note:** frozen Core OER Round 8 says PREPARED — NOT ISSUED for all 13 requests, while current live issue artifacts exist for #5–#11, #14 and #16. Retain as a traceability mismatch only; do not reopen the completed Core audit-definition sequence.

**Disposition:** G3 PARTIAL / IN PROGRESS; BLK-CH-G3-01/-02/-05 OPEN / CRITICAL; BLK-CH-G3-03/-04 OPEN; CS01-L1-004 PARTIAL; CS01-L1-005 BLOCKED; Document Core/Persistence OPEN; Command & History PHASE HOLD; no G4/G6.

**Next action:** continue bounded engine inverse/replay acceptance crosswalk work independent of shared command payload and commit-recovery design; recheck owner intake when new evidence appears. No further owner requests or implementation mechanisms are authorized by this round.

---

## Continuity checkpoint — G3 Round 21 (2026-12-01)

**Completed:** scanned 21 repository Dart test-source files (20 under `test/` plus the E5 renderer PoC test) for Undo/Redo/History/inverse/replay and related persistence-recovery assertions.

**Finding:** no authored Undo/Redo/History/replay test source was found. The only inverse references are E1 coordinate/viewport transform tests, not semantic document Undo. Specification anchors exist at different strengths (notably E5 and E7-L2-T12), but they are not executable test evidence.

**Disposition:** test authoring/execution status remains NOT EVIDENCED / NOT RUN. CS01-L1-004 PARTIAL; BLK-CH-G3-04 OPEN; G3 PARTIAL / IN PROGRESS; no G4. No owner attestation or requirement status is upgraded.

**Next action:** final G3 evidence-ledger reconciliation for CS01-L1-001…005 across approved architecture/policy, specified acceptance, authored tests, executed evidence and owner attestation. If critical blockers remain, keep G3 explicitly blocked and stop unbounded discovery.

---

## Continuity checkpoint — G3 Round 22 (2026-12-01)

**Completed:** final CS01-L1-001…005 evidence-ledger reconciliation across approved architecture/policy, specification, assistant-prepared recommendations, authored test source, executed evidence and owner attestation.

**Result:** L1-001/-003 defined at minimum G2 architecture level; L1-002 partial/blocked; L1-004 partial/blocked; L1-005 blocked. No authored Undo/Redo/History/replay test source was found in the 21-file scan; no relevant test was executed; E1–E7 owner declarations remain 0/7.

**Gate decision:** G3 exit NOT MET. BLK-CH-G3-01/-02/-05 remain OPEN / CRITICAL; -03/-04 remain OPEN. G2 remains closed for L1 ownership/architecture only. G4/G6 not started; Document Core/Persistence OPEN; Command & History PHASE HOLD.

**Bounded stop:** general source discovery is paused because no further source-only search can create missing owner decisions, exact durable commit proof, History publication recovery or engine attestations. Resume only when new authoritative evidence arrives, using a focused delta review. This is not G3 closure.


## Independent receiving-review checkpoint — 2026-12-01 (G3 Round 23)

The receiving assistant independently resolved the branch baseline and performed a bounded source/issue recheck. Current branch HEAD at inspection: `c260564bf678a67dc4ae50603f79ebbd32a1016b` on `phase-2-engine-map`. Current controlling document blobs: plan `b3679223ab00ede324ca6bbe229216c3b2891a26`, shared-systems register `3fa241e8473e479515fbd76bbe06c60a6001af6b`, this handoff `5211897dad6f9157852b8ad036f045d1bc952366`.

**Corrections to intake interpretation:** the initial CS01 Unverified requirement statuses are not a contradiction with later architecture-level “defined/partial/blocked” dispositions; the plan expressly separates these status axes. The initial DEC-CS-001 Open queue entry is superseded by the later Round 5 owner-approved session-history policy and Round 6 synchronization. The receiving assistant withdraws its preliminary claims that these are confirmed inconsistencies. No gate or formal requirement status changes.

**Independent spot-check:** repository tree count is 139 entries, including 19 `lib/` Dart files and 21 Dart test sources (20 under `test/` plus the E5 renderer PoC test). Selected current source confirms replace-style SQLite save; backup restore writes asset files before document save; ExamPage has no visible page-ID field in the inspected model; and PDF export builds raster page images from RepaintBoundary captures while attaching editable project data. These are bounded source findings, not runtime or executed-test proof. No test was run and no PDF/print artifact or physical print was validated.

**Live status:** E1–E7 owner declarations remain 0/7; issues #5–#11 are open with assistant/integration-authored supplemental requests only. Issues #17–#20 remain open with no comments. All five G3 blockers remain open; G3 exit is not met; G4/G6 not started; Command & History remains PHASE HOLD. The five-system dependency map remains an open hypothesis register, not a proven complete map.

**Next action:** do not repeat broad Command & History source discovery. Resume only on new authoritative evidence with a focused blocker delta review. Keep the broader five-system completeness assessment open and include page identity, file/DB recovery, accepted output snapshot, and raster-versus-semantic PDF boundaries. No implementation, schema/API, migration, test execution, CI/APK, device, PDF or print work was performed or authorized.


## Independent five-system map review — Round 24 (2026-12-01)

**Review baseline:** the review began from 9837cecab9f286a419cafd66ad7d9b4b2a93e8bf. The branch's actual standalone four-system definition is docs/architecture/PHASE-2_REMAINING_FOUR_SYSTEMS_INDEPENDENT_COMPREHENSIVE_DEFINITION.md. The prior handoff pointer used a different, nonexistent filename; that navigation error is corrected in this update.

**Result:** the five-system scope/ownership map is sufficient for planning, but the edge-level integration/dependency map is PARTIAL — NOT CLOSED. The four active systems have 16 defined work packages; Document Core has eight. E1–E7 boundaries are recorded across the Core and engine registers, but not yet reconciled into one applicable-edge ledger.

**Critical remaining edges:** Core/Command & History/Persistence commit and recovery; engine-specific E1–E7 inverse/replay declarations (0/7); E1–E7 measurement and fragmentation with Page Flow; accepted snapshot and semantic/vector/raster output contracts with PDF & Print; Persistence/E6 asset staging and cross-store recovery.

**Status unchanged:** all four active shared systems remain OPEN; Document Core remains technically OPEN (L1/L2 NOT MET); Command & History remains PHASE HOLD; G3 blockers remain open; no owner attestation count or formal requirement status is upgraded. No implementation, schema/API, migration, test, CI/APK, device, PDF or print work was performed or authorized.

**Next action:** create the consolidated edge-level integration ledger using existing source records and only applicable interfaces. Avoid repeating broad Command & History discovery.


## Consolidated integration edge ledger — Round 25 (2026-12-01)

**New controlling artifact:** `docs/architecture/PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md`.

The first consolidated pass now records applicable edges between the five shared systems and E1–E7, distinguishes direct/mediated/conditional relationships, defines ownership/data/revision/failure/acceptance obligations, and maps the shared-system dependency spine. Coverage includes seven Core edges, seven Command & History edges, one direct conditional Persistence↔E6 cross-store edge, seven Page Flow edges, seven PDF & Print edges, and nine shared-system spine edges. The other engine-to-Persistence payload relationships are explicitly mediated through Core's accepted candidate, not direct database interfaces. E6↔Page Flow remains conditional/provisional.

**Status:** edge inventory first pass complete; contract maturity PARTIAL; production integration remains unverified beyond bounded Round 23 source observations. No formal status, owner decision, gate, blocker or implementation hold changed. Command & History remains PHASE HOLD; G3 blockers remain open; engine inverse/replay declarations remain 0/7 in the latest recorded intake. No code/schema/API/migration/test/CI/device/PDF/print work was performed or authorized.

**Next action:** focused reconciliation of Core↔Command & History↔Persistence and E6 side-effect recovery, followed by E1–E7 owner declarations for Page Flow and PDF & Print. Reuse the edge ledger; do not restart broad discovery.

---

## Focused contract reconciliation checkpoint — Round 26 (2026-12-01)
The focused review of Document Core ↔ Command & History ↔ Persistence and E6 side effects is recorded in the shared-system edge ledger and Command & History execution plan.

**Current branch HEAD before this documentation update:** `b52b4eb88012fcf678079ff248e6c862fa402450`.

**Preserved owner-approved design baseline:** RFC 8785 canonical JSON + SHA-256 candidate fingerprint; Persistence-owned `(generationId, sequence)` revision; Core-derived validator applicability; opaque/single-use exact-candidate receipt; E6 stage/verify/promote and compensation direction. Design approval is not implementation evidence.

**New reconciliation:** distinguish logical Operation/Request ID, immutable Candidate ID, canonical content fingerprint and durable DocumentRevision. Require commit-boundary receipt/fingerprint/revision verification; no blind retry after COMMIT_INDETERMINATE; fresh admission after changed/rebased candidate; idempotent post-commit History publication without re-running the document mutation; post-commit revision-bound engine notifications; and protection of E6 bytes until commit, references and History retention are reconciled. The proposed details are recorded as recommendations, not owner decisions.

**Open decisions:** operation-ID issuance/uniqueness and retry identity; user-visible/session behavior when commit is durable but History publication remains unavailable; concrete E6/Persistence transaction boundary and compensation. No blocker or gate is closed.

**Status:** G3 PARTIAL / IN PROGRESS — BLOCKED; BLK-CH-G3-01/-02/-05 OPEN / CRITICAL; -03/-04 OPEN; Command & History PHASE HOLD; Document Core/Persistence OPEN; E1–E7 inverse/replay declarations 0/7; G4/G6 not started. No API/schema/migration/code/test/CI/APK/device/PDF/print work was authorized or performed.

**Resume rule:** wait for the minimum owner dispositions or materially new authoritative evidence, then perform one focused delta review. Do not repeat broad source discovery or create duplicate owner requests.

---

## Owner decision recorded — identity separation (2026-12-01)
**Approved by project owner:** Keep four identities separate: Operation/Request ID (logical operation), Candidate ID (immutable candidate snapshot/admission attempt), content fingerprint (exact canonical content), and DocumentRevision (durable state owned by Persistence). This is a design decision only; it does not freeze API/payload/schema or authorize implementation. ID formats, generation/uniqueness and detailed retry matrix remain open.

---

## Owner-approved decision — post-commit History publication failure (2026-12-01)

**Decision:** A successful durable Persistence commit remains successful even if Command & History cannot publish the matching History entry. Never roll back that commit or re-execute its document mutation. Record the History-publication obligation durably and atomically with the revision (intended same SQLite transaction); keep it pending on failure; retry publication idempotently; and recover it after application restart. While History is pending, permit reads but suspend new document mutations and Undo/Redo. Tell the user the document is saved while History/Undo-Redo completion is pending.

**What this resolves:** the Project Owner's policy decision for BLK-CH-G3-02. **What remains open:** concrete durable-intent/outbox representation, commit atomicity implementation, publication deduplication, restart recovery, fault-injection and executable acceptance proof. The technical blocker remains OPEN; G3 remains blocked and Command & History remains PHASE HOLD. No API/schema freeze, implementation, migration, tests, or gate transition is authorized.

**Next work:** define the executable technical contract for the durable publication obligation and recovery path, constrained by this approved policy; do not re-open the already-decided user-visible policy.
