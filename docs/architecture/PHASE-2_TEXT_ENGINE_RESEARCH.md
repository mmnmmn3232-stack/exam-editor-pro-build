# Phase 2 — Text Engine Research Note

**Date:** 2026-11-19  
**Status:** Candidate comparison; no final editor dependency approved  
**Scope:** Arabic-first exam text editing inside a page-based exam document; RTL, mixed-script, typography, editing, source serialization, pagination and PDF fidelity.

## Requirements

The text engine must support:
- Arabic RTL with punctuation, diacritics, and correct bidi behavior.
- Mixed Arabic/Latin/numerals/scientific notation without visual reordering errors.
- Line wrapping and reliable text measurement at constrained exam-column widths.
- Editing, caret/selection, IME composition, partial formatting, and a predictable style model.
- Stable source serialization and document migration.
- Consistent measurements/rendering between screen preview and PDF.
- Long content, multi-paragraph questions, and page-flow behavior without tying text data to viewport coordinates.

## Candidate A — Flutter native text primitives (baseline)

Use Flutter `Text`, `TextSpan`/`RichText`, `TextPainter`, and editing primitives (`TextField`/`EditableText`) with a product-owned text-run model.

**Strengths**
- Direct control over layout/measurement, font selection, bidi direction and integration with the page/canvas.
- No additional rich-text dependency for the baseline.
- Product-owned serialization can be designed to fit typed document content and page-flow rules.

**Risks / gaps**
- A complete rich-text editing experience (partial formatting, selection-aware toolbar, inline attributes, robust editing commands and undo/history) is application work, not automatically supplied by `TextSpan`.
- Text display and editable text-field behavior must be tested separately; `Text.rich` is not itself a rich-text editor.
- Manual implementation can become complex if rich editing requirements expand; contract and command/history integration must prevent ad hoc mutations.

Official references:
- https://api.flutter.dev/flutter/widgets/Text-class.html
- https://api.flutter.dev/flutter/widgets/RichText-class.html
- https://api.flutter.dev/flutter/material/TextField-class.html

## Candidate B — Flutter Quill / Delta

Flutter Quill is a Flutter rich-text editor using a Delta document model and supports serialization to Delta JSON.

**Strengths**
- Mature rich-text editing controls and selection/style operations.
- Delta JSON provides a documented serialization route and a structured text document representation.
- Provides a challenger for paragraph-level formatting, rich paste, editing toolbar and selection use cases.

**Risks / fit checks**
- Its document model is a rich-text document, not our canonical paged exam document; it must not become the source of page geometry, question identity, numbering, pagination or other exam semantics.
- Evaluate RTL and mixed Arabic/Latin cursor/selection behavior on actual Android, not only rendered appearance.
- Embed/inline content and rich paste need a controlled schema mapping.
- PDF export integration must be tested against our independent PDF renderer; storing Delta is not proof of PDF fidelity.
- Assess package maintenance, license, APK/dependency size and regression tests before adoption.

Official reference: https://pub.dev/packages/flutter_quill

## Comparison

| Criterion | Native Flutter text | Flutter Quill |
|---|---|---|
| Basic Arabic editing | Baseline; verify on Android | Must verify on Android |
| Rich inline/block styles | Product-owned run model; editing requires implementation | Built-in editor and formatting operations |
| Measurement and page layout integration | Direct TextPainter control | Requires mapping document blocks/runs to our page layout |
| Persistence | Product-owned typed text/run JSON | Delta JSON; adapter required for canonical schema |
| Selection and toolbar | Build required for advanced use | Built-in rich-text interaction |
| Document-model lock-in | Lower | Higher unless Delta is isolated behind adapter |
| Dependency cost | Minimal | Additional package and transitive dependency cost |
| Decision | Baseline PoC | Challenger PoC only if native requirements justify it |

## Existing PoC status

The repository already contains `test/engine_poc/text_rtl_poc_test.dart` with initial native Flutter checks for Arabic/mixed-script wrapping and editable text. Source exists, but execution and device-level visual/cursor checks are pending. Authored test cases are not reported as passing.

## Validation corpus and gates

Use one shared corpus across candidates:
1. Arabic plain paragraph and punctuation.
2. Arabic with diacritics.
3. Arabic mixed with English names/terms.
4. Arabic mixed with Latin equations and operators.
5. Arabic-Indic and Latin numerals.
6. Parentheses, brackets, quotation marks, commas and question marks.
7. Narrow question column and long wrapping.
8. Inline bold/italic/underline and different font sizes within one paragraph.
9. Selection, cursor navigation, paste, keyboard/IME composition and switching Arabic/English keyboard.
10. Save/reopen, schema round-trip, undo/redo, and partial-span edits.
11. Actual bundled Arabic font and Latin fallback.
12. Preview-to-PDF comparison: line breaks, metrics, font embedding, selection-independent output and no clipping.

## Preliminary engineering posture

Keep Flutter native text primitives as the baseline. Flutter Quill is a challenger, not a default adoption. If native primitives satisfy editing requirements, prefer the product-owned text-run model to preserve direct page-layout integration and avoid coupling the canonical exam schema to Quill Delta. If rich editing needs exceed the native baseline, run the Quill PoC with the same corpus and build a strict Delta adapter; do not persist Quill as the canonical exam document.

No package change or production implementation is authorized by this research note. Runtime evidence is still needed.
