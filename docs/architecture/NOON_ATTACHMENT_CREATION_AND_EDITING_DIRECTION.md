# NOON — Attachment Creation and Editing Direction

**Status:** Design direction draft — awaiting owner review  
**Scope:** Creation and editing flow for the `Table` and `Matching (صل)` question attachments  
**Branch:** `development/e1`  
**Implementation status:** Documentation only. This document does not authorize or record a code change.

## 1. Objective

Restore the former narrow creation window as the entry point for creating a new `Table` or `Matching (صل)` attachment, then transition the user into the current editor interface for full editing, formatting, and live visual inspection.

The narrow window is for initial creation. It is not intended to replace the current editor or become the full editing workspace.

A core visual requirement is that the attachment's appearance in the editor must match its appearance on the external exam board/panel.

## 2. Creation-to-editing flow

For a new attachment:

1. The user chooses to add either `Table` or `Matching (صل)`.
2. The former narrow creation window is shown.
3. The user defines the initial structure using the creation controls applicable to the selected type.
4. After successful creation, the narrow window closes.
5. The current editor interface opens automatically on the newly created attachment.
6. The user continues editing and formatting the attachment in the current editor.

This restores the old window's creation role only. It does not roll back the current editor design.

## 3. Current editor as the full workspace

The current editor remains the primary workspace after initial creation. It must support the relevant editing and formatting operations, including:

- Editing cell content.
- Editing table row and column structure.
- Formatting individual cells.
- Changing cell backgrounds.
- Adjusting supported borders and other existing cell formatting.
- Configuring outer spacing.
- Seeing formatting changes in the editor as they are made.
- Adding independent paragraphs below the table.

The distinction between adding a row inside a table and adding a separate paragraph below the table must remain explicit.

## 4. Matching (صل) structure and behavior

### 4.1 Two-column table structure

A Matching attachment is based on a two-column table:

- **Column A / العمود ألف:** prompts or items to be matched.
- **Column B / العمود باء:** corresponding choices or answers.

The number of rows is configurable. A two-column, five-row table is the example shown in the supplied video explanation, not a mandatory default unless separately approved.

### 4.2 Outer spacing is a cell-formatting property

The supplied video demonstrates creating the visual separation between the two columns by applying **outer spacing** to selected cells. The gap is the visual result of this outer-spacing property; it is not an independent decorative divider.

The editor must support:

- Outer spacing by direction, including Right and Left.
- Independently specified values for the supported directions.
- Applying spacing to the selected cell(s), rather than treating it only as a global fixed gap.
- Immediate visual feedback while editing.
- Persistence and restoration of the spacing values.

Do not substitute any of the following for actual outer spacing:

- Merely increasing a column's width.
- Merely hiding the border between columns.
- Adding an unrelated decorative separator.
- Hard-coding a fixed central gap that is disconnected from cell formatting.

### 4.3 Video example — illustrative values and cells

The supplied explanation describes this sequence:

1. Create a table with two columns and five rows.
2. Select cell A2 and apply outer spacing from the Right with a value of 100.
3. Select cell A1 and apply outer spacing from the Left to increase the separation.
4. Select cell B1 and change its background.
5. Enter the headings `العمود ألف` and `العمود باء`.
6. Add separate paragraphs below the table when needed.

The value `100` is an example explicitly mentioned for the first operation. It is **not** an approved default. The video explanation does not establish the unit of measurement, nor does it specify the second spacing value or the chosen background color. These must not be invented.

The A1/A2/B1 references are retained as stated in the explanation; their exact mapping to the app's internal cell-addressing convention must be verified rather than assumed.

## 5. Cell formatting and content

The editor must allow the user to format cells independently where supported, including:

- Changing a cell's background.
- Entering and editing the two column headings.
- Entering and editing the remaining cell content.
- Preserving each cell's formatting when the attachment is closed and reopened.

No particular heading background color is prescribed by the video.

## 6. Visual parity between editor and external board

**This is a required acceptance criterion, not an optional preview enhancement.**

The visible attachment in the current editor must match the attachment shown on the external exam board/panel. The parity requirement includes, where applicable:

- Cell, row, and column dimensions.
- Outer spacing and the resulting central gap.
- Backgrounds.
- Borders.
- Text content and text formatting.
- Alignment and content ordering.

The editor must not show a simplified or approximate representation that produces a different final appearance on the external board.

The editor and external board should render from the same authoritative attachment data and formatting semantics, avoiding separate implementations that drift visually.

## 7. Persistence and restoration

The complete attachment state must survive saving, closing, and reopening. This includes:

- Row and column structure.
- Cell content.
- Per-cell background formatting.
- Outer-spacing directions and values.
- Borders and other supported formatting.
- Independent paragraphs added below the table.

After reopening, the editor and external board must reproduce the same appearance and formatting state.

## 8. Architectural constraints

- Keep the existing specialized Table and Matching editing experiences within the established shared editing architecture.
- Do not introduce a new top-level engine solely to implement this flow.
- Keep attachment data and formatting in their appropriate data models.
- Use the same authoritative formatting data for editor and external-board rendering.
- Preserve the existing Command & History / S2 responsibility for document saving; do not duplicate the save mechanism inside the attachment window.
- This design direction does not authorize changes to protected models, core contracts, or previously frozen areas without explicit approval.

## 9. Open points — not yet decided

The following details remain unresolved and must be presented to the project owner before implementation where they affect behavior or contracts:

1. Whether the restored narrow creation window uses the same shell for both Table and Matching, with type-specific controls.
2. The exact UI entry point for outer-spacing controls in the current editor.
3. The canonical outer-spacing unit and conversion rules.
4. Which directions are available for each cell and how they interact with page direction.
5. Expected behavior at page boundaries and when a table flows across pages.
6. Any confirmation behavior required when adding paragraphs below a table.
7. The exact cell-addressing convention corresponding to the A1/A2/B1 labels in the video explanation.

No values or behaviors should be inferred where the supplied explanation is silent.

## 10. Batch 4 status and acceptance

Batch 4 remains **open**. The successful CI run alone does not establish that the newly clarified functional and visual requirements are met.

Before Batch 4 can be closed, verification must demonstrate:

- The former narrow window is restored for new Table and Matching attachments.
- Successful creation transitions to the current editor and opens the new attachment.
- Matching supports real per-cell outer spacing.
- The central visual gap is produced by that spacing behavior.
- Cell formatting and content are visible live in the editor.
- Editor appearance matches the external board/panel.
- Saving and reopening preserve the complete formatting state.
- Adding a paragraph below the table is distinct from adding a table row.
- Relevant automated tests and CI checks pass.

**Batch 5 must not begin until Batch 4's requirements are implemented, verified, and explicitly accepted by the project owner.**

---

*This document records the consolidated design direction from the project owner's discussion and the supplied video explanation. It is a design document, not an implementation report or approval to modify code.*
