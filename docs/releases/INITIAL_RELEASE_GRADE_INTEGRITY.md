# Initial Release — Grade Integrity Contract

**Date:** 2026-12-03  
**Branch:** `release/initial-exam-ready-2026-12-03`  
**Status:** owner-approved outcome; technical contract to be implemented and verified on this isolated release branch  
**Source of issue history:** `docs/grades-investigation-document-core-handoff.md` on `main`, plus Document Core audit §§21–22 on `phase-2-engine-map`.

## 1. Mandatory outcomes

Both grade issues are release blockers, not deferred full-version work:

1. A grade/value entered while creating a new question must not disappear when the question is first created, edited, reflowed, saved, or reopened.
2. Grade ownership must follow the same logical question through page redistribution, visual-fragment regeneration, question reordering, deletion, backup restore, and document reopen. A list index, page index, vertical coordinate, or current visual position must never be the grade's identity.

## 2. Evidence found on the release branch

Static inspection of the isolated branch confirms:

- `ExamElement.questionGroupId` is optional. The editor currently uses `questionGroupId ?? id` as a grouping key and regenerates visual element IDs during question rebuild.
- There is no first-class canonical logical-question record in `lib/models/exam_document.dart`.
- `sideLabelLeft` and `sideLabelRight` are generic strings on visual elements and are not typed grade records.
- The current `ExamSheetSettings` model does not declare `questionGrades` or `questionGradeLabels`; unknown settings keys are not explicitly retained by the current typed round-trip.
- The fallback new-question branch in `_edit()` omits `sideLabelLeft`, although the ordinary add path appears to insert the element before editing and usually follows the existing-group branch.

These are source-level observations. The reported ordinary-create loss has not yet been reproduced at runtime.

## 3. Required data contract

The implementation must establish a stable logical-question identity that is distinct from transient visual-element identity. Every visual fragment of a logical question must refer to that same identity. The identity is assigned once when a logical question is created or imported and must survive edits and reflow.

Grade data must be stored in a typed record keyed by that stable logical-question identity. Grade values must not be stored as a positional list or inferred from the order of the current visual elements. Reordering or moving a question must not change the grade association.

The editor's generic side-label strings remain independent content fields. They must be preserved byte-for-byte/string-for-string and must not be silently reinterpreted as numeric grades.

## 4. Legacy compatibility and non-destructive migration

- Preserve every legacy positional grade value, including order and null entries, as unresolved legacy data until a trustworthy mapping is available.
- Never map a legacy positional grade to a current question solely because their current indexes match.
- Preserve historical `sideLabelLeft` and `sideLabelRight` values as text; do not coerce them to numbers.
- If a legacy grade cannot be linked to a question with reliable source evidence, retain it and mark it unresolved rather than dropping it or assigning it to the wrong question.
- Existing documents must continue to open. A save/reopen cycle must not erase unknown grade-related settings or legacy grade payloads.
- Document schema migration must be explicit and repeatable; SQLite database versioning and document JSON schema versioning must remain separate.

## 5. Question creation-path correction

All question-creation branches must carry the complete edit result, including both side labels and the canonical question identity. The fallback branch omission of `sideLabelLeft` must be corrected. The ordinary create flow must also receive a regression test that proves the entered value is retained immediately, without reopening the question and re-entering it.

## 6. Required acceptance tests

1. Create a new question, enter grade-related data and both side labels, save, and assert all values persist immediately.
2. Edit an existing question and assert its grade remains attached to the same logical question.
3. Reflow/rebuild visual fragments and assert grade ownership and question identity remain unchanged.
4. Reorder questions and assert each grade follows its question, not its former index.
5. Delete one question and assert only that question's grade follows the explicitly defined deletion policy; neighboring grades do not shift.
6. Save, close, reopen, and assert exact grade/question associations.
7. Round-trip legacy positional grade arrays including nulls and arbitrary side-label strings without loss or speculative reassignment.
8. Restore/import a document and verify identity/reference integrity and collision handling.

## 7. Implementation boundary

Work only on the isolated initial-release branch. Do not modify `main`, `phase-2-engine-map`, or the legacy reference repository. Do not claim the defect is fixed until the tests pass and an Android build/device check confirms the workflow. The approved full-product Document Core contract remains authoritative; this release implementation must be compatible with it and must not create a competing source of truth.
