# Document Identity & Relationship Contract Proposal — DIR-DC-001

**Version:** 0.1 | **Date:** 2026-11-30 | **Status:** PROJECT-OWNER APPROVED DESIGN BASELINE — IMPLEMENTATION NOT AUTHORIZED

## 1. Authority and scope

This proposal consolidates the owner-approved normalized ownership map, E7 product requirements and Document Core source findings. It is a conceptual/design contract only; it does not approve physical schemas, APIs, ID libraries, migrations, implementation or execution.

Controlling decisions:
- DC-ADM-001: Core is the sole final accept/reject authority for each immutable candidate; E1–E7 retain domain validation; Persistence stores only the exact Core-admitted candidate.
- Normalized ownership map: Core owns Document/Page identity and Page order; E7 owns document-scoped Question/Part identity, hierarchy, semantic order, content membership/order and grade meaning; E6 owns AssetId, metadata/bytes/lifecycle and normalized owner-to-asset reference records; E1 owns page-space/placement/interaction; Page Flow owns pagination/reflow and page-bound fragments.
- E7 product requirements: structured questions and explicit parent/child relationships; interleaved heterogeneous content blocks and multiple images; optional integer-only marks; optional configurable numbering.

## 2. Corrected canonical conceptual graph

Questions are document-scoped semantic entities, not children owned by Pages. Pages contain page-bound placements/fragments that refer to semantic Questions/Parts. One Question may span multiple Pages; one Page may host fragments from multiple Questions.

```text
Document Core aggregate
├── Document identity and metadata
├── Ordered Pages
│   └── Page-bound placements / visual fragments
│       └── references to E7 Question / Part / content owners
└── E7 document-scoped semantic collection
    └── Logical Questions (explicit semantic order)
        ├── parent/child Question or Part relationships
        ├── ordered heterogeneous content blocks
        │   └── E6-owned Asset references where applicable
        └── optional grade/mark ownership on Question or Part
```

The older §16.1 sketch in the working audit that nests Questions beneath Pages is superseded by this normalized graph. Its separation of semantic identity from visual fragments remains valid.

Terminology: Semantic Question/Part/Content Block (E7); Page Placement/Visual Fragment (E1/Page Flow); typed payload (E2–E5); Asset and normalized asset-reference record (E6); Document/Page (Core).

## 3. Non-negotiable identity invariants

1. IDs are opaque, immutable and independent of labels, numbering, filenames, page/array indexes, coordinates and editor sessions.
2. Document identity survives metadata edits, save/reopen and same-record restore.
3. Page identity is independent of page order and survives reorder/reflow unless the Page itself is deleted/recreated.
4. Question/Part identity and parent-child links survive edit, reorder, page transfer, pagination, reflow and save/reopen.
5. Content-block identity, membership and semantic order survive visual reflow.
6. Visual Fragment identity never substitutes for Question/Part identity. A fragment may be regenerated only if durable external references/history are safely preserved or remapped.
7. Every grade/mark belongs to exactly one E7 Question or Part, never to a Page, Fragment, index, displayed number or coordinate.
8. Asset identity is E6-owned and independent of paths, filenames and Question/Fragment IDs. Core does not create a second asset registry.
9. References resolve to exactly one valid owner. Duplicate IDs, dangling references, invalid parent links and cross-document aliases are not silently accepted.
10. Rejected/stale mutations leave the previous accepted graph and all grade/asset relationships unchanged.
11. Restore preserves identities for the same document record. Import-as-content and duplication create destination-owned identities and remap references.
12. Ambiguous legacy values/provenance are preserved or explicitly rejected/quarantined; no positional or semantic guess is silently promoted to canonical data.

## 4. Ownership and validation

| Entity / relationship | Owner | Core responsibility / boundary |
|---|---|---|
| Document | Core | Stable identity, root aggregate and graph integrity |
| Page | Core | Stable identity, membership, uniqueness and explicit Page order; E1 owns geometry; Page Flow owns pagination |
| Question / Part | E7 | Core validates uniqueness, ownership and references; E7 defines semantics/hierarchy |
| Content block membership/order | E7 | Core validates graph consistency; E2–E5 own payload meaning; E6 owns asset reference records |
| Page placement / fragment | E1 / Page Flow | Core validates page and semantic-owner references; no redefinition of semantic IDs |
| Grade/mark | E7 | Core validates owner link; E7 owns grade meaning and policy |
| Asset / normalized asset-reference record | E6 | Core validates document-side references against E6 result; no duplicate registry |
| Typed payload | E2–E5 | Core validates envelope/version and graph references; domain owner validates meaning |
| Revision | Persistence | Core binds expected revision to admission; Persistence owns generation/sequence and durable concurrency |

## 5. Recommended ID scopes and issuers — owner approval requested

Recommendation: opaque collision-resistant IDs; do not encode mutable semantic/display meaning and do not mandate UUID/ULID or a particular library.

| ID | Recommended uniqueness scope | Issuer | Stability |
|---|---|---|---|
| Document | Application-wide document-record namespace | Document creation authority under Core boundary | New independent record gets new ID; same-record restore preserves |
| Page | Within owning Document | Core | Preserve through reorder/reflow |
| Question | Within owning Document across all hierarchy levels | E7 | Preserve through edits, page moves and reflow |
| Part | Within owning Document, with explicit parent Question | E7 | Preserve while semantic Part exists |
| Content Block | Within owning Document, with explicit Question/Part owner | E7 | Preserve through reorder/layout |
| Grade Record, if selected | Within owning Document | E7 | Never shared across copied owners |
| Fragment/Placement | Page Flow/E1 namespace per their contract | Page Flow/E1 | May regenerate only with safe reference remapping |
| Asset | E6 accepted asset namespace | E6 | Per E6 restore/copy/reference rules |

Core validates document-graph uniqueness and declared entity namespace. E7/E6/E1/Page Flow issue IDs for their own entities; Core must not mint them. Exact encoding, entropy/library, namespace prefixes and index representation remain open.

## 6. Canonical semantic order — owner approval requested

Recommendation: explicit persisted ordered relations for Pages (Core), Questions (E7), Parts/child questions (E7), and heterogeneous content blocks (E7). The sequence is independent of page assignment, y-coordinate, fragment index and displayed numbering. Page Flow consumes semantic order and produces fragments; numbering is a projection of E7 order plus numbering policy.

This requires a deterministic ordered representation but does not select integer positions, fractional/rank keys, linked ordering or an algorithm. It does not approve a manual-reorder UI feature. Legacy order derived from page/element sequence may be promoted only under a versioned deterministic compatibility rule; ambiguity means preserve/quarantine, not invent.

## 7. Grade/mark ownership and historical safety

Fixed E7 product requirements: marks optional; integer-only; question- and part-level; partial marks; manual or requested automatic allocation; section/exam totals; configurable exam total; practice/non-scored exclusion; no negative marks. Mark changes do not change identity/content. Totals derive from accepted owner marks and approved grading rules.

Recommendation: each mark is stored exactly once against its semantic owner. A separate Grade Record entity/ID is optional pending E7/owner decision; typed mark fields embedded in Question/Part are acceptable if they preserve stable ownership and integrity. A separate Grade Record must have its own identity and exactly one Question-or-Part owner.

Open: simultaneous aggregate Question mark plus independently marked Parts and anti-double-counting; unset vs zero; allocation provenance/policy version; Grade Record entity vs embedded typed values; copy/import value policy; deletion/undo retention.

Legacy rules:
- Preserve the complete positional `questionGrades` list, ordering and null entries where present.
- Preserve raw `sideLabelLeft`/`sideLabelRight` strings; they may be arbitrary text, not numeric marks.
- Never map a positional value to a Question solely because current order/index appears to match.
- Map only when provenance proves an unambiguous owner; otherwise preserve source and surface for review.
- Do not delete legacy data until transfer, consistency checks and rollback/recovery are proven.

## 8. Restore, import, copy and duplicate

| Operation | Document ID | Page/Question/Part/Block IDs | Grades | Assets |
|---|---|---|---|---|
| Restore same record | Preserve | Preserve | Preserve exactly | Preserve AssetIds; E6 resolves |
| Same-ID restore conflict | No silent overwrite/merge; explicit outcome | Replace preserves; recover-as-copy remaps all owned IDs | Preserve owner links; copy-value policy open | E6 collision/share policy |
| Replace content from embedded project | Preserve destination | New destination IDs and full remap | Preserve only when mapping is proven and policy permits | E6 policy |
| Append/insert content | Preserve destination | New destination IDs and full remap | Explicit grade-import policy | E6 policy |
| Import as new / duplicate document | New | New IDs for all document-owned entities | New grade identity/owners; value policy open | E6 decides share/copy |
| Duplicate Question/Part | Preserve destination | New Question/Part/Block IDs | Never share grade identity; value policy open | E6 decides |

Every copy/import builds a complete old→new ID map before commit and rewrites parent/child, block-owner, fragment-owner, grade-owner, page-placement and cross-owner references. Retry of the same operation is idempotent.

Owner decisions still open: same-ID restore conflict choice; grade import/duplicate values; provenance fields; E6 asset sharing/copy; which import/duplicate operations are in product scope.

## 9. Deletion, retention and undo/history

Invariant: deletion cannot silently reassign identities, marks or asset references. Accepted state cannot contain orphan grade owners or dangling required references.

Recommendation: semantic deletion is explicit; dependent Parts/Blocks/Grades/Placements are reconciled in one accepted mutation. Deleting a Page must not implicitly delete a document-scoped Question that has content/placements elsewhere.

Open: hard delete vs tombstone/archive; retention duration; final-fragment deletion; page deletion when semantic questions span pages; history asset pinning; ID reuse (recommendation: never reuse within a document generation).

## 10. Legacy compatibility and migration evidence

Source findings: current ExamPage has no stable Page ID; page order is array position. Logical Question is partial optional `questionGroupId` plus visual IDs/segment metadata; no first-class Part model is evidenced. Inspected editor order is reconstructed from page-array order and y-position. Historical Git source contains positional `questionGrades` serialized as `question_grades`; side labels are strings. Backup restore preserves payload IDs under the same Document ID; embedded-project import replaces content under the active destination ID and may carry source question/group IDs.

Migration must use authentic provenance-backed DB/document/backup samples; distinguish restore/replace/append/import-as-new/duplicate; preserve valid source IDs; generate new IDs only under deterministic versioned rules; retain ambiguous grades/side labels and provenance; keep DB version separate from document schema/canonicalization; be idempotent/retry-safe/recoverable; and preserve original data until verified transfer and rollback. No concrete migration or supported-history range is approved.

## 11. Proof obligations — specification only

DIR-01 Document/Page identity across metadata edit, save/reopen and restore.  
DIR-02 Page ID independent of order.  
DIR-03 Question/Part identity and parent links survive edit/reorder/move/reflow.  
DIR-04 Duplicate IDs, cross-document aliases and dangling owners rejected.  
DIR-05 Fragment regeneration preserves semantic IDs and remaps durable references.  
DIR-06 Explicit semantic order survives save/reopen independent of layout.  
DIR-07 Grade owner survives reorder/move/reflow/restore.  
DIR-08 Optional integer-only marks; decimal/negative rejected; totals integer-derived.  
DIR-09 Aggregate/Part coexistence and non-scored behavior follow approved E7 policy.  
DIR-10 Copy/import remaps all destination IDs/references without source aliasing.  
DIR-11 Same-record restore preserves IDs; conflicts follow explicit policy.  
DIR-12 Delete/undo/redo leaves no orphan grades or dangling refs.  
DIR-13 E6 AssetIds and normalized reference records remain consistent.  
DIR-14 Legacy grades/side labels preserved; ambiguous mappings not guessed.  
DIR-15 Repeated open/save/migration idempotent; source preserved until verified.  
DIR-16 Unsupported/ambiguous identity/schema follows explicit BLOCKED/REJECTED/compatibility policy.

These are specifications only, not authored or executed tests.

## 12. Consolidated owner decisions requested

1. Approve or revise the recommended ID scopes/issuers in §5.
2. Approve explicit persisted semantic order in §6 without choosing a physical rank algorithm.
3. Choose Grade Record representation and settle aggregate-vs-Part coexistence.
4. Set grade-value defaults for copy/duplicate/import.
5. Set same-ID restore conflict behavior (replace or recover-as-copy; no silent merge).
6. Set semantic deletion/retention and Page-delete behavior when Questions span Pages.
7. Approve legacy preservation boundaries; authentic samples remain mandatory before migration mapping/support claims.
8. Confirm whether import provenance is mandatory and which operation types are in release scope.

Owner approval freezes design policy only. Physical schema, APIs, migration, code, tests, CI, builds, APK and runtime verification require separate approval/authorization.

## 13. Disposition

Document Core remains OPEN; L1/L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. C-L2-B remains OPEN. No transition to Command & History.


## 12.1 Recommended owner defaults for efficient disposition

To avoid leaving the owner with an unprioritized list of alternatives, the engineering recommendation is:

1. **ID scopes:** approve the §5 scopes as written: Document ID application-wide; Core Page IDs and E7 Question/Part/Content Block IDs unique within the owning Document (Parts still carry explicit parent IDs); E6 Asset IDs in the E6 namespace; fragment/placement IDs under E1/Page Flow. All opaque and owner-issued. This gives deterministic document-graph validation without imposing a global registry for every domain object.
2. **Order:** approve explicit persisted order for Pages, Questions, Parts and content blocks. Defer the physical rank/position algorithm and manual-reorder UI decision.
3. **Grade representation:** for release-one, prefer one optional typed integer mark owned directly by its Question or Part, rather than a separate Grade Record entity/ID, unless E7 demonstrates a concrete independent lifecycle/audit need. A question uses either its own aggregate mark or the sum of its marked Parts under an explicit grading mode; do not count both simultaneously by default. Keep marks optional, integer-only and non-negative.
4. **Copy/import values:** duplicate a Question/document with its mark allocations copied as initial assessment-design values, but issue new Question/Part IDs and never share grade-record identity. For import into an existing document, preserve marks only when source owner mapping is unambiguous; otherwise preserve source values for review rather than guessing. This concerns marks assigned to exam questions, not learner result records.
5. **Same-ID restore conflict:** offer explicit replace-existing or recover-as-independent-copy. Do not silently overwrite, merge or create a second record with the same ID.
6. **Deletion:** delete a semantic Question/Part and its owned mark/content relationships through one accepted mutation; retain the prior accepted state through the approved history/undo mechanism. Do not introduce permanent tombstones unless a demonstrated cross-reference/retention requirement needs them. Deleting a Page removes its placements; if it would leave a Question without any valid placement, require an explicit move, retain-orphan or delete decision rather than silently deleting the semantic Question.
7. **Provenance:** require source Document ID (when present), operation ID, origin/source kind, timestamp and mapping/compatibility version for restore/import/duplicate operations. This is recommended audit metadata, not a substitute for source authenticity.
8. **Operation scope:** keep current backup restore and embedded-project replace-content semantics distinct. Append/insert and duplicate/import-as-new may be specified as safe operation contracts, but their UI/product availability remains separately approved.

These are recommendations for owner approval, not decisions made by the audit. E6 retains final authority over asset sharing/copy and lifecycle; E7 retains final authority over grading semantics and Question/Part contracts.


## 14. Project-owner approval — Round 2 (2026-11-30)

The project owner, **Mohammed Abdulhakim Al-Awlaki**, explicitly approved all eight recommendations in §12.1 as one design package. This section records the approved defaults and supersedes the earlier "owner approval requested" / "proposed" disposition for those eight items.

1. **ID scopes and issuers — APPROVED:** Document ID is unique at application level. Page IDs (Core) and Question/Part/Content Block IDs (E7) are unique within the owning Document. E6 Asset IDs remain in the E6 namespace. Fragment/Placement IDs remain under E1/Page Flow. IDs are opaque and issued by their owning authority.
2. **Semantic order — APPROVED:** Persist explicit order for Pages, Questions, Parts/child questions and heterogeneous content blocks, independently of page assignment, coordinates, fragment index and displayed numbering. The physical rank/order algorithm and manual-reorder UI are not selected by this approval.
3. **Grade representation — APPROVED:** Prefer an optional typed integer mark owned directly by its Question or Part; do not introduce a separate Grade Record entity/ID by default. A Question uses either its own aggregate mark or the sum of marked Parts under an explicit grading mode; do not count both simultaneously by default. Marks remain optional, integer-only and non-negative.
4. **Copy/import mark values — APPROVED:** Duplicate Question/document operations copy mark allocations as initial assessment-design values while issuing new semantic IDs and never sharing grade-record identity. Import into an existing document preserves marks only where source-owner mapping is unambiguous; otherwise source values are preserved for review, not guessed.
5. **Same-ID restore conflict — APPROVED:** The outcome must be explicit: replace the existing record or recover as an independent copy with remapped owned IDs. No silent overwrite, merge or duplicate same-ID record.
6. **Deletion — APPROVED:** Delete semantic Question/Part and its owned mark/content relationships through one accepted mutation; retain the prior accepted state through the approved history/undo mechanism. No permanent tombstone by default. Deleting a Page removes its placements; if a Question would be left without a valid placement, require an explicit move, retain-orphan or delete decision.
7. **Operation provenance — APPROVED:** Restore/import/duplicate operations record source Document ID when present, operation ID, origin/source kind, timestamp and mapping/compatibility version. This is audit metadata, not proof of authentic source provenance.
8. **Operation scope — APPROVED:** Keep backup restore and embedded-project replace-content semantics distinct. Append/insert and duplicate/import-as-new may be specified as safe operation contracts, but their UI/product availability remains separately approved.

### Approval boundary and unresolved technical evidence

This approval freezes the conceptual identity/relationship policy only. It does not select a concrete ID encoding/library, rank-key algorithm, physical schema, API, migration algorithm or UI workflow. E1/E6/E7/Page Flow retain their domain contracts and implementation evidence obligations. DIR-01…DIR-16 remain specification proof obligations; none is claimed authored or executed by this approval.

**Disposition:** DIR-DC-001 is **APPROVED — DESIGN BASELINE**. C-L2-B remains **OPEN** pending production identity integration and proof. Document Core remains OPEN (L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE). No implementation, tests, CI, build, migration, APK or runtime work is authorized.
