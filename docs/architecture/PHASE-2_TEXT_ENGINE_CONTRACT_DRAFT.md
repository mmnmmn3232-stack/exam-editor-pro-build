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
