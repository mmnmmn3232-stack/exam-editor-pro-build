# Phase 2 — Final Closure Review

**Review date:** 2026-11-19  
**Repository:** `Xhdkxnnd/exam-editor-pro`  
**Review branch:** `phase-2-engine-map`  
**Reviewed baseline:** `b5f9c2856d9101a3ccc06fae44c9641dbaa47ece` (engineering decision update follows in the commit history)  
**Decision:** **NOT CLOSED — Phase 2 remains open; Phase 3 must not start.**

## 1. Purpose and evidence boundary

This document consolidates the current repository state, research artifacts, source inspections, authored tests, available CI evidence, accepted constraints, and unresolved gates. It is a closure review, not an implementation authorization.

Evidence labels used below:
- **Verified source/repository fact:** directly read from the reviewed branch or GitHub metadata.
- **Executed CI evidence:** a GitHub Actions step reports a completed result.
- **Authored only:** a test, matrix, or acceptance criterion exists but has no recorded execution result.
- **Open/deferred/blocked:** no final engineering approval is claimed.

No Android handset, physical printer, or visual PDF comparison was available to this review. Do not infer those results from a successful build or unit test.

## 2. Git state and scope protection

- Reviewed code baseline: `b5f9c2856d9101a3ccc06fae44c9641dbaa47ece`.
- P1/P2 engineering decision record: `4ea7cd18695892938cd1d40ee182f591c6a8bd59`.
- The closure register is being updated on the same work branch after that decision record.
- `main` remains at `584393bc48ee25e2b31fd08186d62026211382ad`.
- No merge, rebase, force-push, or write to `main` was performed.
- The phase branch is not protected according to the branch metadata; this governance risk remains unchanged.

## 3. Latest CI evidence

Workflow: `.github/workflows/flutter-ci.yml`  
Run: [Flutter CI run 44596222981](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/44596222981)  
Head: `b6d6ae0bd46113bff509e751172c8148d2d581a8`

The CI run for the preceding code commit `b6d6ae0bd46113bff509e751172c8148d2d581a8` completed successfully:
- Checkout and Flutter setup: success
- Android platform scaffold and compile SDK configuration: success
- App display-name configuration: success
- `flutter pub get`: success
- `flutter analyze --no-fatal-infos`: success
- `flutter test`: success
- `flutter build apk --release`: success
- APK artifact upload: success

Run: [Flutter CI run 44596222981](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/44596222981). Uploaded artifact: `professional-exam-editor-apk`, 31,391,446 bytes, SHA-256 digest `a475185c88b463841c5e398f37fa24e4f813dec1b4d8e08ec4f827cd21f73da1`. The artifact is available from the run's Artifacts section and expires 2027-02-17.

A later CI run for baseline commit `b5f9c2856d9101a3ccc06fae44c9641dbaa47ece` also completed successfully (run 44597399363). The P1/P2 decision documentation triggered a separate run; the newest closure-register update must be checked independently. CI success does not establish device interaction, physical print fidelity, or closure of the remaining cross-engine contracts below.

## 4. Engine and shared-system disposition

The architecture scope remains seven distinct engines plus the critical shared PDF & Print system. Page & Canvas and Geometry remain separate owners.

| Area | Current evidence / disposition | Closure status |
|---|---|---|
| Page & Canvas | Research and test sources cover transforms, viewport, gestures, selection, resize and snapping. Some interaction paths remain prototype-only; performance and device evidence are absent. | Open |
| Text | Native Flutter text is the baseline research direction; Quill remains a challenger only. RTL PoC test source exists and CI passed, but persisted paragraph direction/runs/font metrics and PDF parity are not established. | Open |
| Mathematics & Matrix | Candidate research and renderer corpus exist. No final package/renderer approval or full runtime/device evidence is recorded. | Open |
| Geometry | Source audit and product-owned intersection matrix exist. geometry_kit is not approved as correctness authority; Ramanujan is excluded from current dependency consideration pending verifiable source provenance. | Open |
| Chemistry | Candidate and notation research exists; offline/edit/export PoC and runtime evidence remain outstanding. | Open |
| Assets | ID-based lifecycle direction and PoC tests exist. Gallery, backup/restore, atomicity, portability and reference-cleanup device scenarios remain gates. | Open |
| Exam & Question | Typed model and fixture tests exist. Final ownership, page-flow, numbering/marks and migration contracts still require approval. | Open |
| PDF & Print | Current visual export is a raster capture of the editor page embedded into a fixed A4 PDF, with a separate editable project payload. It is not yet an independent canonical vector/text renderer. | Blocked for final approval |

## 5. Geometry dependency decision

### geometry_kit

Source and corresponding upstream tests were inspected; they were not executed in this review. Findings recorded in the Geometry research include fixed absolute tolerances and exact comparisons in topology-sensitive methods, tangent-intersection inconsistencies, and insufficiently guarded degenerate-input paths. The inspected upstream repository manifest has a Dart SDK floor of 3.5.0, while this application declares `>=3.4.0 <4.0.0`. The package is not a declared dependency in this application's `pubspec.yaml`.

**Decision:** do not adopt geometry_kit as the product's Geometry Engine or correctness authority. A later controlled PoC may evaluate isolated low-risk utilities behind product-owned validation and regression tests. No dependency addition is authorized.

### Ramanujan

The linked source repository returned 404 during the documented source-provenance check; independent inspection of its source, tests and CI was therefore unavailable.

**Decision:** exclude Ramanujan from current dependency approval. Reconsider only if a verifiable source repository or matching source archive and release provenance become available.

### Product-owned geometry evidence

`PHASE-2_GEOMETRY_INTERSECTION_TEST_MATRIX.md` specifies segment, circle, ray, polygon, ellipse/arc, degeneracy, metamorphic and numerical cases. The matrix explicitly marks these cases as authored and not executed. It is a specification, not a passing test report.

## 6. Cross-engine contract decision register

The source-backed contract review is authoritative for the following disposition:

| ID | Topic | Decision at this review | Required next evidence |
|---|---|---|---|
| P1 | Page origin and axes | **DECIDED: top-left origin, +X right, +Y down.** Independent of viewport, device density and RTL. | Implement shared adapters and executable page↔viewport, hit-test, RTL and reflection tests. |
| P2 | Canonical page unit | **DECIDED FOR NEW VERSIONED SCHEMA: PDF points. SCHEMA V1 FROZEN:** preserve existing values/interpretation unchanged. | Implement explicit v2 unit metadata/serializer/renderer; no automatic v1 migration. Migration requires source-aware copy and visual/MediaBox tests. |
| P3 | Legacy preservation | **APPROVED AS A NON-DESTRUCTIVE INVARIANT ONLY**. Never silently reinterpret or rescale existing values. | Expand fixture coverage and define a versioned, explicit migration separately. |
| P4 | Mathematical angle frame | **OPEN**. No persisted typed geometry currently fixes the convention. | Define Y-up/Y-down adapter, signed-angle and reflection behavior; test invariants. |
| P5 | Arc serialization frame | **DEFERRED**. Current document schema has no typed arc payload. | Decide with typed geometry schema; serialize frame and angle unit explicitly. |
| P6 | Precision and rounding | **OPEN**. Doubles are a representation, not a numeric policy. | Define finite/range validation, calculation precision, serialization bound and PDF conversion error. |
| P7 | Text metrics and direction | **OPEN**. RTL PoC does not establish a persisted text contract or PDF parity. | Define paragraph direction, text runs, font resolution and line metrics; run shared preview/PDF corpus. |
| P8 | PDF page mapping | **BLOCKED** by current raster/fixed-A4 export design for final approval. | Independent document renderer, page-specific MediaBox, vector/text/font/extraction and print evidence. |

Important legacy facts:
- `ExamPage` defaults to 595 × 842 and stores dimensions as doubles.
- `ExamElement` stores x/y/width/height as doubles without an explicit unit or coordinate-frame identifier.
- `ExamDocument` schema version defaults to 1 and stores document data as JSON.
- Generic PDF import normalizes extracted text geometry into the legacy 595 × 842 frame.
- Existing export captures the rendered page as PNG and places it on a fixed A4 PDF page; the editable JSON attachment is a separate recovery channel.

Do not change the legacy coordinate interpretation or migrate existing files until P1/P2/P3/P6 and PDF compatibility are resolved with evidence.

## 7. Tests: authored versus executed

### Executed in GitHub Actions for reviewed head

- Dependency resolution: passed.
- Static analysis: passed.
- Flutter test suite: passed.

These are exact CI step conclusions for run 44596222981. The release APK build and artifact upload completed successfully in that run.

### Authored and included in the Flutter test suite

The branch contains PoC tests for:
- Assets registry/lifecycle.
- Canvas gesture, transform, viewport, resize, selection/resize and snap movement.
- Geometry primitives.
- Math renderer.
- Question model.
- RTL text.
- Exam database and legacy document fixtures.
- PDF export integration.

The full Flutter suite passing means these test assertions passed in CI. It does **not** turn prototype tests into production implementation, nor does it establish untested acceptance requirements such as real Android gallery flows, print output, visual RTL/PDF parity, performance or multi-device behavior.

### Still required / not evidenced

- Android device interaction and gallery replacement flow.
- Actual preview-to-PDF visual comparison for Arabic, mixed bidi, math, fonts and image placement.
- PDF page-box/MediaBox verification across A4, custom, imported and landscape pages.
- Physical 100% scale print checks for dimensions, clipping and margins.
- Geometry fuzz/property/metamorphic tests beyond the current authored matrix.
- Camera/gesture behavior across devices, zoom levels and multi-page documents.
- Backup/restore, offline recovery, asset portability and failure atomicity.
- APK build completion, artifact upload and install/launch smoke test.

## 8. User-confirmed exam template requirements

`docs/requirements/EXAM_TEMPLATE_LAYOUT_REQUIREMENTS.md` records requirements, not implementation evidence:
- Use `assets/images/official_exam_template_v2.png` as the authoritative template; do not redesign or approximate its layout.
- Keep the logo in its designated position and permit replacement from the Android gallery.
- Show Arabic `اسم الطالب` on the right and English `Student Name` on the left, with no in-app student-name entry field.
- Cyan vertical side panels must have rounded corners and sit flush with the adjacent content edges.
- Verify text and layout in preview, exported PDF and physical print.
- Exact field measurements still need to be derived from the image asset.

This requirement commit does not mean the template work has been implemented or accepted.

## 9. Remaining Phase 2 closure gates

Phase 2 may be reconsidered for closure only after all of the following are either approved with evidence or explicitly deferred with owner, rationale and a safe implementation boundary:

1. Final responsibility and mutation boundaries for all seven engines and PDF & Print.
2. P1–P8 register updated with signed/recorded approvals, deferrals and owners.
3. Document Core schema, stable IDs, command/history, persistence, backup/restore, offline recovery and migration strategy.
4. Technology/dependency decisions with SDK compatibility, versions, licenses, transitive dependencies, APK/performance cost and reversibility.
5. Geometry numerical policy and product-owned regression matrix.
6. Arabic RTL, mixed-script, font, math and chemistry corpora with execution evidence.
7. PDF renderer plan and proof that output is independent of editor viewport; print acceptance criteria.
8. Assets lifecycle and legacy document migration evidence.
9. Performance, memory, APK and failure-recovery risks.
10. Final implementation order, dependency graph and acceptance criteria.
11. Final CI result for release APK build and artifact upload, followed by install/launch smoke test.
12. A reviewed Phase 2 closure decision. Phase 3 remains prohibited until this gate is explicitly met.

## 10. Final review decision

**Phase 2 is NOT CLOSED.** Research has advanced and the CI analyzer/tests pass for the reviewed head, but multiple architecture contracts remain open and PDF/print/device evidence is incomplete. P1 is decided as a page-local top-left/+X-right/+Y-down contract. P2 is decided as PDF points for an explicitly versioned future schema, while schema v1 is frozen and must preserve existing values. P3 remains a mandatory preservation invariant; P5 is deferred; P8 remains blocked; P4, P6 and P7 remain open.

These decisions do not authorize production implementation or schema migration by themselves. No dependency adoption, merge, or Phase 3 work is authorized by this document. Keep `main` unchanged. Revisit this review after the outstanding evidence and approvals are recorded.

---
**Evidence snapshot:** GitHub branch/commit/tree metadata, branch-vs-main comparison, source documents and tests at `b6d6ae0bd46113bff509e751172c8148d2d581a8`, successful CI run 44596222981 and its uploaded APK artifact. This review document is committed as `9612765aeb2b88c8f0c4fb9ed24526cddf7d0746`; CI run 44597314731 for that documentation commit was in progress at the final verification snapshot.


## 11. Engineering decision update — P1/P2 (2026-11-19)

The detailed normative decision record is in [PHASE-2_COORDINATE_UNIT_ANGLE_CONTRACT_REVIEW.md](PHASE-2_COORDINATE_UNIT_ANGLE_CONTRACT_REVIEW.md), section 15.

- **P1 decided:** page-local origin at top-left; +X right; +Y down. Camera/viewport/device transforms remain transient. RTL never mirrors page geometry. A Y-up mathematical engine must use an explicit reflection adapter.
- **P2 decided for future schema:** canonical page geometry uses PDF points (72 pt/in), with physical presets sourced from exact millimeters. Flutter logical-pixel rendering uses an explicit 4/3 conversion before camera scale.
- **Schema v1 frozen:** preserve all legacy dimensions, positions, sizes, font-size values and imported-PDF normalization exactly. Never relabel v1 values as PDF points or silently scale them.
- **No automatic migration:** future migration must be profile-aware, create a v2 copy/revision, retain the original payload, and refuse to guess when source physical dimensions are unknown.
- These are architecture decisions, not proof that adapters, schema v2, PDF renderer, migration, or acceptance tests have been implemented. P6 precision/tolerance details and P8 PDF/print validation remain open gates.

## 12. Updated CI snapshot

The CI run for baseline commit `b5f9c2856d9101a3ccc06fae44c9641dbaa47ece` completed successfully: [run 44597399363](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/44597399363). It does not validate the new documentation decision commit created after that baseline. The decision-document commit must receive its own CI result; do not infer it from the preceding successful run.



## 13. Ten-step review ledger and latest evidence update (2026-11-19)

This ledger refers to the original ten-step Phase 2 review sequence. It is not the twelve-item Phase 2 closure-gate list in section 9. A step is marked complete when its assigned research/review activity is complete; this does not imply that every production implementation or acceptance gate in that area has passed.

| Original step | Review activity | Status | Evidence / boundary |
|---|---|---|---|
| 1 | Understand the project handoff and scope | **COMPLETE** | Handoff and Phase 2 scope reviewed; Phase 3 remains prohibited until closure. |
| 2 | Verify repository, working branch and protected scope | **COMPLETE** | Work branch and `main` heads checked; no write or merge to `main`. |
| 3 | Initial geometry_kit investigation | **COMPLETE** | Candidate/source review initiated and risks recorded; no adoption. |
| 4 | Initial Ramanujan verification | **COMPLETE** | Published package metadata and source-provenance concerns recorded. |
| 5 | Review Canvas, PDF and Text research/contracts | **COMPLETE** | Cross-engine source review recorded; PDF raster/fixed-A4 and RTL parity limitations identified. |
| 6 | Update and consolidate research documentation | **COMPLETE** | Research, contract, matrix and closure documents are present on the work branch. |
| 7 | Audit remaining geometry_kit source files and upstream tests | **COMPLETE — STATIC REVIEW ONLY** | Expanded source/test inspection recorded; upstream tests were not executed; geometry_kit is not approved as correctness authority. |
| 8 | Final Ramanujan disposition | **COMPLETE — EXCLUDED** | Source repository returned 404 on recheck; excluded from current dependency shortlist pending verifiable provenance. |
| 9 | Review shared contracts across engines | **COMPLETE AS A REVIEW** | P1/P2 are decided at architecture level; P3 is a preservation invariant; P4/P6/P7 remain open, P5 deferred, P8 blocked. These open dispositions are findings, not unfinished review work. |
| 10 | Final evidence review and Phase 2 closure decision | **IN PROGRESS — NOT CLOSED** | Documentation consistency and latest CI evidence are being reconciled. Device/install, print/PDF fidelity and several cross-engine acceptance gates remain unproven. |

### Latest Git and CI evidence

- Verified work branch head at review start: `625ceeb78952cef8b90952545eeaca07bf1cd307`.
- Verified `main` head: `584393bc48ee25e2b31fd08186d62026211382ad`; no change to `main` was made.
- Latest workflow run checked: [Flutter CI run 44598984414](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/44598984414), for work-branch head `625ceeb78952cef8b90952545eeaca07bf1cd307`.
- Dependency resolution, analysis and Flutter tests passed; the log reports **89 tests passed**.
- Release APK build failed while Android SDK Manager was downloading NDK `28.2.13676358`, with `Premature EOF`; the APK upload step was skipped. This is an environment/download failure in the observed log, not evidence that the APK build succeeded.
- The earlier successful APK artifact in run `44596222981` is historical evidence for an earlier code commit only. It does not supersede the failed build for the latest reviewed head.
- No APK artifact was produced by run `44598984414`; no install/launch smoke test on a physical Android device is evidenced here.

### Step 10 remaining closure blockers

1. **CI release build/artifact gate: PASSED for commit `91af349445c7f8912650d41ceaba52b4d400ad8d` in run `44600789278`** (see evidence update below).
2. Perform Android install/launch and core interaction smoke tests; CI compilation alone is insufficient.
3. Execute the product-owned geometry edge/property tests and the required coordinate/reflection acceptance tests; existing authored matrices are not passing evidence.
4. Define and test the remaining P4 and P6 contracts; keep P5 deferred until typed arc serialization exists.
5. Complete the persisted Arabic/mixed-script text contract and preview/PDF comparison for P7.
6. Replace or separately validate the current fixed-A4 raster export before claiming P8; verify page boxes, fonts, text/image fidelity and physical 100% print.
7. Complete the remaining Document Core, Assets, backup/restore, failure-recovery, performance and implementation-order gates in section 9, or explicitly defer each with owner, rationale and a safe boundary.
8. Reconcile the final evidence and record an explicit reviewed closure decision. Until then, Phase 2 remains open and Phase 3 must not start.

**Current decision:** Steps 1–9 are complete as review activities. Step 10 is active and cannot yet be closed. This ledger does not claim that the application implementation is 90% complete or that the Phase 2 closure gates have passed.


## 14. CI evidence update — release APK artifact produced (2026-11-19)

This update supersedes the earlier statement that the latest APK build was blocked by the NDK download failure.

- Workflow run: [Flutter CI run 44600789278](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/44600789278)
- Branch/head: `phase-2-engine-map` / `91af349445c7f8912650d41ceaba52b4d400ad8d`
- Overall workflow conclusion: **success**.
- Dependency resolution, static analysis, Flutter tests, release APK build, and artifact upload: **success**.
- Artifact: `professional-exam-editor-apk`, 31,391,428 bytes.
- SHA-256: `dbe1c78fd2087818ede9311ee2e50b5c1b09f4103c01e33abf9a7dd52a6dd019`.
- Artifact ID: `14568641083`; available and not expired at review time (expires 2027-02-17).

**Updated gate disposition:** the CI release-build and artifact-upload gate is passed for this exact commit. This does not prove that the APK was installed or launched on a physical Android device. The Android install/launch and core interaction smoke test remain open, as do the geometry matrix, cross-engine, PDF/print, Assets, recovery, and performance gates. Phase 2 remains **NOT CLOSED**; Phase 3 remains prohibited.


---

## 15. Repository inventory closure and refreshed Phase 2 checkpoint (2026-11-20)

The prerequisite repository inventory has been closed as a read-only snapshot in main's `PROJECT_AUDIT_REGISTER.md`, Section 16. This does not close Phase 2 or authorize Phase 3.

### Current branch and requirements authority

- Current Phase 2 research branch head: `7b0be7bc406f83fd877bd1ae4941263f48fb625c`.
- Compared with main's inventory snapshot head `6a8120a04f243e2c0058fd4be2f00b481693534b`: 167 ahead / 31 behind. Do not merge the branch wholesale.
- The branch-local `docs/requirements/REQUIREMENTS_SPEC.md` is version 1.1. The approved current authority is `REQUIREMENTS_SPEC_v1.2.md` on main (blob `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e`). New engineering work must use v1.2; the branch v1.1 copy is historical.
- The v1.2 additions relevant to Phase 2 include REQ-UI-003, REQ-DATA-006, REQ-PAGE-006, REQ-TEXT-006 (Arabic kashida), the detailed 9×3 grade-grid behavior, and REQ-LAYOUT-013 template protection. Issue #22 grading-input implementation remains deferred to its specified later build.

### Fresh CI evidence

For exact branch head `7b0be7bc406f83fd877bd1ae4941263f48fb625c`, GitHub Actions run `44625494862` completed **successfully**. The recorded job steps include dependency resolution, Analyze, Test, Build APK and Upload APK, all successful. Uploaded artifact:
- Name: `professional-exam-editor-apk`
- Artifact ID: `14579586553`
- Size: 31,393,195 bytes
- Expiry: 2027-02-17

This is stronger than a test-only pass, but remains CI evidence for the research branch only. It is not a physical Android install/launch test, PDF inspection, print verification, or approval to merge.

### Refreshed engine disposition

The seven engines and PDF & Print remain open. P1 is decided (top-left origin, +X right, +Y down). P2 is decided for a future explicitly versioned schema using PDF points; schema v1 remains frozen and no automatic migration is permitted. P3 remains a non-destructive preservation invariant. P4 and P6 remain open, P5 deferred, P7 open, and P8 blocked by the raster/fixed-A4 export.

The ten-step review ledger remains: steps 1–9 complete as review activities; step 10 in progress. The twelve closure gates in Section 9 remain the actual Phase 2 closure requirements.

### Next Phase 2 task — Text Engine v1.2 alignment

The current Text PoC tests Arabic RTL wrapping, styled spans and basic TextField input, but it does not prove persisted paragraph direction, mixed-direction runs, kashida, IME/cursor behavior on physical Android, or PDF shaping parity. Main's schema-v1 `ExamElement` stores content/fontSize/bold/italic/textAlignment but no text runs, font family, paragraph direction or line metrics; `ExamDocument.examLanguage` is exam-wide only. The current PDF path rasterizes the editor widget.

Complete the Text Engine contract/corpus and renderer comparison before package adoption or production schema changes. The detailed task is in the updated `PHASE-2_TEXT_ENGINE_RESEARCH.md`. No production implementation is approved by this checkpoint.

**Decision:** Phase 2 remains **NOT CLOSED**; Phase 3 remains **NOT STARTED / DEFERRED**.


## Additional mandatory pre-public-release gate — Remote Release & Update Control (2026-11-24)

The owner has approved a permanent invariant: no version of Exam Editor Pro may be publicly distributed without a reliable, tested owner-controlled remote release/update mechanism.

Add this as a Phase 2 shared-system deliverable and a hard gate before the first public APK. Minimum acceptance:
- Stable owner-controlled HTTPS version-policy endpoint.
- Server-managed latest version, minimum supported version, mandatory/optional mode, release message, APK URI and trusted digest.
- Mandatory blocking screen and optional deferral behavior.
- In-app APK download with progress and retry/error handling.
- Artifact digest plus package identity and signing-certificate verification before Android installer handoff.
- Android's official installer is used; silent installation or bypassing user consent is not promised.
- Stable applicationId/package name, same signing identity, versionCode increment, and securely backed-up signing key.
- Tests for offline, timeout, invalid policy, failed/cancelled download, digest mismatch, installer cancellation, and preservation of local exam data.
- Owner can operate the policy through provider consoles/restricted server-side controls before the dashboard exists; no administrative secret is embedded in the APK.

This is not the full License Center. No subscriptions or activation-code requirement apply during the free pilot. The full dashboard is Phase 3 work built during the pilot.


## Owner-approved Phase 2 scope amendment — 2026-11-24

The project owner formally approved the Phase 2 roadmap as the binding execution baseline. Phase 2 must deliver the **minimum real E1 Page & Canvas implementation**, integrated and accepted against the minimum E1 criteria in `PHASE-2_ROADMAP_PROGRESS_AUDIT.md`. E1 is not research-only in Phase 2, but this minimum does not constitute full E1 completion.

E2 Text, E3 Mathematics & Matrix, E4 Geometry, E5 Chemistry, E6 Assets, and E7 Exam & Question remain limited in Phase 2 to their specified research, contracts, architectural preparation, bounded PoCs, and evidence. Their **full production implementations are assigned to Phase 3**. PDF & Print and shared systems retain their explicitly stated Phase 2 research/contract/integration responsibilities. The minimum Remote Release & Update Gate remains a separate Phase 2 release prerequisite.

The approved roadmap is not to be departed from, reordered, expanded, or re-scoped without the owner's explicit prior authorization. A newly discovered issue may be documented as a proposed change, but the approved baseline remains in force unless and until the owner approves that change. This approval changes scope and governance only; it does not mark E1, any other engine, any test, or Phase 2 as complete.

 
## Document Admission Contract proposal — status note (2026-11-30)

The proposed technical design companion [DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md](DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md), DAC-DC-001 v0.1, has been added for owner review. It elaborates approved architectural decision DC-ADM-001 but does not replace it or approve implementation. It specifies candidate/validator/receipt/Persistence responsibilities, rejection and blocked outcomes, exact-snapshot binding, concurrency obligations, four producer flows, and 26 proposed test/evidence obligations.

Static source review recorded direct save calls in the inspected editor, Legacy Import, and Backup Restore paths, plus a raw-document Persistence API. The full producer/write call graph remains to be established. The E6 restore asset-staging/compensation protocol remains unresolved.

This proposal does not change Phase 2 scope or closure state. Phase 2 remains NOT CLOSED; Phase 3 remains NOT STARTED / DEFERRED. No implementation, tests, CI, builds, migrations, or runtime acceptance are authorized by this proposal.
