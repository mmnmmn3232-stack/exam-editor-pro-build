# Initial Release Storage Isolation Audit & Plan

**Project:** Exam Editor Pro  
**Scope:** Initial release only  
**Base:** `fix/zoom-fit-bounds-centering`  
**Status:** Audit completed; StorageService foundation added; call-site migration in progress  
**Last updated:** 2026-12-06

## 1. Goal

Separate files by who needs to access them:

1. App-private database and runtime state.
2. App-owned files under `Android/data/<applicationId>/files`, not intended for manual user management.
3. User-accessible media under `Android/media/<applicationId>`.
4. User-exported documents saved through Android's Storage Access Framework (SAF), with a user-selected destination.
5. Temporary processing files in the operating system temporary/cache area.

Do not expose internal implementation files merely because they are images or PDFs. Classification is based on purpose and user access, not extension alone.

## 2. Confirmed current implementation

### Database
- `lib/data/exam_database.dart` uses `getDatabasesPath()`.
- Database filename: `professional_exam_editor_v1.db`.
- SQLite schema version: 2.
- The database stores `ExamDocument` records; `document_json` contains page elements and `sheet_settings.logo_path`.
- Keep the database in Android's private app database area. Do not move SQLite to shared/external storage.

### Existing app file root
- Most file operations use `getApplicationDocumentsDirectory()`.
- On Android this resolves to the app's private data directory (Flutter's `PathUtils.getDataDirectory`), not `Android/data`.
- Existing app-owned root: `<application documents>/ProfessionalExamEditor/`.

### Existing file categories
| Category | Existing location | Current behavior / issue |
|---|---|---|
| Custom school logo | `Branding/school_logo.<ext>` | Fixed basename; changing extension can leave stale copies; path stored in `sheet_settings.logo_path` |
| Imported PDF original | `ImportedPdf/Originals/<uuid>.pdf` | Copied from user-selected source; original copy is not stored as a document field |
| Rendered imported PDF pages | `ImportedPdf/PageImages/<uuid>.png` | Path stored in `ExamElement.content` for `pdf_background` |
| Restored embedded project assets | `RestoredAssets/<restore_uuid>/<uuid>.<ext>` | Paths written into document JSON; no rollback cleanup if restoration fails partway |
| Exported PDF | `Exports/<exam title>.pdf` | App-private and same-title exports overwrite one another |
| Backup JSON | `Backups/exam_editor_backup_<milliseconds>.json` | Backup service remains in code; UI is frozen separately for the initial release |
| Legacy import DB temp file | system temporary directory | Closed and deleted in `finally`; retain temporary-only behavior |

### Lifecycle gaps
- Deleting a question removes its model element but does not remove any referenced file.
- Deleting a page removes its elements but does not remove referenced files.
- The current home page has no exam-delete action; `ExamDatabase.delete(id)` exists but only deletes the SQLite row.
- No storage-specific tests currently exist in `test/`.
- Image/file path operations in `lib/` are concentrated in `exam_editor_page.dart`, `backup_service.dart`, `legacy_import_service.dart`, and `exam_database.dart`. `exam_paper_template.dart` reads the logo path.

## 3. Target storage contract

### A. Private database
Keep:
- SQLite database at `getDatabasesPath()/professional_exam_editor_v1.db`.
- Do not store the database in `Android/data` or `Android/media`.

### B. App-only files — Android/data
Target root:
```
Android/data/<applicationId>/files/ProfessionalExamEditor/
├── Exams/
│   └── <exam_id>/
│       ├── ImportedPdf/
│       │   └── original.pdf
│       ├── PageImages/
│       └── RestoredAssets/
└── Temp/
```
Use this for imported source PDFs, generated page backgrounds, restored embedded assets, and other files required only for app operation. Use stable exam ownership and UUID filenames. Temporary files must not be placed in persistent exam folders.

Resolve the app-specific external files directory through `getExternalStorageDirectory()` (Android's `getExternalFilesDir(null)`); validate the returned path before deriving any sibling path. Do not hardcode the package/application ID.

### C. User-accessible media — Android/media
Target root:
```
Android/media/<applicationId>/ProfessionalExamEditor/
├── Branding/
│   └── <asset_uuid>.<ext>
└── ExamImages/
    └── <exam_id>/
        └── <asset_uuid>.<ext>
```
Use for user-provided image assets that the app deliberately makes available in the phone's file manager, such as a custom school logo and future user-managed exam images. Never use fixed filenames for replaceable assets. A selected image is copied into the app-owned media directory; the source selected by the user is not modified.

Do not place internal page-render caches or restoration working files here.

### D. User-exported documents — SAF
New PDF exports must be written through Android's save-document picker (SAF / `ACTION_CREATE_DOCUMENT`), not into the app-private Documents directory. Offer a sensible filename based on the exam title, but let Android resolve duplicate names without overwriting an existing document. The user chooses the destination and can later find, move, share, or retain the PDF independently of the app.

The existing `file_picker` dependency is already present; verify its pinned compatible API before implementation. Avoid adding broad storage permissions.

### E. Temporary files
Use `getTemporaryDirectory()` or the app cache directory for intermediate conversions and temporary database files. Clean them in `try/finally`; never store durable document references to temporary paths.

### F. Backup functionality
The backup UI is disabled in the initial release by the separate settings change. Keep the service source intact for the full release. When backup export/import is re-enabled, exported backup files must be user-accessible via SAF; imported backup assets must be restored into the correct private/media ownership locations. Do not let the frozen UI change silently alter backup-service semantics.

## 4. Ownership and references

- Every exam-owned internal asset belongs under `Exams/<exam_id>/`.
- User-accessible media has a unique asset ID and a stable path; document JSON stores the exact resolved path.
- The school logo is a media asset referenced by `sheet_settings.logo_path`; it is not a page element.
- Page images and restored assets are referenced by `ExamElement.content`.
- Do not delete an asset until a reference scan across all saved documents confirms that no document uses it.
- Page/question deletion should enqueue orphan evaluation, not immediately delete by filename.
- Exam deletion must be a coordinated operation: database record and owned assets are removed only after ownership and shared references are checked.
- PDF exports are independent user documents and must never be deleted when an exam is edited or deleted.

## 5. Migration from existing installs

Legacy root:
`getApplicationDocumentsDirectory()/ProfessionalExamEditor/`

Migration must be non-destructive and restart-safe:

1. Create and validate the new target roots.
2. Enumerate every saved document and collect all referenced image, PDF-background, and logo paths.
3. Copy each referenced asset to its target location; preserve file extension and use collision-safe IDs.
4. Verify the copied file (existence and byte length; use a content hash where practical).
5. Update document JSON paths in SQLite in a transaction only after the corresponding copies are verified.
6. Preserve unreferenced imported PDF originals and old exported PDFs; do not silently discard them. Move old exports to a user-accessible legacy exports location or provide a controlled SAF export path.
7. Keep the old root intact until migration completion is recorded and a subsequent integrity pass confirms all references resolve.
8. Make migration idempotent. A crash at any step must allow safe retry without duplicate database records or destructive cleanup.

Do not change the SQLite filename or schema merely to reorganize file paths.

## 6. Required implementation tests

- Storage path resolution and package-ID extraction; reject unexpected Android paths.
- Distinct asset IDs for repeated logos and same-name image imports.
- Per-exam isolation for imported PDFs, page images, and restored assets.
- Export through SAF; duplicate filenames must not overwrite.
- Embedded-project restore failure must remove its incomplete staging directory.
- Page/question removal must not delete assets still referenced by another page or exam.
- Exam deletion must remove only unreferenced exam-owned assets.
- Migration from legacy paths updates every stored reference and preserves old files on failure.
- Migration is safe to retry after simulated interruption.
- Regression test that backup settings remain disabled while backup service files remain present.

## 7. Android implementation constraint

The repository does not currently track an `android/` platform directory; CI generates it with `flutter create --platforms=android .`. Prefer a Dart-only implementation where it can reliably satisfy the storage contract. Do not introduce a Kotlin/Java bridge unless path resolution or SAF behavior cannot be implemented safely through the existing plugins.

## 8. Current status

- [x] Repository-wide `lib/` storage-operation inventory.
- [x] Existing database and document reference structure inspected.
- [x] Current test inventory checked; no storage-specific tests found.
- [x] Target storage boundaries documented.
- [x] Add centralized Android path resolver and storage service foundation (`lib/data/storage_service.dart`).
- [x] Add unit tests for Android/data and Android/media path separation (`test/storage_service_test.dart`).
- [ ] Confirm exact `file_picker` save API available under current dependency constraints.
- [ ] Wire all existing storage call sites to StorageService.
- [ ] Implement legacy migration and reference-safe lifecycle.
- [ ] Add migration and asset-lifecycle tests.
- [ ] Run analyze, tests, and Android release build.
- [ ] Verify actual directories and exported files on a physical Android device.

**No existing application storage call sites have been redirected yet.** The new service and path-contract tests are scaffolding only; existing data remains untouched until migration and reference updates are implemented.
