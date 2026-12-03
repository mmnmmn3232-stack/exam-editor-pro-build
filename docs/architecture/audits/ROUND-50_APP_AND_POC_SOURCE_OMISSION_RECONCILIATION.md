# Round 50 — Application, PoC and Test Source-Omission Reconciliation

**Date:** 2026-12-03  
**Repository:** mmnmmn3232-stack/exam-editor-pro-build  
**Branch:** phase-2-engine-map  
**Status:** PARTIAL AUDIT COMPLETE — cumulative inventory remains OPEN

## 1. Scope correction

The planned next action after Round 49 mentioned a separate Source of Truth → Document Core investigation. The project owner corrected the scope: this work is the inventory of project features and decisions. Round 50 therefore continues the two-repository feature/decision inventory and source-to-item reconciliation. It does not create a new architectural authority layer, reopen Document Core contracts, or change any approved ownership decision.

The review concentrated on feature-bearing application files, test/fixture trees, standalone engine PoCs, and exact CI evidence that were present in the repositories but not individually pinned in the cumulative inventory.

## 2. Repositories and exact refs checked

- Legacy repository: Xhdkxnnd/exam-editor-pro
  - phase-2-engine-map head: 27b93826711765e24bc46d777c784fb9f69f3b9f
  - Run #843 / ID 45276140809 is attached to that exact head.
- Build repository: mmnmmn3232-stack/exam-editor-pro-build
  - main head: e6682a63c0315f8b7e9871314d283da3a3a10ec9
  - phase-2-engine-map head: 62875e14505c72a12c9dcaa470fc170719e91f7c
  - The main head has Run #555 / ID 46458641273.
  - No workflow run is attached to the exact phase-2-engine-map head.

The previously completed branch-tree census remains valid as a structural census. This round adds semantic review of the application/test/PoC paths listed below; it does not claim that every historical commit or every branch delta has now received semantic review.

## 3. Source omissions pinned in this round

### 3.1 Test and fixture tree

The build phase-2-engine-map test tree has 23 blob files (tree SHA 10bae62c35b614c3e79e9477844200843a70ce2f). Its engine PoC subtree has 11 tests (tree SHA a0d234d92867da6518b0ecd77d448ef88a03ce2e); the legacy fixture subtree has a README and four JSON fixtures (tree SHA 0246884cde3d9ef8df71151ed4e6ba33ea0ff296).

The 11 engine PoC suites cover:

- E6 in-memory asset registry: stable IDs, duplicate identity rejection and missing-reference behavior; this is not a persistent asset registry.
- E1 canvas gestures, resize handles, selection/resize, snapping/move, transforms and viewport calculations; these are isolated calculation/widget tests, not production Canvas integration.
- E4 geometry primitive hit testing, including lines, rectangles, circles, triangles, arcs, angles, degeneracies and control-point cases. Their presence as tests does not override any separately recorded deferral, including deferred arc scope.
- E3 math renderer mounting and malformed-input behavior.
- E7 typed question-model experiments, including parts/options and mark values. The PoC uses double-valued marks and therefore conflicts with the owner-approved integer-only mark rule; it is not a production model.
- E2 basic Arabic RTL/TextPainter behavior; this does not prove the approved E2 engine, mixed-script corpus, or PDF shaping.

The build-repository math renderer test differs from the legacy version. The legacy version put mhchem expressions into a generic Math.tex mounting corpus and only asserted that the widget remained mounted without an uncaught exception. The build version separates ordinary TeX from mhchem input and explicitly expects the incumbent flutter_math_fork path to report direct mhchem input as unsupported. It also checks Arabic RTL text with an inline formula and a recoverable malformed-TeX diagnostic. The old CI run does not execute this newer build-repository test revision.

The fixture tests cover:
- legacy default page dimensions of 595 × 842 and default element positions;
- custom fractional page/element dimensions and repeated JSON round trips;
- synthetic single-page and multi-page imported-PDF document maps, including page order and extracted text strings;
- an A4 PDF page-size baseline and preservation of custom PDF page dimensions through PDF save/reopen.

The fixture README identifies the fixtures as synthetic. The imported-PDF paths in the JSON are placeholder strings, not bundled original PDF/image assets. These tests prove model/map and PDF page-size behavior, not successful import of real external files, OCR, recovery of the original source PDF, or physical print fidelity.

### 3.2 Additional tests in the build phase-2-engine-map tree

The test tree also contains:
- exam_database_test.dart: a real SQLite FFI create/save/close/reopen/update/delete test. It does not test the version-1-to-version-2 migration.
- exam_document_test.dart: document JSON round trips, side fields, embedded-project attachment metadata and question continuation-fragment metadata. The continuation test proves serialization only; it does not prove a legal split algorithm or production fragmentation.
- models/exam_document_test.dart: model serialization, OCR-derived text remaining editable, and legacy default settings.
- question_layout_test.dart: TextPainter measurement for explicit lines, natural wrapping, bold and italic.
- widget_test.dart: template background selection and semantic labels/side boxes. It is not a pixel-diff, PDF visual, physical print or handset acceptance test.
- math_symbol_picker_test.dart and question_template_picker_test.dart: selection of one symbol and one quick-insert template respectively; these do not prove the full math engine or a comprehensive question-template library.

### 3.3 Isolated E5 renderer PoC

The build phase-2-engine-map branch contains a separate four-file project under poc/e5_renderer (tree SHA 8ff9b3dcc24ba75b382712285440e23fcbde2764) and a separate workflow at .github/workflows/e5-renderer-poc.yml.

The PoC compares:
- incumbent: flutter_math_fork 0.7.4;
- challenger: val_latex_flutter 0.1.4 / val_latex core.

Its corpus/tests cover ordinary TeX projections of chemical formulas, direct mhchem syntax, Arabic text with inline chemistry, and malformed TeX diagnostics. The isolated workflow is configured to run flutter test and build an Android release APK for the PoC project. No run is attached to the exact current phase-2-engine-map head. The PoC does not establish the final renderer, production integration, PDF fidelity, offline asset completeness, SDK impact, performance, APK-size acceptance, or licensing clearance. It maps to the existing bounded E5 technology gate; it is not a new technology approval.

### 3.4 Application shell and preferences

The following files were absent from the source-pin register even though they contain current application behavior:

- app_locale.dart and SettingsPage implement an Arabic/English application-language selector persisted through SharedPreferences.
- ExamEditorApp and main.dart load and bind the language and theme preferences at startup.
- app_theme.dart and SettingsPage implement System, Light and Dark appearance modes persisted through SharedPreferences.
- SettingsPage exposes backup export/import.

The application-language switch is distinct from the exam-content language selector. The main ExamHomePage offers Arabic exam / English exam and persists examLanguage in the document. That exam-content language separation is consistent with INV-OLD-129.

The app-level language selector is not consistent with REQ-UI-001 / INV-OLD-001, which approves Arabic-only application UI and mandatory RTL. The code supports English UI strings and switches the application/editor Directionality to LTR when English is selected. Localization is also partial: several editor/tool screens remain Arabic-only. This is a source-verified implementation conflict, not a reason to rewrite the approved requirement or silently accept English UI.

The System/Light/Dark appearance preference is present in code, but no owner-approved requirement or architecture decision authorizing it was found in this review. It remains a source-observed application preference only.

### 3.5 Home screen and database branch differences

The main ExamHomePage source and the phase-2-engine-map ExamHomePage source are different:

- main (SHA dd30d18e0a90a5b2e44562cde7631f0349cf51f6) asks for exam-content language, then creates a generic document; it also offers upload-PDF and legacy-data import actions.
- phase-2-engine-map (SHA e175fc5f509b62f0be48d6c944d03f4b05e84544) is an earlier home flow without the exam-language selection dialog.

Even in main, the creation flow does not yet implement the owner-confirmed Test-versus-Exam distinction, grade-filtered subject selection, or structured month/year versus semester/academic-year metadata in INV-NEW-024. The document list displays title, subject and grade and opens a document; it does not provide the legacy list/grid search, rename and delete-with-confirmation workflow described by INV-OLD-136/163.

The SQLite source also has two refs:

- main (SHA e9eb91619ab7817757e94d1aa5e3c9672ec3082a);
- phase-2-engine-map (SHA 5f30513263c4ba2f590436e06f084b65e43f0e5c).

Both use SQLite database version 2, add a grade column in the version-1-to-version-2 upgrade, store document_json and use replace-on-ID-conflict semantics. The phase-2-engine-map variant additionally exposes close(), used by the FFI test. The main variant does not contain that helper. The document JSON schema version remains a separate version domain from the SQLite database version. The FFI test checks CRUD and persistence after close/reopen; it does not execute the database upgrade path.

### 3.6 Backup implementation snapshot

BackupService is identical across the inspected legacy/build refs (SHA 304d595c89871e8f42ba301863e8a103be9b3a55). It is a legacy implementation snapshot, not the accepted future Persistence/E6 contract.

Observed behavior:
- export format identifier professional_exam_editor_backup, version 1;
- documents are read from SQLite and serialized as JSON;
- image and pdf_background element files are embedded as Base64 using a backup-image marker; an existing custom logo is embedded similarly;
- a missing image/page-background file aborts export, while a missing custom logo is silently omitted;
- the JSON backup is written under the app's internal application-documents directory in ProfessionalExamEditor/Backups, then shared;
- import accepts JSON version 1, restores image/page-background files and logo files into internal application folders, then saves documents sequentially;
- an existing document ID is replaced, as the Settings confirmation explicitly tells the user;
- the import does not wrap all file writes and document writes in one atomic transaction, so a mid-import failure can leave a partial restore;
- the service copies rendered PDF page-background images but does not package the original imported PDF stored under the separate ImportedPdf/Originals directory.

This implementation does not provide the owner-confirmed Android/media user-managed storage layout, an E6 AssetId manifest/registry, checksummed package integrity, or atomic asset/document restore. Keep it as current/legacy behavior evidence under INV-NEW-022/042 and INV-OLD-153, not as a future backup contract.

### 3.7 Standalone tools and emblem source

ExamToolsPage (SHA 3e56fffaa25c04dedee59df732564ee8d45ac073) contains four separate authoring tabs:
- Math: LaTeX input, preview and quick templates for fractions, roots, powers, subscripts, sums, integrals and common symbols.
- Chemistry: multiple reactants/products, coefficients and selectable reaction/equilibrium/long arrows. Its preview formats digits/terminal charges with Unicode subscripts/superscripts; it is not an mhchem parser.
- Geometry: line, rectangle, circle and triangle creation, movement, bottom-right resize handle, delete and clear over a 24-pixel grid.
- Matrix: editable cells with row/column dimensions constrained to 1–8.

The primary ExamEditorPage does not import or call ExamToolsPage. It contains render branches for math, chemistry, geometry and matrix payloads, but the standalone authoring page is not connected to the editor's creation flow. Therefore the page is an unwired code artifact, not proof that users can author these elements in the production editor. This supports the existing non-integration discipline in INV-NEW-111 and is recorded separately as INV-NEW-157.

The YemenEmblem painter source is present but is not imported by the inspected primary editor/template path, which uses image assets for the logo. It is retained as a source pin only; no product capability is inferred from it.

### 3.8 Branch-specific logo and test configuration

The phase-2-engine-map build branch uses school_logo.jpg and declares sqflite_common_ffi as a dev dependency. Its widget test asserts school_logo.jpg. The current build main branch uses school_logoV2.jpg and does not declare sqflite_common_ffi. The main ExamPaperTemplate also uses school_logoV2.jpg.

This is a ref-specific difference, not a contradiction to be flattened into a single repository-wide statement. Round 44's manifest comparison is valid for the refs it compared; this round makes the current main versus phase-2-engine-map distinction explicit. The phase-2 widget test is not a test of the main template's logo asset.

## 4. Exact CI evidence

### Legacy repository — phase-2-engine-map

Run #843 / ID 45276140809 is attached to exact head 27b93826711765e24bc46d777c784fb9f69f3b9f.

- Analyze: SUCCESS
- Test (flutter test): SUCCESS
- Build APK: SUCCESS
- Upload APK: FAILURE
- Overall workflow: FAILURE because artifact upload failed.

Therefore the legacy branch's full test command did execute successfully, including the test files present at that old branch head. This does not establish device acceptance or production integration. It also does not execute the newer build-repository math renderer test revision or the build-only E5 renderer PoC.

### Build repository — main

Run #555 / ID 46458641273 is attached to exact main head e6682a63c0315f8b7e9871314d283da3a3a10ec9.

- Analyze: SUCCESS
- Test: SUCCESS
- Build APK: SUCCESS
- Overall workflow: SUCCESS.

The main tree does not contain the phase-2-only engine_poc test directory or the isolated E5 renderer PoC. Run #555 therefore validates the main test/build snapshot, not those branch-only experiments.

### Build repository — phase-2-engine-map

The exact current head 62875e14505c72a12c9dcaa470fc170719e91f7c has no associated workflow run. The previously observed Run #1279 failed at Analyze on the earlier commit e698868725726a13e6a5252d4749412cf657f90b; Test and Build were skipped. Do not attach that result to the exact current head or claim that the phase-2 PoCs passed in the build repository.

## 5. Inventory dispositions

### New canonical inventory records

| Inventory ID | Canonical item | Status | Domains | Evidence and disposition |
|---|---|---|---|---|
| INV-NEW-154 | The app-level Arabic/English language preference and LTR/RTL switching are present in code but conflict with the approved Arabic-only RTL application UI requirement | VERIFIED IMPLEMENTATION CONFLICT; NOT AN APPROVED REQUIREMENT | Application UI, Localization, Accessibility | SRC-NEW-173/174/176/177/168; compare INV-OLD-001. Keep app UI locale separate from the owner-approved exam-content language in INV-OLD-129. Do not silently adopt or rewrite the Arabic-only decision. |
| INV-NEW-155 | Application appearance preference supports System, Light and Dark modes and persists the selection | LEGACY-PRESENT / SOURCE-VERIFIED; NO OWNER-APPROVED REQUIREMENT FOUND | Application Settings, UI | SRC-NEW-173/175/176/177. Record as current code behavior only; do not elevate to an approved product requirement or architecture decision without owner confirmation. |
| INV-NEW-156 | Current backup implementation is JSON v1 with inline Base64 assets and sequential merge/replace restore, not the target AssetId/atomic package contract | LEGACY-PRESENT / SOURCE-VERIFIED IMPLEMENTATION; TARGET CONFORMANCE NOT ESTABLISHED | Persistence, E6, Backup/Restore | SRC-NEW-172/170/171; relates to INV-NEW-022/042 and INV-OLD-153. Preserve exact current behavior and its partial-restore/original-PDF limitations; do not adopt it as the future backup contract. |
| INV-NEW-157 | Standalone ExamToolsPage contains Math, Chemistry, Geometry and Matrix authoring UI but is not wired into the primary ExamEditorPage flow | UNWIRED CODE ARTIFACT; NOT PRODUCTION-INTEGRATED OR APPROVED | E3, E4, E5, E7 | SRC-NEW-178 and SRC-NEW-165; relates to INV-NEW-073/082/111 and INV-OLD-097/098. The render branches in ExamEditorPage do not establish a reachable authoring workflow. |

### Existing-record addenda

- INV-OLD-001: add the AppLocale/SettingsPage evidence as a current-code conflict with Arabic-only UI/RTL. Do not alter the approved requirement.
- INV-OLD-129: main ExamHomePage's exam-language choice is exam-content language and remains distinct from app UI locale.
- INV-NEW-024: main ExamHomePage still does not implement the structured Test/Exam metadata flow; the language dialog alone does not satisfy it.
- INV-OLD-136 and INV-OLD-163: the current main document list does not show the legacy search, rename or delete-confirmation workflow.
- INV-OLD-008 and INV-NEW-036: pin the SQLite database version-2 grade-column migration separately from document schema version 1; the current FFI test does not test migration.
- INV-NEW-022, INV-NEW-042 and INV-OLD-153: pin the current internal-path JSON/Base64 backup implementation as a legacy snapshot, not target storage/restore acceptance.
- INV-NEW-108 and INV-NEW-110: continuation-fragment serialization tests do not close typed E7 aggregate or actual fragmentation gaps.
- INV-NEW-111: update the evidence statement: legacy phase-2 Run #843 passed Analyze/Test/Build but failed artifact upload; build phase-2 current head has no run; main Run #555 success does not include phase-2-only PoCs or E5 renderer project.
- INV-NEW-073 and INV-OLD-097: add the isolated val_latex_flutter E5 renderer comparison and the revised mhchem baseline test as research evidence only; no renderer winner is selected.
- INV-NEW-149: keep the logo path and FFI dependency difference scoped to the exact refs; current build main has the V2 logo and no FFI dev dependency, while build phase-2 has school_logo.jpg and FFI test support.
- INV-NEW-152: the editor's three-page cap remains an implementation constraint, not an approved global product limit.

## 6. New source records

| Source ID | Repository / ref | File or exact evidence | Blob / commit pin | Authority / evidence status |
|---|---|---|---|---|
| SRC-OLD-095 | Legacy / phase-2-engine-map | test/engine_poc/math_renderer_poc_test.dart | bbc166c66d44b5f1376141dd88dbb0d7f84a2c96 | Older baseline test variant; its mhchem corpus only tested widget mounting/no uncaught exception, not explicit parser support |
| SRC-OLD-096 | Legacy / phase-2-engine-map | GitHub Actions Run #843 (ID 45276140809) | Commit 27b93826711765e24bc46d777c784fb9f69f3b9f | Exact-head Analyze/Test/Build passed; artifact upload failed; full test command ran on this legacy branch snapshot |
| SRC-NEW-165 | Build / phase-2-engine-map | Recursive Git tree: test/ (23 blobs) | Tree SHA 10bae62c35b614c3e79e9477844200843a70ce2f | Pins the phase-2 test and fixture corpus; includes 11 engine PoC tests and legacy document fixtures; exact file-level details are listed in this Round 50 report |
| SRC-NEW-166 | Build / phase-2-engine-map | Recursive Git tree: poc/e5_renderer/ (4 blobs) | Tree SHA 8ff9b3dcc24ba75b382712285440e23fcbde2764 | Isolated E5 renderer comparison project; candidate/research only |
| SRC-NEW-167 | Build / phase-2-engine-map | .github/workflows/e5-renderer-poc.yml | 8bfe87b00f3da4bd35e3bb1b4e40276da9ddc517 | Isolated PoC workflow; no exact-head run found |
| SRC-NEW-168 | Build / main | lib/features/exams/exam_home_page.dart | dd30d18e0a90a5b2e44562cde7631f0349cf51f6 | Current main home/create flow and exam-language selector; identical blob in legacy main |
| SRC-NEW-169 | Build / phase-2-engine-map | lib/features/exams/exam_home_page.dart | e175fc5f509b62f0be48d6c944d03f4b05e84544 | Earlier home flow without exam-language selector; identical blob in legacy phase-2-engine-map |
| SRC-NEW-170 | Build / main | lib/data/exam_database.dart | e9eb91619ab7817757e94d1aa5e3c9672ec3082a | Current main SQLite version-2 schema and grade migration; no close helper |
| SRC-NEW-171 | Build / phase-2-engine-map | lib/data/exam_database.dart | 5f30513263c4ba2f590436e06f084b65e43f0e5c | Phase-2 SQLite source with the same schema/migration plus close helper used by FFI tests; identical blob in legacy phase-2-engine-map |
| SRC-NEW-172 | Build / main | lib/data/backup_service.dart | 304d595c89871e8f42ba301863e8a103be9b3a55 | Current backup JSON v1 and Base64 asset implementation; identical blob across inspected legacy/build refs |
| SRC-NEW-173 | Build / main | lib/features/settings/settings_page.dart | e7b9c8ad07aca7045b009dd5b84506fa5c0da209 | Current settings UI for app language, appearance and backup; identical blob across inspected refs |
| SRC-NEW-174 | Build / main | lib/app/app_locale.dart | f2b059614708b52cf50fcf48a8f5677333b8bf68 | Arabic/English preference and persistence; identical blob across inspected refs |
| SRC-NEW-175 | Build / main | lib/app/app_theme.dart | cec19345213ff42148d4dedaee0baf657a37e263 | System/Light/Dark preference and persistence; identical blob across inspected refs |
| SRC-NEW-176 | Build / main | lib/main.dart | 48243ff4b135e60e246602047866d19de860614a | Loads locale and theme preferences before runApp |
| SRC-NEW-177 | Build / main | lib/app/exam_editor_app.dart | 2d487d83ded880e8f77ffb92d171885e5f0ad48e | Binds locale/theme to MaterialApp and root ExamHomePage; identical blob across inspected refs |
| SRC-NEW-178 | Build / main | lib/features/editor/exam_tools_page.dart | 3e56fffaa25c04dedee59df732564ee8d45ac073 | Standalone Math/Chemistry/Geometry/Matrix authoring page; not imported/called by the primary ExamEditorPage; identical blob across inspected refs |
| SRC-NEW-179 | Build / main | lib/features/editor/yemen_emblem.dart | 7a4919c684447c1df0b518d7d4fd98668ffa752a | Source-only emblem painter; not imported by the inspected primary editor/template path; identical blob across inspected refs |
| SRC-NEW-180 | Build / phase-2-engine-map | test/engine_poc/math_renderer_poc_test.dart | d29b8612fccc14d7c526a4fe72a3bc10aa099770 | Revised baseline test explicitly distinguishes ordinary TeX rendering from unsupported direct mhchem input; no exact-head build-repository CI run |
| SRC-NEW-181 | Build / main | GitHub Actions Run #555 (ID 46458641273) | Commit e6682a63c0315f8b7e9871314d283da3a3a10ec9 | Exact-main-head Analyze/Test/Build all SUCCESS; does not include phase-2-only engine PoCs or E5 renderer project |

## 7. Coverage and closure status

- Source records: 269 unique identifiers (96 SRC-OLD; 173 SRC-NEW).
- Canonical inventory records: 322 unique identifiers (165 INV-OLD; 157 INV-NEW).
- Round 50 added source pins and four source-observed inventory records; it did not approve any new architecture, renderer, schema, backup contract, or implementation.
- R0/R1/R2 percentages remain unchanged pending a complete recomputation across all remaining branch and commit deltas: R0 91%, R1 99%, R2 99%, overall 85%.
- The inventory remains OPEN. This round closes only the identified application/PoC/test source-omission tranche, not the entire two-repository inventory.
- No application code, tests, workflows, assets, dependency manifests, database, schema, API or architecture-progress document was changed. This round only updates the cumulative inventory and adds this audit report.

## 8. Next bounded action

Round 51 continues the feature/decision inventory: review the remaining unpinned feature-bearing branch and commit deltas, reconcile them against existing INV records, and add only genuinely missing capabilities/decisions. Do not switch back to the Source of Truth → Document Core investigation unless the project owner explicitly reopens that scope.
