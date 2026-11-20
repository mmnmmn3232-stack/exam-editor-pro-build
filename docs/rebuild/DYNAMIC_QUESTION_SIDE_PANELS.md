# Dynamic question side panels

## Rendering architecture

The six cyan side panels in the filled reference are not part of the page background.
They are rendered as two independent vector capsules for each logical question group
by `QuestionSidePanelsPainter`. The page layout remains the source of truth for each
question's vertical position and measured height.

The question body is rendered in the central text column. The side panels are painted
in a separate page-level layer, below the editable question content and above the
stationery template. This keeps them independent from the background and prevents
their geometry from being coupled to the text row widget.

## Reference calibration

The outline color is uniform across both sides and every capsule: `#5B7397`.

Source: `307974.jpg` (1091 x 1536 px), mapped to a 595 x 842 logical A4 page.

| Property | Left panel | Right panel |
|---|---:|---:|
| Outer X | 42.54 pt | 523.56 pt |
| Outer width | 26.18 pt | 28.36 pt |
| Fill color | #E4F2FD | #E4F2FD |
| Outline | #5B7397 | #5B7397 |
| Outline thickness | 2.2 pt | 2.2 pt |
| Painter path radius | 7.1 pt | 7.1 pt |

The outer X positions and widths are fitted to the visible capsule contours:
approximately [78, 126) px on the left and [960, 1012) px on the right,
mapped from 1091 px to 595 pt. The cyan fill bounds are narrower: approximately
21.82 pt (left) and 24.00 pt (right). The source's outer bounds are raster-derived and include anti-aliasing. The fitted
visible fill-corner radius is approximately 6.0 pt; after accounting for the
2.2 pt outline, the outer contour is approximately 8.2 pt. The painter uses a
7.1 pt stroke-center path radius. These are calibrated vector approximations,
not claimed as recovered original Bézier control points.

## Sizing contract

- Each logical question carries the right-side question-group label and left-side
  grade label through its existing `sideLabelRight` and `sideLabelLeft` fields.
- Both panels share one vertical center and follow the question's measured height.
- The panel height is never less than the rotated label's natural text width plus
  internal vertical padding.
- Question height measurement includes this label minimum, so the group itself
  reserves enough room rather than allowing the label to be clipped.
- Editing text, changing font size, wrapping lines, or reflowing a question to
  another page recalculates its panel geometry from the updated question element.
- The labels are rotated as complete Arabic text runs; characters are not stacked.
- Imported PDF backgrounds remain separate and are not modified by this layer.

## Verification

Unit tests cover short/long vertical labels, minimum height, expansion, shared
pair alignment, and the calibrated left/right page coordinates. The editor widget
test verifies that question labels are now supplied to the independent painter.
