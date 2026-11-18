# Vector A4 Exam Template Engine

## Implemented on feature/vector-a4-template-engine

- Replaced the background-image-dependent template painter with a vector-rendered A4 page authored in 595 × 842 PDF points.
- The page frame, three-part institutional header, student identity row, grading grid, question-area frame, instruction line and footer are drawn from Flutter Canvas primitives.
- Header content follows the authoritative three-column specification:
  - Right: Republic of Yemen, Ministry of Education, school.
  - Center: emblem position and exam title.
  - Left: grade, duration and student name.
- The optional selected emblem file is rendered in the header. When watermark is enabled, the same selected image file is drawn behind the page content using the saved opacity and scale.
- The preview widget keeps a strict A4 aspect ratio. PDF export already captures the same preview render boundary at high resolution, so both paths share the same page renderer.
- Added a widget test for the A4 ratio and vector painter, plus a check that the old full-page background asset is not rendered.

## Important remaining item

The project repository currently contains a school seal (school_logo.jpg), not the official Republic of Yemen emblem. The old APK extraction contains a separate national emblem image, but the production asset must be added as a dedicated, reviewed project asset before it can be used as the default. The implementation therefore does not silently substitute the school seal or the old approximate CustomPainter emblem.

## Not yet complete

- Install the reviewed official emblem as the single default image used in both header and watermark.
- Add a calibration screen for moving/resizing editable fields.
- Confirm exact visual typography and geometry against the agreed printed-paper reference.
- Run Flutter analyze, widget tests, release APK build and visual/device print tests through CI.
- Extend the editor to the authoritative math, chemistry, geometry and matrix editors; these are not part of this first template-engine commit.

No changes were made to main, and no pull request was merged.
