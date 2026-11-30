# E6 — Assets Engine: Accepted Architecture and Lifecycle Contract

**Status:** ACCEPTED — architecture and product contract  
**Date:** 2026-11-30  
**Scope:** Phase 2 architecture/contract closure only. This decision does not claim that E6 production implementation, Android device validation, backup/restore acceptance, or the Phase 3 engine gate is complete.

## 1. Decision summary

E6 is the product-owned authority for asset identity, metadata, storage location, lifecycle, integrity, and references. Other engines and document models store stable asset IDs, never filesystem paths or transient picker URIs as durable identity.

Canonical model:
- **Asset record:** immutable assetId, kind, MIME type, original filename, byte size, content hash, timestamps, storage class, lifecycle state, and optional provenance.
- **Managed content:** app-owned durable file in the app's persistent files area, outside cache. The database stores a relative opaque storage key, not an absolute device path.
- **References:** explicit owner-to-asset relations from documents, pages, questions, or other supported owners. Reference counts, if displayed, are derived from these relations.
- **Derived content:** thumbnails, previews, normalized copies, and other regenerable outputs are disposable derivatives, never substitutes for the original.
- **Exported copy:** a user-visible copy written to a user-selected destination. It is a separate deliverable, not the canonical managed asset.

## 2. Import and ownership policy

1. **Default behavior is import-by-copy.** Use Android system document/photo pickers, then copy selected bytes into E6-managed persistent storage. After successful import, the app no longer depends on the source URI or source file.
2. SAF external-link mode may be offered only as an explicit advanced workflow. It is a distinct EXTERNAL_LINK storage class, not a managed asset. Persist URI permission only when granted and supported; never assume the URI remains reachable forever.
3. External links are not the default for exam content because providers, removable volumes, cloud accounts, revoked permissions, and user file operations can make them unavailable.
4. A managed asset survives deletion or movement of its original source file. An external link does not: if access fails, retain its metadata and references, mark it MISSING or ACCESS_REVOKED, explain the condition, and offer relinking to a user-selected replacement. Do not fabricate a recovery copy.
5. Do not request broad all-files access. Use app-specific storage for managed assets, SAF for user-selected document access/export, Photo Picker where appropriate for images, and FileProvider/content URIs with temporary grants for sharing.

## 3. Identity, deduplication, and references

- Every logical asset receives a globally unique immutable assetId (UUID or equivalent collision-resistant ID). A filename, path, URI, database row position, or content hash is not the asset identity.
- Two imports of identical bytes may have the same SHA-256 but remain distinct logical assets unless the product explicitly performs safe deduplication. Hash equality alone must never merge ownership, references, or deletion behavior.
- SHA-256 is an integrity/deduplication aid, not a security signature or proof of origin.
- References are normalized database relations with foreign keys. Never rely on a manually maintained reference counter as the sole deletion guard; derive active references transactionally from the relation table.
- Removing an asset from one question/document removes that relation only. It must not delete an asset still referenced elsewhere.
- Deleting a logical asset is blocked while active references remain. The user must first remove/reassign those references, with a clear explanation. No silent cascade deletion of shared content.
- Database transactions protect metadata/reference changes. File operations are coordinated with a recoverable operation journal/state so a crash cannot silently leave a committed record pointing at incomplete content.

## 4. Storage layout and file classes

Use app-specific persistent storage for canonical managed originals, not cache and not a hard-coded shared-storage path. Store a relative opaque storage key in the database. Separate namespaces for:
- managed originals;
- trash/quarantined originals;
- temporary import/export staging;
- regenerable derivatives/cache.

Do not store user files in APK assets, temporary cache, or a path inferred from a device model. Check free space before large writes and handle low-storage errors without losing the previous valid file.

**Uninstall boundary:** Android removes app-specific files when the app is uninstalled. E6 must not promise local managed files survive uninstall or device loss. Users who need portability must create and verify an explicit backup/export before uninstalling or changing devices.

## 5. Import, write, and integrity protocol

Every import follows a staged protocol:
1. Validate user selection and access.
2. Stream bytes into a unique temporary file; do not load large files wholly into memory.
3. Enforce configurable size/resource limits and validate actual content type (MIME/signature), not extension alone.
4. Compute byte length and SHA-256 while streaming.
5. Flush/close and verify the staged file.
6. Move/rename into its final managed location using a same-volume atomic rename where available; use a recoverable staged protocol where atomic rename is unavailable.
7. Commit the asset record and required references transactionally only after final content is verified.
8. On failure, preserve existing valid data, roll back metadata, and clean temporary files safely.

Use AtomicFile or an equivalent safe-write primitive for suitable single-file replacement operations. AtomicFile alone does not make a multi-file operation plus a database transaction atomic; the operation journal/recovery protocol is still required.

Validate PDF/image signatures and parseability where practical. Reject unsupported, malformed, or disallowed content with a clear error. Never trust user-supplied filenames or paths; normalize display names and generate internal storage keys.

## 6. Deletion, Deleted, restore, and retention

### Managed assets
- In-app deletion is a **logical delete**. Move the managed original to E6 Deleted/trash lifecycle and record deletedAt and purgeAfter.
- Retention is **30 calendar days from the deletion timestamp**. Store the expiry instant explicitly in UTC and display local time to the user.
- During retention, the user may restore the asset. Restore revalidates file existence and integrity before returning it to active state.
- The user may permanently delete an item manually from Deleted, after a destructive confirmation.
- After expiry, purge automatically on the first successful cleanup opportunity. Do not promise an exact background execution time: Android background work is inexact and can be delayed by battery/system constraints.
- Schedule cleanup with WorkManager and also run an idempotent expiry check at app startup/appropriate foreground entry. The worker must re-check the stored expiry immediately before deletion.
- Never purge an asset with active references, an in-progress import/export/backup/restore operation, or an unresolved recovery journal entry. Quarantine/report these cases rather than force-delete.
- A crash during delete/restore must be recoverable and idempotent. Reconcile database state and file location on next startup.

### External links and exported copies
- An external linked file deleted or moved outside the app is not recoverable by E6. Keep its logical record, mark it unavailable, and offer relinking; do not put a phantom file in the managed Deleted folder.
- A PDF exported to a user-selected public/shared destination is an independent copy. Deleting it through a file manager is outside E6 trash and recovery guarantees.
- If the user imports a copy of an external PDF, that managed copy follows the managed-asset lifecycle; deleting the original external file does not delete the imported copy.

## 7. Backup, restore, and portability

- A valid E6 backup is a consistent package containing a versioned manifest, required database/document metadata and relations, managed original bytes, and integrity metadata (size + SHA-256). Include required non-regenerable content; omit regenerable thumbnails/cache unless there is a measured reason to include them.
- A database-only backup is not a complete asset backup.
- Create backups from a consistent snapshot or coordinated quiescent point. Do not let cleanup or concurrent mutations invalidate the snapshot.
- Restore into a staging area first; validate archive paths (prevent path traversal/zip-slip), schema version, IDs, required files, sizes, hashes, and reference integrity. Promote the restored dataset only after all mandatory checks pass.
- A failed restore must leave the current working dataset untouched. Support rollback and report missing/corrupt items rather than silently accepting a partial restore.
- Support schema-versioned migrations and explicit compatibility handling. Never silently reinterpret unknown future schema versions.
- Android Auto Backup may be supplementary only; it is not the authoritative portable E6 backup mechanism for large user libraries.

## 8. Database and consistency rules

- Use SQLite/Room transactions and enable foreign-key enforcement on every connection.
- Add indexes for asset ID, lifecycle state/expiry, content hash where useful, and reference lookups.
- Validate schema with migrations and integrity checks; use foreign-key checks as part of diagnostic/restore validation.
- The database is authoritative for logical identity and references; the filesystem is authoritative for byte existence. Reconciliation compares both directions.
- Do not automatically delete unexplained orphan files. Quarantine them, record diagnostics, and apply a conservative grace period/manual repair path.
- Missing managed bytes, dangling database rows, hash mismatches, and invalid references are explicit integrity states, not silently ignored exceptions.

## 9. Resource, security, and UX requirements

- Stream large files; avoid full-file memory buffering. Generate thumbnails/previews asynchronously and keep them disposable.
- Provide storage-usage visibility and actionable low-storage errors. Never silently reduce or recompress original quality.
- Use opaque internal filenames, safe display-name handling, least-privilege access, SAF/Photo Picker, and content URIs with temporary grants for sharing.
- Validate archive extraction paths and file types; protect against path traversal, malformed files, duplicate-name collisions, and unbounded decompression.
- Do not expose internal filesystem paths or grant permanent broad access merely to share a file.
- Explain the distinction between imported managed copies, external links, and exported copies in the UI where it affects deletion/recovery expectations.

## 10. Required acceptance test matrix

E6 production acceptance must execute and retain evidence for at least:
1. Import image/PDF from device picker; confirm app-owned copy remains usable after source deletion/move.
2. External-link mode (if shipped): persistent permission, revoked permission, provider unavailable, source moved/deleted, and relink.
3. Same bytes imported twice: stable distinct IDs and correct independent references/deletion.
4. One asset referenced by multiple questions/documents; remove one relation and verify remaining references still resolve.
5. Block deletion while references remain; remove/reassign references and then trash.
6. Trash, restore, manual permanent delete, exact 30-day expiry calculation, clock/time-zone changes, and delayed WorkManager execution.
7. Low storage, large file streaming, interrupted import, process death at every staged boundary, and restart recovery.
8. Corrupt/truncated file, wrong extension, MIME/signature mismatch, SHA-256 mismatch, and unsupported format.
9. Orphan file, missing managed file, dangling record, invalid foreign key, and reconciliation without destructive auto-cleanup.
10. Backup/restore on a clean install/device, missing/corrupt archive member, zip-slip attempt, unsupported schema version, failed restore rollback, and hash/reference verification.
11. Export PDF to a user-selected destination, share/open/print through content URI, and verify exported-copy independence.
12. Uninstall/reinstall expectation and verified backup-based recovery.
13. Concurrent reference removal, trash, backup, and restore operations.
14. Repeated cleanup/restore execution to prove idempotency and no deletion of referenced or in-flight assets.

**Acceptance rule:** source review or authored tests are not passing evidence. E6 is production-accepted only after implemented tests execute successfully in CI and required Android device/gallery/provider/backup-restore scenarios are evidenced on supported Android versions.

## 11. Phase and status boundary

This document closes the **architecture decisions** for E6. It does not close implementation, runtime validation, Android gallery/provider behavior, backup/restore, migration, or integration acceptance. Those remain Phase 3 implementation and acceptance gates, consistent with the project roadmap and audit register.

## 12. Android platform references

- App-specific storage: https://developer.android.com/training/data-storage/app-specific
- Storage overview and scoped storage: https://developer.android.com/training/data-storage/
- SAF documents and files: https://developer.android.com/training/data-storage/shared/documents-files
- SAF provider model and persistent URI grants: https://developer.android.com/guide/topics/providers/document-provider
- FileProvider secure sharing: https://developer.android.com/reference/androidx/core/content/FileProvider
- Android security best practices: https://developer.android.com/privacy-and-security/security-best-practices
