# Phase 2 — Text Engine Contract Draft (v1.2 alignment)

**Status:** Engineering proposal — not approved for production implementation  
**Working branch:** `phase-2/text-engine-v1.2`  
**Requirements authority:** `REQUIREMENTS_SPEC_v1.2.md` on `main`  
**Baseline:** BASELINE 01 `f9262d223f78e7f15d7898201ce00cb87fce2b2b`

## 1. Purpose and boundary

Define the minimum text contract needed for Arabic-first exam editing, mixed Arabic/English content, stable measurement, text editing and a future independent PDF renderer.

The Text Engine owns:
- paragraph direction and Unicode bidirectional layout;
- text runs and inline formatting;
- font resolution and typography metrics;
- line breaking, wrapping, measurement and text layout results;
- editing semantics, selection/caret integration and source preservation;
- Arabic kashida behavior, once its exact user-facing policy is decided.

It does not own page placement, question identity/numbering, document persistence policy, camera/viewport state, PDF file assembly, or exam marks. It receives page-space constraints and returns a renderer-neutral layout result.

## 2. Requirements traceability

| Requirement | v1.2 classification | Text Engine interpretation |
|---|---|---|
| REQ-TEXT-001 Arabic | **APPROVED** | Correct Arabic joining, RTL paragraph layout, punctuation, diacritics and glyph coverage. |
| REQ-TEXT-002 English | **APPROVED** | LTR content must remain correctly ordered inside Arabic exams; mixed content must not reverse words, symbols or punctuation. |
| REQ-TEXT-003 independent formatting | **PROPOSED** | Evaluate inline/run-level formatting; do not treat it as an approved requirement or silently expand scope. |
| REQ-TEXT-004 Unicode Bidi/HarfBuzz study | **PROPOSED** | Research and compare; no package/library adoption implied. |
| REQ-TEXT-005 enlarge part of text / one character | **APPROVED** | Requires a way to address a selected text range or grapheme without changing unrelated text. The exact editing UX and serialized representation need definition. |
| REQ-TEXT-006 Arabic kashida | **APPROVED — VERIFY** | Support kashida in valid joining positions without broken shaping, clipping or unintended changes to source text. Manual insertion versus automatic justification remains an open product decision. |
| REQ-PDF-003 Unified Renderer | **APPROVED** | Preview, PDF and print must derive from the same canonical text source and formatting metadata; renderer implementations may be separate. |
| REQ-PDF-004 fonts | **APPROVED — VERIFY** | Resolve deterministic fonts and embed them where licensing permits; prove preview/PDF/print appearance. |

## 3. Verified legacy baseline and compatibility rule

The current main-branch schema is legacy schema v1:
- `ExamDocument.examLanguage` stores an exam-level `ar` or `en` value.
- `ExamElement` stores `content`, optional `fontSize`, `isBold`, `isItalic` and `textAlignment`.
- It does not persist paragraph direction, structured text runs, font family, line height/baseline or shaping metadata.
- The current editor selects text direction from the exam-level language. This does not model an English paragraph embedded in an Arabic exam as an independently directed paragraph.
- Current PDF export rasterizes the rendered editor widget into a PNG placed on fixed A4. It cannot prove selectable/searchable PDF text, PDF font embedding or independent PDF shaping.

**Non-negotiable compatibility rule:** schema v1 remains frozen. Existing values and their visual interpretation must be preserved. Do not add implicit conversion, rewrite old content, infer a new direction from the current keyboard, or migrate v1 records in place. A richer text representation belongs behind an explicitly versioned schema and a reversible adapter after approval.

## 4. Proposed canonical text-block model (for review only)

A minimal future text block could contain:

| Field | Proposed meaning | Status |
|---|---|---|
| `id` | Stable text-block identity | Proposed |
| `paragraphDirection` | `rtl`, `ltr`, or explicitly defined `auto` initialization policy | Open |
| `alignment` | Start/center/end/justify relative to paragraph direction | Open |
| `runs[]` | Ordered source-preserving text spans | Proposed; depends on REQ-TEXT-003 scope |
| `defaultStyle` | Default font reference, typographic size and emphasis | Proposed |
| `lineSpacing` | Explicit, renderer-neutral line-spacing metric | Open |
| `kashidaPolicy` | Manual source characters, layout-time insertion, or both | Open; owner decision required |

A run may carry text plus a small style override (font reference, typographic point size, weight, italic, underline and other explicitly approved attributes). Do not store screen pixels, device scale, camera transforms or viewport coordinates in text content.

### Bidi rules to validate

1. Preserve source text in logical Unicode order; never manually reverse Arabic or Latin strings.
2. Store paragraph base direction independently from keyboard language and UI locale.
3. Let a conforming Unicode bidi implementation resolve embedded opposite-direction runs; use explicit directional isolates/overrides only where the document model needs a user-authored semantic boundary.
4. Keep punctuation, brackets, Arabic-Indic/Latin digits and mathematical symbols in the same source order through save/reopen and export.
5. Direction changes must not rewrite persisted text or page geometry.

### Kashida decision still open

The approved requirement establishes support, but the current evidence does not define whether the teacher:
- inserts U+0640 TATWEEL manually at valid positions;
- invokes a controlled justification operation that inserts/removes kashida for line fitting;
- uses both, with a clear distinction between authored characters and layout-only shaping.

The PoC must test Arabic joining classes, diacritics, ligatures, font fallback, line boundaries and copy/search behavior. Never insert tatweel at arbitrary character boundaries or mutate the original source silently.

## 5. Renderer and measurement contract

- The canonical text block is the shared input to the editor renderer and PDF renderer.
- The layout service accepts a declared paragraph width, direction, typography and line-breaking policy; it returns line boxes, baselines, measured width/height, overflow and source-range mapping.
- Layout results are expressed in the declared document/page unit, not device pixels or camera coordinates.
- Flutter native `TextPainter`/TextSpan/EditableText is the first rendering/editing baseline. Its output must be measured with the same fonts and style metadata used by the editor.
- The PDF renderer is a separate adapter. It must not use a screenshot of the editor viewport as the source of text output.
- Font fallback must be deterministic and recorded. Missing glyphs must be detectable rather than silently substituted with an unrelated font.
- A vector-glyph PDF path may be considered only if visual fidelity, document size, text extraction/search, font licensing and accessibility are measured.

The future schema's typographic size is in typographic points under the approved v1.2/P2 direction; legacy v1 font-size values retain their original interpretation. Do not apply the new unit conversion to v1 records.

## 6. Candidate evaluation — no selection

| Candidate | Role | Required proof | Current decision |
|---|---|---|---|
| Flutter Text/TextSpan/TextPainter/EditableText | Native screen baseline | Arabic shaping, mixed bidi, selection/IME, constrained measurement, style runs, Android behavior | **Baseline PoC** |
| Flutter Quill / Delta | Rich-editing challenger | Same corpus, RTL cursor/selection/IME, adapter round-trip, page-flow fit, dependency/license/size | **Not selected** |
| `pdf_text_shaper` | PDF complex-script shaping challenger | API and source review, HarfBuzz behavior, font embedding, extraction/search, file size, offline/release and print | **PoC candidate only** |
| `arabic_pdf_fixer` | Wrapper around PDF shaping | Publisher/source/license/maintenance and value over direct integration | **Not selected; do not add by assumption** |
| Current `pdf` text widgets | Existing PDF baseline to compare | Arabic glyph shaping, bidi, metrics, extraction and fonts | **Not accepted as proof yet** |

No dependency is approved or added by this document.

## 7. Shared validation corpus

Every renderer/editing candidate must use the same source corpus:

1. Arabic prose with punctuation, tashkeel and long connected words.
2. Arabic with explicit U+0640 kashida in valid and invalid positions.
3. Arabic paragraph containing Latin words, URLs, parentheses, brackets, mathematical symbols and punctuation.
4. English-only paragraph inside an Arabic exam.
5. Arabic-Indic and Latin digits, dates, decimals and mixed numeric expressions.
6. Multiple style runs (at minimum normal/bold/italic and differing sizes); underline only if included in the approved scope.
7. Narrow columns, long paragraphs, forced line breaks and page-boundary stress.
8. Font fallback, missing glyph detection and all licensed project fonts.
9. Cursor movement, selection extension, deletion/backspace, paste, undo/redo and IME composition across RTL/LTR boundaries.
10. Save/reopen and source round-trip, including legacy v1 documents.
11. Preview/PDF comparison for line breaks, glyph forms, baselines, clipping and page breaks.
12. PDF text extraction/search, font embedding, output size and physical 100% print.

## 8. Acceptance evidence classes

Do not collapse these into one green CI status:

| Evidence class | Required result |
|---|---|
| Authored | Test source and expected outcomes exist; not a pass. |
| Executed CI | Exact commit, workflow run, test count and build/artifact result recorded. |
| Android device | Real cursor/selection/IME/keyboard-switching and visual checks on supported device(s). |
| Persistence | Save/reopen round-trip for legacy v1 and any proposed future text schema. |
| PDF inspection | Page boxes, text/glyph appearance, line metrics, fonts, extraction/search and file size. |
| Print | Physical 100% scale output, margins, clipping and line-wrap comparison. |

A successful widget test or APK build does not establish Android IME behavior, PDF parity or print acceptance.

## 9. Phase 2 next actions

1. Review and approve the text-block/run contract boundaries; keep every proposed field clearly marked until approved.
2. Resolve the kashida interaction policy and define eligible joining behavior.
3. Expand the PoC corpus and separate screen, editing, persistence and PDF acceptance tests.
4. Run native Flutter baseline tests; use Quill only if a documented native gap justifies it.
5. Evaluate PDF shaping candidates separately with source/license/SDK/offline/release review.
6. Record Android device, PDF inspection and physical print results independently.
7. Only after evidence and owner review, define a reversible implementation scope and schema version boundary.

## 10. Current decision

**Text Engine: OPEN.** Requirements v1.2 is the authority. Native Flutter text is the baseline candidate; Quill and PDF shaping packages remain challengers. Schema v1 is frozen. No production code, migration, dependency, PDF export or template change is authorized by this draft.

**Phase 2: NOT CLOSED. Phase 3: NOT STARTED / DEFERRED.**


---

## 11. Candidate package and toolchain evidence snapshot (2026-11-20)

This is a metadata/source-document check, not a runtime PoC or adoption decision.

| Candidate | Current published metadata / claims | Compatibility and risk | Disposition |
|---|---|---|---|
| Flutter stable | Flutter 3.50.0 bundles Dart 3.14.0 (released 2026-11-11; see [Flutter What's New](https://docs.flutter.dev/release/whats-new)). | Current CI uses the unpinned `stable` channel; record the actual toolchain used for each run before making SDK-sensitive decisions. | Toolchain baseline to pin/record. |
| `flutter_quill` 11.6.0 | MIT; pub.dev metadata lists minimum Dart 3.12 and a broad dependency graph including Delta, localization, HTML conversion and native bridge packages. [Package](https://pub.dev/packages/flutter_quill) · [Versions](https://pub.dev/packages/flutter_quill/versions) | Raises the project's declared minimum SDK floor from its current `>=3.4.0` if adopted. RTL cursor/selection/IME and adapter mapping still require device tests. | Rich-editor challenger only. |
| `pdf_text_shaper` 1.1.1 | Apache-2.0; HarfBuzz FFI shaping; docs claim Arabic/Persian support, fallback fonts, line wrapping, vector glyph paths and an optional invisible Unicode text layer. [API/docs](https://pub.dev/documentation/pdf_text_shaper/latest/) · [License](https://pub.dev/packages/pdf_text_shaper/license) | Requires Dart 3.13+ and documents `pdf: ^3.13.0`; current app uses `pdf: ^3.11.3`. It depends on `ffi`/`harfbuzz_ffi`, supports Android but not Web, and its docs explicitly say complex nested mixed-bidi is not a complete Unicode Bidi Algorithm implementation. Vector paths can increase file size; invisible text is described as a pragmatic extraction bridge, not a custom CID/ToUnicode shaper. | Best PDF shaping PoC candidate so far, **not selected**. Requires SDK and `pdf` dependency review plus release/ABI/Arabic/PDF tests. |
| `arabic_pdf_fixer` 1.0.0 | Apache-2.0 facade over `pdf_text_shaper`; pub.dev shows an unverified publisher and one stable version. [Package](https://pub.dev/packages/arabic_pdf_fixer) · [Versions](https://pub.dev/packages/arabic_pdf_fixer/versions) | Adds a wrapper without a separate shaping engine; publisher provenance and maintenance history are weakly evidenced. | **Do not adopt by default**; evaluate the underlying shaper directly first. |

The latest `pdf_text_shaper` documentation's install example requires `pdf ^3.13.0`; the app currently pins the compatible range `pdf ^3.11.3`. The current stable Flutter/Dart release is new enough for the package's Dart floor, but adopting it would intentionally raise the project's supported minimum SDK and require a PDF dependency upgrade. Do not change `pubspec.yaml` until a controlled branch PoC proves the benefit and the minimum-toolchain policy is approved.

## 12. Kashida / Tatweel evidence and unresolved product policy

- Unicode classifies U+0640 ARABIC TATWEEL as **Join_Causing**; unlike dual-joining letters, it does not change its own shape. See [Unicode Core Specification — Arabic joining types](https://www.unicode.org/versions/Unicode16.0.0/core-spec/chapter-9/).
- W3C Arabic Layout Requirements explains that U+0640 has a visible glyph and enforces joining behavior; see [Arabic & Persian Layout Requirements](https://www.w3.org/TR/alreq/).
- W3C's justification guidance warns that simplistic insertion of U+0640 at candidate points can look poor and can affect copy/paste and search; see [Approaches to full justification](https://www.w3.org/International/articles/typography/justification.en.html).

Therefore REQ-TEXT-006 must not be reduced to “insert U+0640 anywhere between Arabic letters.” The product decision must distinguish:
1. **Authored Tatweel:** the user explicitly inserts U+0640; preserve it as part of the source text and verify joining/font behavior.
2. **Layout-time kashida:** a justification engine chooses typographically valid opportunities for a particular line/font; any visual insertion must not silently mutate the canonical source. Copy/search/PDF extraction behavior must be defined.
3. **Letterform elongation:** a more advanced typographic operation may alter glyph forms without simply inserting a Unicode character; this is outside the current implementation scope until explicitly specified.

The corpus must include dual-joining and right-joining letters, non-joining characters, diacritics (transparent to joining), ZWNJ boundaries, punctuation/digits, ligatures, line breaks, copy/paste and PDF extraction. The manual-versus-automatic behavior remains **OPEN**; no implementation is authorized by the requirement alone.


## 13. Owner decision — manual and automatic kashida evaluation (2026-11-20)

The project owner has selected **both modes for evaluation**, with an explicit benefit-versus-cost gate:

1. **Manual/authored Tatweel is in scope for support testing.** U+0640 is source text entered by the user and must be preserved exactly through editing, save/reopen and source round-trip.
2. **Automatic/layout-time kashida is in scope for a controlled PoC only.** It may affect visual layout at typographically valid opportunities but must not mutate canonical source text.
3. Automatic mode is **not approved for production adoption yet**. Compare it against the same baseline with automatic mode disabled, on identical content, fonts, device and toolchain. Measure latency (including tail behavior), memory, visual quality, line fitting, copy/search, persistence and PDF extraction.
4. If automatic mode introduces noticeable slowdown, instability, shaping defects or source/export inconsistencies whose cost outweighs its visual benefit, reject automatic mode and retain manual Tatweel support.
5. Do not invent a numerical performance threshold. Establish a repeatable baseline and agree the acceptance threshold before declaring Pass/Fail.

This decision resolves the product-policy question to **test both with a strict adoption gate**; it does not authorize a production implementation, dependency, schema change or PDF change. Schema v1 remains frozen.


## 14. Contract review findings — remaining decisions and implementation risks

This review is against the approved `REQUIREMENTS_SPEC_v1.2.md` and the current repository source. It is a review record, not approval to change production behavior.

### 14.1 Contract points that remain underspecified

| Area | Finding | Required clarification before implementation/acceptance |
|---|---|---|
| Paragraph direction | `auto` is listed but its initialization and persistence semantics are open. | Define whether auto is a one-time first-strong-character default or a continuously inferred direction; store the resolved base direction explicitly if stable editing is required. Keyboard/UI locale must not silently change it. |
| Alignment | Start/end/justify are listed without exact relationship to paragraph direction. | Define logical alignment semantics and mapping to Flutter/PDF APIs; specify treatment of center and legacy `textAlignment`. |
| Text runs | Run ordering and style inheritance are proposed, not normative. | Define whether runs are a lossless partition of source text, how adjacent equal styles normalize, and what happens to unknown style attributes. Keep REQ-TEXT-003 proposed until approved. |
| Selection offsets | The contract requires range-to-source mapping but does not define offset units. | Define UTF-16 code-unit offsets at Flutter API boundaries and grapheme-cluster-safe user operations; specify conversion and behavior for surrogate pairs, combining marks and ZWJ sequences. |
| Font metrics | Point size is named, but line height, baseline, leading and font fallback metric policy are not fully specified. | Define point conversion against A4 page-space units, metric rounding/tolerance, fallback order and missing-glyph failure reporting. |
| Measurement | Width/height and line boxes are returned, but comparison tolerances and overflow semantics are open. | Define content-box versus advance width, line-box/baseline values, clipping/overflow flags and deterministic comparison tolerances. |
| Editing history | Undo/redo appears in the corpus, but command granularity and selection restoration are not defined. | Specify transaction boundaries, composition commits, selection restoration and redo invalidation. |
| Bidi controls | Isolates/overrides are mentioned without a sanitization/display policy. | Define supported Unicode bidi control characters, preservation, visualization/debugging and export behavior. Do not strip authored source implicitly. |
| Kashida | The owner decision now requires both manual and automatic modes to be evaluated, not automatically adopted. | Define a typographic eligibility algorithm, line-specific justification scope, copy/search semantics and performance acceptance threshold before automatic mode can pass. |
| PDF parity | “Same canonical source” is stated, but exact parity tolerances and extraction normalization are open. | Define line-break/geometry tolerances, extraction order, font embedding checks, text-search normalization and print measurement method. |

### 14.2 Existing automatic-kashida code found during source inspection

The current `lib/widgets/exam_paper_template.dart` contains private helpers `_withKashida` and `_stretchArabicToWidth`. They add U+0640 to derived strings used by the template painter. This is existing renderer behavior, not a newly authorized implementation.

Source-level risks requiring targeted tests/review:

- Candidate detection is based on adjacent code points and a local right-joining exclusion set; it does not implement the complete Unicode Arabic joining-property model.
- Combining marks are not explicitly skipped as transparent characters when discovering joining opportunities, so a base-letter + mark + base-letter sequence can be treated differently from the underlying joining sequence.
- The helpers do not expose candidate positions, inserted-count diagnostics, or a source-to-display range map.
- The fixed insertion interval and bounded width-stretch loop are heuristics; no evidence yet demonstrates typographic quality across fonts, line widths, ligatures or diacritics.
- The current helper tests are absent from the shared native test suite because the implementation is private and embedded in a template painter. A later isolated adapter/service PoC would make it testable without broadening production behavior.

The derived display string appears to be passed to painting rather than assigned to the document model, but this source inspection alone is not a save/copy/search/PDF proof. Verify those paths separately before concluding source immutability end-to-end.

### 14.3 Native Flutter test starter — current status

A starter test file has been authored at `test/engine_poc/native_text_engine_corpus_test.dart`. It covers a first executable subset of TextPainter layout, mixed-script source preservation, styled spans, digits/symbols, explicit Tatweel round-trip in schema v1, and TextField controller behavior.

The file has since been expanded to 33 authored test cases. The original 17-case starter was included in successful CI run `44788583066` on exact commit `a099abbc64e9f02f8d4ed98f7f9fef8f48936c13` (Analyze, Test, Release APK build and artifact upload passed). A second batch of 16 cases is authored on the current PR branch and remains pending its own CI result. A widget test using `tester.enterText` is not a physical keyboard/IME test; it must not be reported as Android IME acceptance. The UTF-16 fixture documents Dart string offset semantics; it does not prove grapheme-safe selection behavior in the editor.

Automatic kashida performance and visual acceptance remain untested. Do not add a brittle wall-clock assertion to ordinary CI; use a repeatable benchmark protocol on a fixed device/toolchain and agree a regression threshold before pass/fail.

### 14.4 Review disposition

- Native Flutter `TextPainter`/TextSpan/TextField remains the first baseline candidate.
- The 33 authored tests are an initial subset, not the complete 102-case corpus. Only the original 17-case batch has a recorded green CI checkpoint; the latest 16-case expansion remains pending CI.
- Actual Android IME/caret/selection, font fallback, automatic kashida quality/performance, PDF extraction, PDF parity and physical print remain open.
- No production code, dependency, schema, PDF pipeline or template geometry was changed by this review.

**Text Engine contract: REVIEWED WITH OPEN ITEMS — NOT APPROVED FOR PRODUCTION. Phase 2 remains OPEN.**
