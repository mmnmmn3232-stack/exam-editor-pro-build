# IG-08 — Batch 2 Engineering Decisions

**Scope:** behavioral engineering decisions only for IG08-B04…B07 and Stage G Q5…Q7. These decisions do not define classes, APIs, schemas, storage technology, numeric thresholds, implementation steps, or test execution. They do not constitute owner sign-off or an IG-08 gate pass.

## IG08-B04 — Question Identity & Inverse/Replay Contribution

- E7 owns immutable logical `questionId` and `partId` identities, independent of page number and visual order. Reordering or moving a question changes only its ordering reference; it does not change identity or discard associated marks, assets, or parts.
- Each engine E1–E7 supplies inverse, replay, and recompute contributions only for its own semantic domain. CH coordinates lifecycle and ordering but does not interpret engine semantics.
- Core admits the compound operation all-or-nothing. Rejection of any contribution means zero canonical-state change and zero History record.
- Replay, Undo, and Redo must pass through Core acceptance and a durable Persistence commit; none may bypass Core.

## IG08-B05 — Page Identity & Fragment/Overflow Semantics

- Core owns stable canonical `pageId` identity, independent of displayed page order (1…N). E1 owns page geometry, coordinates, and units.
- Page Flow owns visual distribution, overflow, and fragment placement as derived references to owner-issued `(questionId, partId, sourceRange)`. It must not copy canonical content or create alternative semantic identities.
- Page changes and reflow preserve question/part identity and logical order, with no loss or duplication.
- This decision does not resolve `MS-072` (fourth page / 21-question limit).

## SG3-Q7 — Long-Question Continuation Invariants

- Each visual fragment across pages carries `(logicalQuestionId, partId, fragmentIndex, sourceSpanRef)`, bound to the accepted revision.
- The ordered fragments must reconstruct 100% of the question's content and marks, with neither omission nor duplication. Editing a fragment targets the single canonical source, never an independent visual copy.
- `MS-072` remains OPEN. `REQ-Q-005` remains `PROPOSED`; no splitting or movement policy is approved by implication.

## IG08-B06 & SG3-Q5 — PDF Import/Output Snapshot & Rendered Resource Identity

- Import and Output are strictly separate:
  - **Import** creates staged assets whose digests are verified and whose `AssetId` values remain stable; source page order is preserved. Imported content becomes canonical only after Core acceptance and durable Persistence commit under Batch 1 rules.
  - **Output** is read-only and consumes one immutable accepted snapshot binding: `(documentId, acceptedRevision, layoutRevisionRef, [(assetId, expectedDigest)])`.
- Before PDF output completes, every resource must match the `expectedDigest` bound by that snapshot. Output must not read a mutable live path. A missing, corrupt, or mismatched resource causes explicit export failure; silent omission or substitution with another version is prohibited.
- Export performs no implicit Save or History transition. During `COMMIT_INDETERMINATE`, the Batch 1 `SG3-Q1` rule applies.

## IG08-B07 — Deletion & Multi-Document Restore Lifecycle Boundaries

- E6 owns reference reachability semantics; Persistence owns storage and backup.
- An asset is eligible for purge only after proving it is unreachable from **all** of: (a) current durable revisions of every document; (b) backups and pending restores; and (c) in-flight, staged, or `COMMIT_INDETERMINATE` operations. Deleting a document does not delete a shared asset.
- Restore first occurs in isolated staging with digest and integrity verification. Core must accept the reconstructed document before it becomes canonical. A `documentId` or revision conflict is an explicit error; silently replacing a newer version is prohibited.
- Restore establishes a clear durable operation/revision boundary. The live History session remains behind a reconciliation barrier until reconciliation is complete.

## SG3-Q6 — Arabic/English/Mixed Text Measurement Protocol & Corpus

- E2 owns a technology-neutral shaping and measurement contract. A Flutter adapter may be replaceable; the Domain layer contains no Flutter types.
- A mandatory reference corpus covers six categories:
  1. Arabic RTL text with diacritics.
  2. English LTR text.
  3. Mixed bidi text with numbers and punctuation.
  4. Multi-line paragraphs.
  5. Arabic shaping edge cases; `REQ-TEXT-006` elongation/kashida remains `Approved — verify`, with no new rules invented here.
  6. Font fallback and missing glyphs.
- With identical canonical input, pinned font/version, and the same measurement contract, line breaks and bounding boxes must be deterministic across the editor, Page Flow, and PDF Output.
- Exact numeric tolerance thresholds are explicitly deferred to PoC calibration in Wave 1/2; no unmeasured numeric limits are introduced here. Any clipping, overlap, or unintended extra page break is an explicit failure.

## Preserved boundaries

These are behavioral decisions only. They do not freeze API, schema, or storage; do not authorize code, tests, CI, builds, APKs, PRs, or merges; and do not claim test evidence exists. IG-08 remains **OPEN — not passed** pending the remaining rows, owner reconciliation, and gate evidence. `CH-L1` remains `PHASE HOLD`; `PF-E6` remains `CONDITIONAL / PROVISIONAL`; `REQ-Q-005` remains `PROPOSED`; `REQ-TEXT-005` remains contract-only; and `MS-072` remains open.
