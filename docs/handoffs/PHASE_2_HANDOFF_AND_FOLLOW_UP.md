# NOON — Phase 2 Handoff and Follow-up

**Document status:** Active handoff / execution tracker  
**Prepared:** 2026-12-31  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Working branch:** `phase-2/implementation-clean`  
**Current branch HEAD at handoff:** `19aea7f7db48fb2b1009bd3e1c4c1f0c3bb9ef6d`

> This document separates completed work, work currently in progress, and the next required actions. A CI success is not equivalent to device acceptance, and completing A1/A2 does not automatically close the separate Batch 4 direction document.

---

## 1. Executive status

| Workstream | Current status | Closure condition |
|---|---|---|
| Phase 2 — shared attachment-sheet SafeArea fix (Stage B) | CI #2296 was reported successful by the project owner | Already accepted as successful at CI level; device testing is not claimed here |
| A2 — Table editor | Implementation changes are on the working branch; CI #2317 is still running | CI fully green, device test accepted, and remaining requirement coverage reviewed |
| A1 — Matching (صل) editor | Not yet closed; implementation/verification remains the next separate workstream | Implement and verify its own requirements, including logical-pixel spacing |
| Phase 2 overall | Open | A1 and A2 both closed, acceptance checks complete, and final scope review passed |
| Batch 4 — attachment creation/editing direction | Separate design document; explicitly still open | Its own requirements implemented, verified, and explicitly accepted by the project owner |

## 2. Previous work — completed or established

### 2.1 SafeArea in the attachment-management sheet (Stage B)

The change was limited to the attachment-management sheet:
- SafeArea was applied to both the opaque and regular content branches.
- Bottom keyboard insets are handled through the sheet's animated padding.
- The global system-bar configuration was not changed.
- The sheet's save, exit-confirmation, and dismissal behavior was not intentionally changed.

The project owner confirmed CI run **#2296** as successful:
https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/53004169160

This is a CI acceptance record, not a claim that the change was independently tested on the owner's phone.

### 2.2 Requirements baseline

The functional requirements baseline is:
`docs/architecture/PHASE-2_MATCHING_AND_TABLE_EDITORS_FUNCTIONAL_REQUIREMENTS.md`

It keeps the two editing experiences distinct. Do not introduce a shared renderer/grid or merge their data models as a shortcut.

Relevant frozen exclusions and constraints remain in force:
- Do not reintroduce the three excluded Table image capabilities: importing images from camera/device, resizing/repositioning images, or image backgrounds/captions.
- Backup/restore remains frozen for v1.
- Multi-part questions spanning pages remain excluded from v1.
- Do not modify protected contracts or storage models outside the approved scope.
- The attachment-management sheet continues to expose only the approved Table and Matching choices.

---

## 3. Current work — A2, Table editor

### 3.1 Implementation branch and latest commit

- Branch: `phase-2/implementation-clean`
- Latest commit: `19aea7f7db48fb2b1009bd3e1c4c1f0c3bb9ef6d`
- Commit message: `fix(table editor): apply formatting to the selected scope`
- Commit:
  https://github.com/mmnmmn3232-stack/exam-editor-pro-build/commit/19aea7f7db48fb2b1009bd3e1c4c1f0c3bb9ef6d

The implementation currently includes:
- Optional per-cell background, bold, and italic formatting data, with compatibility handling for older payloads.
- Formatting state carried through row/column insertion and deletion.
- Selection scopes for cell, row, column, and whole table.
- Background formatting, including clearing a background, and bold/italic formatting.
- Selected-scope visual indication.
- Table renderer support for the stored formatting.
- Text measurement that accounts for bold/italic cell content.
- Automated tests for formatting operations and legacy payload compatibility.

The latest corrective commit addresses application of formatting to the selected scope after a failing test exposed that the selected cell's background was not being persisted as expected.

### 3.2 Latest CI state at handoff

CI run **#2317**:
https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/53010133483

Last observed state:
- Analyze: passed.
- Test: passed.
- Build APK: in progress.
- Upload release APK: pending.

**Do not mark A2 CI as passed until Build APK and Upload release APK both complete successfully.** If either fails, inspect the failing step, fix only the demonstrated cause, commit the correction, and verify the new run.

### 3.3 A2 acceptance still required

After the full CI run succeeds:
1. Confirm the APK artifact is available from the successful run.
2. Have the project owner install and practically test that build on the target phone.
3. Verify at minimum: create/open a table, edit cell content, select cell/row/column/table, apply and clear backgrounds, apply bold/italic, insert and delete columns, save, close, reopen, and confirm formatting persists.
4. Review the A2 requirements line by line against implementation and tests.
5. Explicitly record any uncovered or conditional requirement rather than silently treating it as complete.

Known coverage items that must be checked before A2 closure:
- Whether the conditional saved-image-in-template path is supported by the existing template flow. Do not implement excluded image capabilities.
- Whether adding content below the table is supported as a separate content item where required, rather than being confused with adding a table row.
- Whether the small-screen editor layout remains usable with the formatting controls in the scrollable content region.

A successful automated build does not replace the practical device test. The assistant must not claim to have tested on the owner's phone; only the owner's reported result can establish that acceptance.

---

## 4. Next workstream — A1, Matching (صل) editor

A1 is separate from A2. Do not combine their implementation, data models, renderers, or acceptance results.

A1 must be implemented and verified against the Matching section of the approved requirements baseline. In particular:
- Preserve the two-column matching-table structure and configurable rows.
- Support per-cell outer spacing by direction, with independently stored values and correct persistence/restoration.
- Do not fake outer spacing by widening columns, hiding borders, adding decorative separators, or hard-coding a central gap.
- Keep headings, cell content, and any independent paragraphs below the table distinct.
- Preserve live visual feedback and the required editor/external-board visual parity where that requirement applies.

### 4.1 Measurement unit — settled project decision

The canonical unit for spacing in the NOON / «صِل» editor is **Flutter logical pixels (dp / logical pixels)**.

Therefore:
- A requirement value of `100` means **100 Flutter logical pixels**.
- Do not reinterpret it as physical screen pixels.
- Do not introduce a second unit or an undocumented conversion.
- Persist and restore values consistently using this canonical unit.

This later project decision supersedes the older draft wording that said the unit was unresolved. Update the relevant design/requirements documentation when appropriate; do not let the stale wording block A1.

### 4.2 A1 closure gate

A1 is not closed merely because its screen opens or its CI passes. It requires:
- Automated tests for direction-specific spacing, selection/application scope, persistence, and restoration.
- CI success including Analyze, Test, Build APK, and artifact upload.
- Practical device acceptance by the project owner.
- Visual comparison against the expected external-board appearance, where applicable.

---

## 5. Separate track — Batch 4 direction document

Reference:
`docs/architecture/NOON_ATTACHMENT_CREATION_AND_EDITING_DIRECTION.md`

https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/development/e1/docs/architecture/NOON_ATTACHMENT_CREATION_AND_EDITING_DIRECTION.md

This is a **separate design-direction document**, not the A2 implementation checklist and not proof of work already completed. Its current text explicitly says Batch 4 is open and Batch 5 must not begin until Batch 4 is implemented, verified, and accepted.

Its additional scope includes:
- Restoring the former narrow creation window for new Table and Matching attachments.
- Closing that creation window after successful creation and automatically opening the current specialized editor on the new attachment.
- Real per-cell outer spacing for Matching.
- Live editing feedback and visual parity between the editor and the external exam board/panel.
- Complete persistence/restoration of the attachment state.
- Adding independent paragraphs below a table separately from inserting table rows.

The document also lists unresolved behavior/design points. These must be reviewed and decided by the project owner before implementation wherever they affect behavior or contracts. Do not silently infer unspecified behaviors.

**Relationship to Phase 2:** A2 completion does not close Batch 4. A1/A2 completion also does not automatically close Batch 4. Some implementation may satisfy overlapping requirements, but Batch 4 needs its own requirement-by-requirement evidence and explicit owner acceptance.

---

## 6. Ordered execution plan from this handoff

1. **Finish CI #2317.** Confirm Build APK and Upload release APK.
2. **A2 practical test.** Provide the successful APK to the project owner; record the actual device-test result and any defects.
3. **A2 gap review.** Reconcile every A2 requirement with code, automated evidence, and device acceptance. Resolve or explicitly list any remaining gaps.
4. **Close A2 only after acceptance.** Record the accepted commit and CI run.
5. **Implement A1 independently.** Use Flutter logical pixels as the canonical spacing unit; do not modify A2 or shared architecture unnecessarily.
6. **Verify A1.** Automated tests, complete CI, and practical device acceptance.
7. **Close Phase 2.** Only after both A1 and A2 meet their closure gates and the final scope review is complete.
8. **Handle Batch 4 as a distinct follow-on track.** Review its open decisions, obtain owner decisions, implement its scope, test it, and obtain explicit owner acceptance. Do not label it closed based solely on Phase 2 closure.
9. **Do not start Batch 5** until Batch 4 is implemented, verified, and explicitly accepted by the project owner, as required by the direction document.

## 7. Reporting rules

For each subsequent update, report:
- Exact branch and commit SHA.
- Exact CI run URL and the status of Analyze, Test, Build APK, and Upload APK.
- What changed and which requirement it satisfies.
- What remains unimplemented, unverified, or awaiting the project owner's practical test.
- Whether the update closes a sub-workstream, Phase 2, or neither.

Never conflate:
- CI success with device acceptance.
- A2 closure with A1 closure.
- Phase 2 closure with Batch 4 closure.
- A design direction with implementation authorization.
- A reported test result with a test that the assistant actually performed.

---

**Current handoff point:** Continue with CI #2317. The next decision is whether the complete CI run succeeds; after that, proceed to A2 practical acceptance and gap review. No Phase 2 or Batch 4 closure is recorded by this document.
