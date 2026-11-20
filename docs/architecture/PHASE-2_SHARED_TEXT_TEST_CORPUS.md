# Phase 2 — Shared Text Engine Validation Corpus

**Status:** Test design / not executed. This file defines shared cases for candidate comparison; it is not evidence of a pass.
**Authority:** `REQUIREMENTS_SPEC_v1.2.md` on `main`.
**Working branch:** `phase-2/shared-text-test-corpus`.
**Baseline:** BASELINE 01 `f9262d223f78e7f15d7898201ce00cb87fce2b2`.

## 1. Purpose and controls

All text-engine candidates must consume the same source strings, document fixtures, fonts, width constraints and expected outcomes. Record the exact candidate, commit, Flutter/Dart versions, device, font files and test environment for each execution.

This corpus is a test specification, not an implementation authorization. It does not authorize production changes, dependency additions, data migration, PDF replacement, or changes to the approved page template. **Schema v1 remains frozen.**

## 2. Kashida policy under evaluation

The accepted product direction for testing is to evaluate both modes, subject to evidence:

- **Manual/authored Tatweel:** U+0640 is part of the user's source text and must be preserved exactly.
- **Automatic/layout-time kashida:** visual elongation may be applied only at typographically valid opportunities; it must not mutate canonical source text.
- Automatic mode is accepted only if visual benefit is demonstrated without unacceptable latency, memory cost, shaping defects, or copy/search/export inconsistencies. Compare enabled and disabled runs on identical fixtures and hardware.
- If automatic mode's measured cost or defects outweigh its benefit, retain manual Tatweel support and reject automatic mode.
- Never insert U+0640 at arbitrary character boundaries. Letterform elongation without a Unicode character is outside this test scope unless separately approved.

No numerical performance threshold is invented here. Before execution, record a baseline distribution and agree the acceptable regression threshold with the project owner. Report median and tail latency, not a single best run.

## 3. Case inventory

The corpus contains 102 planned cases across ten suites. Every case begins as **Not run**. A case can be marked Pass only when its expected outcome and evidence are recorded; CI success alone does not satisfy Android, PDF or print cases.

| Case ID | Test | Expected result | Status | Evidence |
|---|---|---|---|---|
| T01-01 | Arabic shaping, joining and diacritics — Arabic connected letters | Render common dual-joining sequences; no broken joining at ordinary character boundaries. | Not run | Evidence pending |
| T01-02 | Arabic shaping, joining and diacritics — Right-joining letters | Render right-joining letters beside dual-joining letters; joining follows Unicode joining behavior. | Not run | Evidence pending |
| T01-03 | Arabic shaping, joining and diacritics — Non-joining letters | Letters that do not join must remain visibly separated where required. | Not run | Evidence pending |
| T01-04 | Arabic shaping, joining and diacritics — Short vowels | Fatha, damma and kasra remain attached to their base graphemes. | Not run | Evidence pending |
| T01-05 | Arabic shaping, joining and diacritics — Shadda with vowel | Combined marks remain correctly positioned and do not disappear. | Not run | Evidence pending |
| T01-06 | Arabic shaping, joining and diacritics — Long vocalized passage | All marks remain visible after wrapping and relayout. | Not run | Evidence pending |
| T01-07 | Arabic shaping, joining and diacritics — Arabic punctuation | Comma, semicolon and question mark appear on the intended visual side. | Not run | Evidence pending |
| T01-08 | Arabic shaping, joining and diacritics — Arabic parentheses | Paired parentheses enclose the intended phrase after bidi layout. | Not run | Evidence pending |
| T01-09 | Arabic shaping, joining and diacritics — Long connected word | A long word wraps or overflows according to policy without clipping glyphs. | Not run | Evidence pending |
| T01-10 | Arabic shaping, joining and diacritics — Arabic at line boundary | Joining and diacritics remain correct at the end and beginning of wrapped lines. | Not run | Evidence pending |
| T01-11 | Arabic shaping, joining and diacritics — ZWNJ boundary | U+200C prevents joining at the authored boundary and survives round-trip. | Not run | Evidence pending |
| T01-12 | Arabic shaping, joining and diacritics — ZWJ boundary | U+200D joining behavior is preserved where supported and documented. | Not run | Evidence pending |
| T02-01 | Mixed Arabic and English / bidi — Latin word in Arabic sentence | Latin word order remains LTR inside RTL paragraph. | Not run | Evidence pending |
| T02-02 | Mixed Arabic and English / bidi — English phrase in Arabic paragraph | English phrase remains internally ordered and in the intended phrase position. | Not run | Evidence pending |
| T02-03 | Mixed Arabic and English / bidi — URL in Arabic paragraph | URL characters remain in logical order and usable after copy. | Not run | Evidence pending |
| T02-04 | Mixed Arabic and English / bidi — Email address in Arabic paragraph | Address remains LTR and exact after copy/paste. | Not run | Evidence pending |
| T02-05 | Mixed Arabic and English / bidi — Parenthesized English | English text and paired brackets remain associated correctly. | Not run | Evidence pending |
| T02-06 | Mixed Arabic and English / bidi — Nested punctuation | Mixed Arabic/Latin punctuation resolves without unexpected reordering. | Not run | Evidence pending |
| T02-07 | Mixed Arabic and English / bidi — English paragraph in Arabic exam | Paragraph base direction is LTR without changing exam-level language. | Not run | Evidence pending |
| T02-08 | Mixed Arabic and English / bidi — Arabic paragraph in English exam | Arabic paragraph displays RTL when paragraph direction is explicitly RTL. | Not run | Evidence pending |
| T02-09 | Mixed Arabic and English / bidi — Mixed text save/reopen | Visual order and source sequence remain stable after persistence. | Not run | Evidence pending |
| T02-10 | Mixed Arabic and English / bidi — Bidi controls policy | Any authored directional controls are preserved and handled according to the documented policy. | Not run | Evidence pending |
| T03-01 | Digits, symbols and mathematics — Arabic-Indic digits | Arabic-Indic digits retain intended order in RTL context. | Not run | Evidence pending |
| T03-02 | Digits, symbols and mathematics — European digits | Latin digits retain intended order in RTL context. | Not run | Evidence pending |
| T03-03 | Digits, symbols and mathematics — Mixed digit systems | Mixed digit sequences are not silently normalized. | Not run | Evidence pending |
| T03-04 | Digits, symbols and mathematics — Date expression | Day/month/year order matches the declared formatting and bidi policy. | Not run | Evidence pending |
| T03-05 | Digits, symbols and mathematics — Decimal number | Decimal separator remains adjacent to the intended digits. | Not run | Evidence pending |
| T03-06 | Digits, symbols and mathematics — Negative number | Minus sign remains associated with the numeric expression. | Not run | Evidence pending |
| T03-07 | Digits, symbols and mathematics — Arithmetic expression | Operators and operands retain mathematical order. | Not run | Evidence pending |
| T03-08 | Digits, symbols and mathematics — Superscript expression | Superscript content remains attached to its base expression. | Not run | Evidence pending |
| T03-09 | Digits, symbols and mathematics — Fractions and slash | Slash and adjacent values retain the intended order. | Not run | Evidence pending |
| T03-10 | Digits, symbols and mathematics — Currency and units | Currency/unit symbols remain associated with their values. | Not run | Evidence pending |
| T04-01 | Kashida: manual and automatic — Manual U+0640 source preservation | Explicit U+0640 remains in canonical source after save/reopen. | Not run | Evidence pending |
| T04-02 | Kashida: manual and automatic — Manual valid joining position | Tatweel at a valid joining opportunity shapes without clipping or broken glyphs. | Not run | Evidence pending |
| T04-03 | Kashida: manual and automatic — Manual invalid position | Tatweel at a non-joining boundary is not silently relocated or deleted. | Not run | Evidence pending |
| T04-04 | Kashida: manual and automatic — Manual copy/paste | Copied text includes authored U+0640 exactly once and in source order. | Not run | Evidence pending |
| T04-05 | Kashida: manual and automatic — Manual search | Search behavior for authored U+0640 is deterministic and documented. | Not run | Evidence pending |
| T04-06 | Kashida: manual and automatic — Automatic eligible opportunity | Layout-time elongation is applied only at typographically eligible opportunities. | Not run | Evidence pending |
| T04-07 | Kashida: manual and automatic — Automatic forbidden boundary | No automatic elongation crosses non-joining, ZWNJ or punctuation boundaries. | Not run | Evidence pending |
| T04-08 | Kashida: manual and automatic — Automatic source immutability | Automatic visual elongation does not alter the canonical stored text. | Not run | Evidence pending |
| T04-09 | Kashida: manual and automatic — Automatic copy/search | Copied/searched source excludes layout-only elongation unless policy explicitly specifies otherwise. | Not run | Evidence pending |
| T04-10 | Kashida: manual and automatic — Automatic toggle parity | Turning automatic kashida off restores baseline source and layout without residual mutations. | Not run | Evidence pending |
| T05-01 | Wrapping, measurement and layout — Single-line measurement | Measured width and height are stable for a fixed font/style/width. | Not run | Evidence pending |
| T05-02 | Wrapping, measurement and layout — Multi-line wrapping | Line count and line boxes are deterministic for fixed inputs. | Not run | Evidence pending |
| T05-03 | Wrapping, measurement and layout — Narrow column | Arabic words and glyphs do not clip in narrow widths. | Not run | Evidence pending |
| T05-04 | Wrapping, measurement and layout — Wide column | Text does not wrap prematurely when sufficient width exists. | Not run | Evidence pending |
| T05-05 | Wrapping, measurement and layout — Forced line break | Explicit line break is preserved through layout and persistence. | Not run | Evidence pending |
| T05-06 | Wrapping, measurement and layout — Empty paragraph | Empty text has defined, stable line-height behavior. | Not run | Evidence pending |
| T05-07 | Wrapping, measurement and layout — Leading/trailing spaces | Whitespace behavior is consistent and documented. | Not run | Evidence pending |
| T05-08 | Wrapping, measurement and layout — Font size scaling | Measured dimensions respond predictably to font-size changes. | Not run | Evidence pending |
| T05-09 | Wrapping, measurement and layout — Line-height variation | Baseline and line spacing remain stable across multiple lines. | Not run | Evidence pending |
| T05-10 | Wrapping, measurement and layout — Overflow reporting | Overflow is reported rather than silently clipped. | Not run | Evidence pending |
| T06-01 | Selection and partial text formatting — Select Arabic grapheme | Selection boundaries do not split a base letter from its combining marks. | Not run | Evidence pending |
| T06-02 | Selection and partial text formatting — Select Latin substring | Latin selection range maps to the intended source substring. | Not run | Evidence pending |
| T06-03 | Selection and partial text formatting — Select across bidi boundary | Selection across Arabic/Latin transition maps to correct logical source offsets. | Not run | Evidence pending |
| T06-04 | Selection and partial text formatting — Enlarge one Arabic letter | Only the selected grapheme changes size; surrounding text remains unchanged. | Not run | Evidence pending |
| T06-05 | Selection and partial text formatting — Enlarge combining sequence | A selected base plus marks is treated as one grapheme cluster. | Not run | Evidence pending |
| T06-06 | Selection and partial text formatting — Enlarge Latin character | Only the intended Latin character/range changes size. | Not run | Evidence pending |
| T06-07 | Selection and partial text formatting — UTF-16 offset mapping | Range mapping handles surrogate pairs without off-by-one errors. | Not run | Evidence pending |
| T06-08 | Selection and partial text formatting — Emoji/supplementary symbol | Selection does not split a surrogate pair. | Not run | Evidence pending |
| T06-09 | Selection and partial text formatting — Style run boundary | Selection and formatting remain correct at adjacent run boundaries. | Not run | Evidence pending |
| T06-10 | Selection and partial text formatting — Undo partial formatting | Undo restores the exact previous style and source text. | Not run | Evidence pending |
| T07-01 | Caret, keyboard, IME and editing — Caret movement in Arabic | Visual caret movement maps correctly to logical text positions. | Not run | Evidence pending |
| T07-02 | Caret, keyboard, IME and editing — Caret movement in English run | Caret movement follows LTR visual order inside the run. | Not run | Evidence pending |
| T07-03 | Caret, keyboard, IME and editing — Caret at bidi boundary | Caret does not jump unpredictably across direction boundaries. | Not run | Evidence pending |
| T07-04 | Caret, keyboard, IME and editing — Backspace Arabic | Backspace deletes the expected grapheme, not an isolated combining mark. | Not run | Evidence pending |
| T07-05 | Caret, keyboard, IME and editing — Delete forward Arabic | Forward delete removes the expected grapheme safely. | Not run | Evidence pending |
| T07-06 | Caret, keyboard, IME and editing — Selection extension RTL | Shift-selection follows visual movement and preserves logical range. | Not run | Evidence pending |
| T07-07 | Caret, keyboard, IME and editing — Paste mixed content | Pasted mixed Arabic/Latin content retains source order and direction. | Not run | Evidence pending |
| T07-08 | Caret, keyboard, IME and editing — IME composition Arabic | Composing text remains stable until committed. | Not run | Evidence pending |
| T07-09 | Caret, keyboard, IME and editing — Keyboard language switch | Switching keyboard language does not rewrite paragraph direction or content. | Not run | Evidence pending |
| T07-10 | Caret, keyboard, IME and editing — Undo/redo edit sequence | Undo/redo restores exact text, selection and formatting state. | Not run | Evidence pending |
| T08-01 | Persistence, compatibility and round-trip — Legacy v1 open | Existing schema v1 document opens without migration or data loss. | Not run | Evidence pending |
| T08-02 | Persistence, compatibility and round-trip — Legacy v1 visual parity | Legacy v1 text keeps its existing visual interpretation. | Not run | Evidence pending |
| T08-03 | Persistence, compatibility and round-trip — Legacy v1 save | Saving legacy v1 does not silently rewrite its schema or values. | Not run | Evidence pending |
| T08-04 | Persistence, compatibility and round-trip — Legacy v1 reopen | Legacy v1 content remains readable after close/reopen. | Not run | Evidence pending |
| T08-05 | Persistence, compatibility and round-trip — Proposed model round-trip | Versioned proposed text model round-trips source text and metadata exactly. | Not run | Evidence pending |
| T08-06 | Persistence, compatibility and round-trip — Run order persistence | Ordered runs retain order and formatting after save/reopen. | Not run | Evidence pending |
| T08-07 | Persistence, compatibility and round-trip — Direction persistence | Explicit paragraph direction survives save/reopen. | Not run | Evidence pending |
| T08-08 | Persistence, compatibility and round-trip — Manual Tatweel persistence | Authored U+0640 survives exact source round-trip. | Not run | Evidence pending |
| T08-09 | Persistence, compatibility and round-trip — Layout-only kashida persistence | Automatic elongation is not serialized into canonical source. | Not run | Evidence pending |
| T08-10 | Persistence, compatibility and round-trip — Unknown future fields | Older readers handle unknown versioned fields safely according to compatibility policy. | Not run | Evidence pending |
| T09-01 | Fonts, fallback and performance — Primary Arabic font coverage | All required Arabic glyphs are present in the selected font. | Not run | Evidence pending |
| T09-02 | Fonts, fallback and performance — Missing glyph detection | Missing glyphs are detected and surfaced, not silently accepted. | Not run | Evidence pending |
| T09-03 | Fonts, fallback and performance — Deterministic fallback | Fallback font choice is stable across repeated runs. | Not run | Evidence pending |
| T09-04 | Fonts, fallback and performance — Mixed-script fallback | Arabic and Latin fallback do not alter source order or metrics unexpectedly. | Not run | Evidence pending |
| T09-05 | Fonts, fallback and performance — Diacritic fallback | Fallback preserves combining marks and positioning. | Not run | Evidence pending |
| T09-06 | Fonts, fallback and performance — Font licensing record | Each candidate font has a recorded license and embedding permission. | Not run | Evidence pending |
| T09-07 | Fonts, fallback and performance — Baseline layout timing | Record repeated layout timings for representative corpus on the same device/toolchain. | Not run | Evidence pending |
| T09-08 | Fonts, fallback and performance — Automatic kashida timing | Compare automatic kashida enabled/disabled against the same baseline corpus. | Not run | Evidence pending |
| T09-09 | Fonts, fallback and performance — Long document stress | Measure responsiveness and memory on a long multi-paragraph document. | Not run | Evidence pending |
| T09-10 | Fonts, fallback and performance — Regression threshold | Compare distributions against baseline; acceptance threshold must be agreed before pass/fail. | Not run | Evidence pending |
| T10-01 | Preview, PDF, extraction and print — Preview baseline | Record preview glyph forms, line breaks, baselines and clipping. | Not run | Evidence pending |
| T10-02 | Preview, PDF, extraction and print — PDF Arabic shaping | PDF output has correct Arabic joining and glyph forms. | Not run | Evidence pending |
| T10-03 | Preview, PDF, extraction and print — PDF mixed bidi | PDF preserves mixed Arabic/Latin visual order and punctuation. | Not run | Evidence pending |
| T10-04 | Preview, PDF, extraction and print — Preview/PDF line parity | Line breaks and text block geometry match within declared tolerance. | Not run | Evidence pending |
| T10-05 | Preview, PDF, extraction and print — PDF font embedding | Verify embedded/subset fonts and licensing compliance. | Not run | Evidence pending |
| T10-06 | Preview, PDF, extraction and print — PDF text extraction | Extracted text preserves logical source order. | Not run | Evidence pending |
| T10-07 | Preview, PDF, extraction and print — PDF search | Search finds Arabic and Latin text according to documented normalization policy. | Not run | Evidence pending |
| T10-08 | Preview, PDF, extraction and print — PDF output size | Record file size with and without shaping/path alternatives. | Not run | Evidence pending |
| T10-09 | Preview, PDF, extraction and print — Physical 100% print | Print at actual size and inspect margins, clipping and glyph quality. | Not run | Evidence pending |
| T10-10 | Preview, PDF, extraction and print — Page-boundary stress | Text wrapping and page breaks remain correct at page boundaries. | Not run | Evidence pending |

## 4. Required evidence record per execution

For each run, capture:

1. Case ID and exact fixture/source string (including code points for bidi controls and U+0640 where relevant).
2. Candidate and exact Git commit SHA.
3. Flutter and Dart versions, operating system, device model and Android version where applicable.
4. Font family, font file/version, fallback chain and license/embedding status.
5. Width constraints and document/page unit; never mix device pixels with page-space measurements.
6. Expected result, observed result, status (Pass / Fail / Blocked / Not run), and reproducible failure notes.
7. Evidence artifact: test log, screenshot, extracted PDF text, PDF inspection report, timing trace or physical-print measurements.

## 5. Evidence classes — keep separate

- **Authored:** test definition exists; not a pass.
- **Executed CI:** exact commit, workflow run, test count and artifact recorded.
- **Android device:** real keyboard, IME, caret, selection and visual behavior.
- **Persistence:** exact source/metadata round-trip and legacy v1 compatibility.
- **PDF inspection:** glyphs, line metrics, fonts, extraction/search and file size.
- **Physical print:** actual-size output, margins, clipping and line-wrap comparison.

A widget test or APK build cannot establish Android IME correctness, PDF parity or physical print acceptance.

## 6. Exit criteria

- All applicable cases have explicit results; blocked cases identify the missing prerequisite.
- Native Flutter baseline is measured first using the same fixtures.
- Automatic kashida is compared against disabled mode on identical hardware and content; performance threshold is agreed before pass/fail.
- Manual and automatic modes are verified independently for source preservation, copy/paste, search, save/reopen and PDF extraction.
- Any candidate-specific failure is reproducible and classified as product defect, renderer limitation, font limitation or test-fixture issue.
- No schema v1 mutation, production dependency, migration or PDF production change is made before separate approval.

## 7. Current execution status

**0/102 cases executed in this document.** The previously existing three-test RTL PoC remains preliminary evidence only; it does not execute or satisfy this full corpus. The corpus itself is not a test run and does not close Phase 2.

**Phase 2: OPEN. Phase 3: NOT STARTED / DEFERRED.**


## 8. Native Flutter baseline starter — authored, not executed

The first native Flutter subset is authored in `test/engine_poc/native_text_engine_corpus_test.dart` (17 test cases). The current mapping is:

| Corpus case | Test coverage | Qualification |
|---|---|---|
| T01-01 | Arabic paragraph wrapping and width | TextPainter layout assertion |
| T01-04 | Arabic diacritics retained in source | Source-codepoint and layout smoke check |
| T01-09 | Long Arabic content line metrics | TextPainter stress fixture |
| T02-01 | Mixed Arabic/Latin source order | Verifies logical source text is not rewritten; not a screenshot-based visual bidi proof |
| T02-03 | URL inside RTL paragraph | Source preservation only |
| T02-06 | Styled TextSpan runs | Source flattening and layout smoke check |
| T03-01 | Arabic-Indic and Latin digits | Source preservation only |
| T03-07 | Mathematical operators | Source preservation and layout smoke check |
| T05-03 | Narrow-column layout | Measurability/line-wrap smoke check |
| T05-05 | Explicit line breaks | Source and line-count check |
| T05-08 | Repeatable layout metrics | Same-runtime deterministic comparison |
| T08-01 | Legacy schema v1 round-trip | Model serialization compatibility check |
| T08-08 | Authored U+0640 round-trip | Exact source preservation in v1 element content |
| T01-02 | Right-joining Arabic letters | TextPainter layout/source smoke check; not a screenshot-based joining proof |
| T01-03 | Non-joining Arabic letters | Authored sequence and measurable layout; visual joining remains unverified |
| T01-05 | Shadda with vowel | Combining-mark codepoints and source retention |
| T02-04 | Email address in RTL paragraph | Exact source retention only; visual bidi position not proven |
| T02-09 | Mixed text save/reopen | Schema v1 model round-trip of mixed-script source |
| T03-02 | European digits | Exact source retention |
| T03-03 | Mixed digit systems | Arabic-Indic, Extended Arabic-Indic and European digit preservation |
| T03-05 | Decimal number | Exact numeric substring retention |
| T03-06 | Negative number | Minus-sign and numeric substring retention |
| T03-09 | Fractions and slash | Schema v1 source round-trip |
| T05-01 | Single-line measurement | Bounded nonzero TextPainter dimensions |
| T05-02 | Multi-line wrapping | Line-metric and paragraph-height sanity checks |
| T05-04 | Wide column | Wider-width line-count comparison |
| T05-07 | Leading/trailing spaces | Source whitespace preservation |
| T05-09 | Line-height variation | Relative line-box height check at two font sizes |
| T08-03 | Legacy v1 save | Confirms proposed direction/run/kashida fields are not serialized |
| T08-04 | Legacy v1 reopen | Schema v1 mixed-text round-trip |
| T07-01 | RTL TextField input/caret at end | Widget/controller test only; not a physical keyboard test |
| T04-01 | Manual Tatweel in TextField | Widget/controller source preservation only |

Two additional tests are supporting probes rather than full corpus acceptance: Dart UTF-16 code-unit semantics for a supplementary character, and TextField entry of precomposed Arabic with tashkeel. They do not prove grapheme-safe selection or Android IME composition.

**Execution status at the first green CI checkpoint:** 17/17 previously authored test cases were executed as part of CI run `44788583066` on commit `a099abbc64e9f02f8d4ed98f7f9fef8f48936c13`; the workflow completed Analyze, Test and Release APK build successfully. This proves CI execution only, not physical Android, IME, PDF or print acceptance.

A second batch of 16 cases has now been authored, bringing this file to 33 test cases total. Those 16 new cases are **Not run / pending CI** until a workflow executes the updated branch. Keep the 102-case master matrix open and update individual case status only when the matching assertion and evidence are available.

The following are deliberately not represented as passing native Flutter unit/widget tests: physical Android cursor/IME behavior, automatic-kashida visual quality/performance, font fallback completeness, PDF text extraction/embedding, preview/PDF parity, and physical printing.
