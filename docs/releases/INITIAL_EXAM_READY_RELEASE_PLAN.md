# Initial Exam-Ready Release Plan

**Project:** Exam Editor Pro  
**Date opened:** 2026-12-03  
**Working branch:** `release/initial-exam-ready-2026-12-03`  
**Base branch:** `phase-2-engine-map`  
**Target:** usable Android release before the upcoming examination period

## 1. Isolation and authority

This branch is the only implementation target for the time-critical initial
release. Do not commit release work to `main`, the legacy/source repository,
or the full-product architecture branches. The complete approved roadmap
remains authoritative and unchanged. This document controls only the
time-critical release work and must not silently redefine full-product scope.

## 2. Release outcome

A teacher must be able to create an exam, edit its questions and content,
save it, close and reopen it, produce a correctly sized PDF, and print/share
that PDF without losing local work.

## 3. Release gates

### G1 — Existing baseline and build
- Inspect actual screens, routes, editor actions, persistence, and tests.
- Run the existing test suite and Android build before changing production code.
- Identify existing passing/failing tests and produce a downloadable APK artifact.

### G2 — Essential teacher workflow
- Create and manage exams by the currently implemented grade/subject flow.
- Edit Arabic/RTL and English text.
- Add, edit, move, reorder, and remove question/content elements where supported.
- Add and retain local images.
- Save, reopen, and delete documents without data loss.
- Preserve the approved physical paper geometry and locked background artwork.
- Export/share/print a PDF whose page size and layout are validated.

### G3 — Remote release control (required in the first distributed build)
The application must check a centrally controlled, authenticated release policy.
The policy contract must support:
- current/latest release version and build number;
- minimum supported version;
- optional forced-update flag and explanatory message;
- update package URL and expected cryptographic digest;
- release channel and policy revision;
- safe behavior when the policy endpoint is unavailable.

The app must verify policy authenticity and package integrity before accepting
an update. Administrative signing credentials must remain outside the app.
When the minimum supported version is raised, older app versions must block
normal use and guide the teacher through the update path. On ordinary Android
devices, APK installation still requires the system's user confirmation; the
app cannot silently bypass Android's installer.

Local exam data must remain intact across updates. A failed download, corrupt
package, interrupted install, or unavailable policy service must not delete or
corrupt exam documents. Define and test a recovery path before release.

The remote policy must be tested end-to-end: publish a test policy, observe a
normal supported-version response, raise the minimum version, verify the
forced-update gate, install a correctly signed newer APK, and verify the gate
clears while the saved exams remain available.

### G4 — Release verification
- All required automated tests pass.
- Android release APK builds successfully.
- APK installs and launches on a physical Android device.
- Create/edit/save/reopen/export flows pass on device.
- PDF page dimensions, margins, Arabic shaping, images, and page breaks are
  inspected in the exported artifact and through an actual print path where
  available.
- Forced-update and recovery scenarios pass.
- Record artifact name, version/build number, commit, workflow run, and test
  evidence before distribution.

## 4. Initial repository evidence

At branch creation, these files were confirmed:
- `lib/main.dart` and `lib/app/exam_editor_app.dart`: Flutter application
  entry point and home route.
- `lib/models/exam_document.dart`: versioned document model and page data.
- `lib/data/exam_database.dart`: SQLite persistence, currently schema version 2.
- `lib/features/editor/exam_editor_page.dart`: interactive editor and PDF/
  printing integrations.
- `lib/widgets/exam_paper_template.dart`: fixed artwork background and
  foreground content rendering.
- `lib/data/exam_pdf_export_service.dart`: PDF artifact creation and embedded
  editable project payload.
- `test/widget_test.dart` and `test/exam_document_test.dart`: existing tests.

These are source-presence observations, not proof that every workflow is
correct or release-ready.

## 5. Execution order

1. Audit workflows/tests and establish the baseline.
2. Close data-integrity and essential teacher-flow defects.
3. Verify exact physical PDF geometry and print output.
4. Implement the smallest secure remote-policy/update architecture that meets
   G3 without compromising the later full product.
5. Run all release gates and publish only after evidence is recorded.

## 6. Change log

- 2026-12-03: Created isolated release branch from `phase-2-engine-map`.
- 2026-12-03: Inspected the app entry point, README, document model, SQLite
  database, editor, paper template, PDF export service, and two test files.
- 2026-12-03: Added this release-only plan and a README release-status section.

- 2026-12-03: Added `.github/workflows/initial-release-validation.yml` to run
  Flutter analysis, tests, release APK build, and APK artifact upload on pushes
  to this isolated branch. A workflow run has not yet been observed for the
  workflow commit, so CI execution is still unverified.
- 2026-12-03: Confirmed the editor already contains PDF capture/export and
  Android print/share actions. These are implementation-presence findings;
  physical page geometry, rendering quality, and device printing remain
  unverified release gates.
- 2026-12-03: Initial inspection found the editor currently disables adding
  pages after three pages. Confirm whether this is an approved temporary
  constraint or a release blocker during the workflow audit; do not silently
  change the full-product page-flow decisions.

- 2026-12-03: Owner designated both grade defects in
  `docs/grades-investigation-document-core-handoff.md` as mandatory initial
  release blockers. Added a dedicated grade-integrity decision record.
- 2026-12-03: Release-branch source inspection confirms that
  `ExamElement.questionGroupId` is optional and used as a grouping convention;
  `sideLabelLeft` / `sideLabelRight` are generic text fields; the current
  `ExamSheetSettings` model has no typed `questionGrades` or
  `questionGradeLabels` fields. The question-create fallback also omits
  `sideLabelLeft`. This is a source inspection only, not runtime reproduction.
- 2026-12-03: Grade integrity is now a release gate: newly entered question
  grades must survive create/edit/reflow/reorder/delete/save/reopen and remain
  associated with the same stable logical question identity. Positional legacy
  grade data and arbitrary side-label strings must be preserved without
  speculative index-based reassignment.
