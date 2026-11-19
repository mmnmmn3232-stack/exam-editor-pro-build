# Phase 2 — Text Engine RTL & PDF Shaping Research

**Date:** 2026-11-19  
**Status:** Research addendum; no dependency or production-engine approval  
**Scope:** Arabic-first exam text editing, constrained A4 layout, mixed bidi content, and PDF shaping

## 1. Research question

The native text baseline and Flutter Quill challenger were already identified. This addendum addresses a separate high-risk boundary: screen text can look correct while PDF text shaping, font metrics, line wrapping, or mixed bidirectional runs fail. Editor behavior, layout measurement, and PDF output must be evaluated independently.

## 2. Native Flutter text — verified capabilities

Flutter exposes:
- `TextSpan` / `RichText` for mixed style runs within a paragraph.
- `TextPainter` for constrained layout, measuring width/height, line metrics, and painting a styled span tree to a canvas.
- Explicit `TextDirection` for resolving start/end alignment and bidirectional text.
- Editable primitives (`TextField` / `EditableText`) for caret, selection, keyboard/IME interaction.

This is sufficient for a product-owned text model and controlled page renderer, but it does **not** provide a complete exam-specific rich-text editor, command system, style-selection toolbar, history, or schema. Those capabilities would have to be implemented and governed by our own contracts.

Official Flutter references:
- https://api.flutter.dev/flutter/widgets/RichText-class.html
- https://api.flutter.dev/flutter/painting/TextPainter-class.html
- https://api.flutter.dev/flutter/painting/TextPainter/layout.html
- https://api.flutter.dev/flutter/dart-ui/TextDirection.html

## 3. Arabic and bidi requirements

Do not infer paragraph direction from the current keyboard as the persisted document direction. The paragraph direction is document content/layout metadata and should be stable across editing sessions. Keyboard switching must not unexpectedly reorder existing content.

Required tests include:
- Arabic-only text, punctuation and Arabic diacritics.
- English-only paragraphs inside an Arabic exam.
- Mixed Arabic + English names/terms and Latin equations.
- Arabic and Latin numerals, signs and operators.
- Leading neutral characters (parentheses, quotation marks, numbers) before the first strong character.
- Nested/adjacent RTL and LTR runs, parentheses/brackets, question marks, commas, colons and mathematical symbols.
- Cursor movement, selection extension, delete/backspace, paste, and IME composition at RTL/LTR boundaries.
- Save/reopen without direction changes.

Use explicit paragraph direction as part of the text block's canonical style/metadata; use a deterministic policy for new paragraphs. Any auto-direction helper may assist initial direction selection, but must not silently rewrite established direction when the content changes.

## 4. Flutter Quill — challenger only

Flutter Quill is a rich text editor that stores documents using Quill Delta JSON and supports rich formatting and serialization.

Potential benefits:
- Rich editing, selection and formatting operations already implemented.
- Delta provides a structured serialized representation and can be stored as JSON.
- Useful for prototyping advanced inline formatting, clipboard/paste and selection-aware controls.

Risks for Exam Editor Pro:
- Delta is a rich-text document format, not the canonical ExamDocument/page/question model.
- The editor must remain constrained by exam element/page layout; Quill must not own page dimensions, question identity, numbering, pagination, or exam semantics.
- Arabic mixed-script caret/selection/IME behavior must be tested on real Android hardware.
- Conversion/export packages must not be assumed to preserve source semantics or PDF fidelity.
- Package support, version, license, transitive dependencies, APK size and maintenance must be reviewed at selection time.

Official reference:
- https://pub.dev/packages/flutter_quill

**Architecture rule:** If Quill is adopted, isolate it behind a TextEngine adapter and store either product-owned typed text runs or a versioned Delta payload behind an adapter. Do not make Quill's document model the global canonical exam schema.

## 5. PDF Arabic shaping — additional candidate identified

### `pdf_text_shaper` (HarfBuzz-backed)
Package documentation describes complex-script shaping for Dart's `pdf` package using HarfBuzz, rendering shaped glyph outlines, font fallback, wrapping, and an optional invisible Unicode layer intended to preserve PDF search/copy semantics.

Potential benefit: this may address Arabic contextual glyph shaping and mark positioning where the baseline PDF text widgets fail.

Known package/documentation limitations and risks:
- Web is not currently supported by its native backend.
- Mixed bidirectional paragraphs use script-run direction handling and are not documented as a complete Unicode Bidi Algorithm implementation; complex nested RTL/LTR must be tested.
- Glyph outlines can increase PDF size.
- It requires a compatible Unicode OpenType font and font licensing review.
- Native HarfBuzz FFI resource lifecycle must be handled correctly.
- Package's stated Dart SDK requirement and current Flutter project SDK compatibility have not been verified.
- Search/copy layer is described as a pragmatic invisible Unicode layer; extraction fidelity must be tested.

References:
- https://pub.dev/packages/pdf_text_shaper
- https://pub.dev/documentation/pdf_text_shaper/latest/

### `arabic_pdf_fixer` (wrapper/secondary candidate)
A recently published package describes a facade over `pdf_text_shaper` with RTL-friendly PDF widgets. It is not independently approved. Its publisher verification, maintenance history, API stability, license, dependency graph, and direct use vs wrapper trade-offs require review. Prefer evaluating the underlying shaping engine directly before adding an extra abstraction.

Reference:
- https://pub.dev/packages/arabic_pdf_fixer

## 6. PDF architecture conclusion

Keep screen text rendering and PDF text rendering as separate output adapters over the canonical document text model. Both must consume the same source, runs, font choices, paragraph direction, and formatting metadata, but each renderer may implement layout/shaping independently.

Do not:
- Rasterize all text merely to hide shaping problems as a default.
- Use PDF-exported/visually reshaped text as the canonical editable source.
- Assume a successful Flutter preview proves PDF correctness.
- Add a PDF shaping package before a comparative runtime/export PoC.

Vector-shaped glyph output may be an acceptable PDF trade-off if it preserves visual clarity, page layout, and practical search/copy behavior; file size and text extraction are measurable gates.

## 7. Unified PoC corpus

Run the same corpus against native Flutter text and any Quill challenger, and separately compare the screen result with PDF:
1. Standard Arabic paragraph with punctuation.
2. Arabic with diacritics.
3. English-only paragraph in the Arabic exam.
4. Arabic mixed with Latin name/term.
5. Arabic mixed with equation, signs and Latin variables.
6. Arabic/Latin/Arabic-Indic numerals in one paragraph.
7. Parentheses, brackets, quotation marks and neutral-leading content.
8. Inline bold, italic, underline, font size and color changes.
9. Narrow columns, long paragraphs and line-boundary stress.
10. Caret movement and selection across script boundaries.
11. IME composition, keyboard language switching, paste, undo/redo.
12. Save/reopen and exact source serialization round-trip.
13. Font fallback with actual bundled Arabic and Latin font files.
14. PDF wrapping, shaping, line metrics, clipping, selectable/searchable text, font embedding, page breaks and file size.
15. Repeat on supported Android OS/device profiles and compare preview/PDF/physical print where possible.

## 8. Provisional engineering posture

- Native Flutter text remains the baseline for rendering, measurement and basic editing because it gives direct integration with the exam's page geometry and minimizes dependency/model coupling.
- A product-owned TextBlock/TextRun model and command-based editing remain the target architecture, subject to the contract review.
- Flutter Quill is a conditional challenger if the required rich-editing feature set proves materially too expensive to implement natively; it is not approved as the canonical document model.
- PDF Arabic shaping is a separate risk. `pdf_text_shaper` is a newly identified PoC candidate, not an adopted dependency.
- No packages were installed, no production code was changed, and no runtime/device/PDF test has been executed in this research pass.

## 9. Decision gates

No final Text Engine decision until evidence covers:
- Android runtime compatibility and release build.
- Correct Arabic shaping and bidi behavior at cursor/selection boundaries.
- Editing, rich styles and source round-trip.
- Deterministic constrained-width measurement.
- Preview/PDF line and metrics consistency within defined tolerances.
- PDF Arabic shaping, font embedding, visual correctness and extraction/search behavior.
- Offline operation, performance/memory, package size and licenses.
- Dependency and migration impact against legacy ExamDocument elements.



## 10. Cross-engine persisted text contract status (2026-11-19)

Direct inspection of the current `ExamElement` model confirms it stores text content, optional fontSize, bold/italic flags and a textAlignment string, but does not persist paragraph TextDirection, font family, line-height, baseline, structured text runs or shaping metadata. The RTL PoC sets TextDirection.rtl and TextAlign.right explicitly in test code; this demonstrates a test setup, not a persisted document contract or production behavior.

The current PDF export rasterizes the rendered widget, so it cannot establish PDF text shaping parity, embedded-font behavior or selectable/searchable text. P7 remains open until a versioned text-block/run contract and a shared Arabic/mixed-script preview/PDF corpus are validated. Do not infer PDF Points font metrics directly from element geometry; define typography and page-space conversion separately.
