# Exam Template Measurement Map

## Baseline

- Repository: `Xhdkxnnd/exam-editor-pro`
- Baseline successful build: workflow run `44693252756`
- Baseline commit: `39944a1d48aeccb94e9ad4b2e614f91bd7d817a3`
- Coordinate space: A4 logical points, `595 × 842`
- Background asset: `assets/images/official_exam_template_v2.png`
- Measurement source: `exam_template_coordinate_map.json` and `exam_template_coordinate_map.csv` retained in the project Library.

The verified APK from the baseline workflow was inspected and its bundled template image extracted. The APK asset is 1056 × 1489 px. The retained measurement JSON records 1089 × 1536 px for its source raster; both have effectively the same aspect ratio. All coordinates below are normalized to the 595 × 842 A4 space, not copied as raw pixels.

## Measured template regions

All rectangles are expressed as `[left, top, right, bottom]`.

| Region | Bounds (A4 points) |
|---|---:|
| Outer frame | [33.875, 28.505, 561.125, 814.043] |
| Inner frame rail | [35.514, 30.698, 558.939, 811.850] |
| Header — left | [42.071, 37.276, 231.116, 137.592] |
| Header — center | [232.208, 37.276, 362.792, 137.592] |
| Header — right | [364.431, 37.276, 552.383, 137.592] |
| Instruction band | [43.710, 144.171, 551.290, 167.194] |
| Lower strip — left | [42.617, 237.909, 101.625, 262.577] |
| Lower strip — center | [104.904, 238.457, 490.096, 262.577] |
| Lower strip — right | [492.828, 238.457, 551.837, 262.577] |
| Question content area | [41.524, 259.836, 553.476, 770.737] |
| Footer band | [42.071, 777.315, 552.929, 805.272] |

## Score grid

The score grid is 9 columns × 3 rows, with 27 individual cells. Logical cell order is right-to-left, then top-to-bottom. Cell text is rendered over the existing template artwork; no grid lines or cell geometry are redrawn.

Physical column bounds, listed left-to-right:

`[43.710, 97.254]`, `[100.533, 154.077]`, `[157.355, 210.900]`, `[214.178, 267.176]`, `[271.001, 324.545]`, `[327.277, 380.822]`, `[384.100, 437.645]`, `[440.923, 494.467]`, `[497.746, 551.290]`.

Row bounds:

- Row 1: y = 169.387–189.669
- Row 2: y = 191.314–211.596
- Row 3: y = 213.789–234.620

### Page-dependent labels

The user has clarified that page 2 and page 3 must not repeat page 1's first and second question labels. The seven ordinal slots in row 1 continue by page:

| Page | Seven ordinal labels |
|---|---|
| 1 | 1–7 |
| 2 | 8–14 |
| 3 | 15–21 |

The fixed row-1 labels remain `السؤال` in the rightmost cell and `المجموع` in the leftmost cell. Row 2 retains `درجة السؤال` in its rightmost cell; its other eight cells remain blank. Row 3 retains `الدرجة المستحقة` in its rightmost cell; its other eight cells remain blank. The same sequence is rendered in English for English exams.

Implementation: `lib/widgets/exam_grade_grid.dart`, rendered by `lib/widgets/exam_paper_template.dart`. Regression coverage: `test/exam_grade_grid_test.dart`.

## Protected behavior

- Do not alter the cyan question capsules' established fill, outline, width, corner radius, or side coordinates.
- Keep one capsule pair per logical question, with the left grade value remaining editable/blank as already agreed.
- The student-name field is a single field: Arabic aligned right, English aligned left, first page only. It must not be duplicated or leave a visible field on later pages.
- Keep the bilingual exam-language setting independent from the application UI locale.

## Applied geometry decisions for the current correction

- The band at y = 144.171–167.194 is the single student-name field. It displays only "اسم الطالب" for Arabic exams or "Student Name" for English exams, aligned to the corresponding side.
- The independent three-part lower strip at y = 237.909–262.577 is the instruction strip. Its right and left cells remain empty; only the center cell contains the instruction text.
- Questions start at y = 265.5, immediately below the lower strip, and end no later than y = 770.737, before the footer band.
- The score-grid geometry and footer geometry remain unchanged. Score-grid labels are Arabic for both Arabic and English exam content.
- The existing three-page limit is enforced during question reflow. An uncommittable addition must not leave an empty placeholder in the saved document.

## Remaining geometry checks

1. Calibrate the individual header text baselines and logo position against the original reference; region bounds alone do not establish text baselines.
2. Verify the final render in both preview and exported PDF. A passing CI build is not visual approval.

No main-branch files are changed by this work.
