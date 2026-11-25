# Legacy Exam Editor 25 — recovery and migration notes

## Recovery source

- Repository: `Xhdkxnnd/exam-editor-25`
- Original APK: `original/محرر الامتحانات25.apk`
- APK package: `com.nasa.edateor.exsam.A11`
- Recovered with APKTool and JADX from GitHub Actions artifact `exam-editor-25-decompiled`.
- The decompiled output is a reverse-engineered reference, not a clean Android source project. JADX output may contain reconstructed code and should not be copied as build-ready Java.

## Recovered application components

| Legacy component | Verified responsibility | Migration direction |
|---|---|---|
| `HomeActivity` | Exam list, create/edit exam metadata, open an exam | Flutter exam management already covers this workflow; compare behavior and edge cases |
| `EnterOneActivity` | Question editor, question text, mark/side fields, per-question style, math-symbol insertion | Port distinctive editor affordances; math-symbol palette is now integrated |
| `ExzamVActivity` | Exam preview, page continuation, question management, PDF generation and sharing | Keep the Flutter A4 template and PDF pipeline; use legacy behavior as a reference |
| `DatabaseHelper` | SQLite helper with dynamic tables and CRUD | Do not transplant its schema or destructive upgrade logic |
| `tarwesah.xml` | Editable exam heading/header form | Compare field semantics, but retain the current school's requested identity |
| `enter_one.xml` | Legacy editor toolbar and input layout | Reference for compact formatting controls |
| `exzam_v.xml` | Legacy exam preview layout | Reference only; Flutter template remains authoritative |

## Legacy editor behavior recovered from code

- Font size selection uses a range of 0–59 in its custom spinner.
- A font chooser lists 12 bundled TTF files.
- Bold, italic, and right/center/left alignment are applied per question.
- The math-symbol palette inserts a chosen character at the current text cursor.
- Question records preserve text, two adjacent fields, font size, line-spacing/style state, font asset name, and text direction/alignment state in a per-exam JSON list stored in SharedPreferences.
- Question lists are stored under keys derived from the exam ID and page number.
- Exam metadata is stored separately in SQLite table `Tuall`; its columns are `ID`, `N1`, `N2`, and `N3` for exam name, subject, and another metadata value in the observed save path.
- `ExzamVActivity` renders the first and optional second page into a PDF using Android `PdfDocument`, then saves/shares the PDF.

## Data safety findings

The legacy `DatabaseHelper.onUpgrade` executes:

```sql
DROP TABLE IF EXISTS nabeel_table;
```

This is destructive. Do not reuse that upgrade implementation or run a migration that drops legacy tables. The Flutter app uses its own versioned `ExamDocument` model and SQLite persistence; migrate only through explicit, tested import code if legacy user data becomes available.

The APK does not contain a clean source project. Decompilation is for understanding and selective porting, not direct compilation.

## Recovered visual assets

- Legacy app icon and emblem variants are present under the decoded drawable resources.
- The APK bundles 12 font files under `assets/fonts`. Their individual redistribution/licensing status has not been verified; do not bundle them into the new app until cleared.
- The legacy header text contains another school's identity and developer attribution. Those strings must not be copied into the current exam template.

## Port completed in this branch

- Added `math_symbol_picker.dart`, a Flutter-native math-symbol palette.
- Added a functions button to the full-screen question editor toolbar.
- Selected symbols replace the current selection or insert at the caret, preserving the rest of the question text.
- Corrected a stale source comment that incorrectly claimed a two-line question limit. There is no two-line cap in the active question editor.

## Next migration candidates

1. Review and port the legacy font-selection experience after confirming font licensing and selecting fonts suitable for Arabic exam printing.
2. Compare the legacy question metadata fields with the Flutter model before deciding whether to add a mark/side-note field.
3. Inspect and selectively port original non-library visual assets only where they improve the current official school template.
4. Add import support only if the original SQLite/SharedPreferences data is obtained; the APK alone does not guarantee recoverable user records.
