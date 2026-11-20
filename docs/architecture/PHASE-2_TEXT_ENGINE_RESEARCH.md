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


---

## Requirements v1.2 alignment — Text Engine kickoff (2026-11-20)

**Authoritative requirements:** `REQUIREMENTS_SPEC_v1.2.md` on `main`, blob `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e`. The copy `docs/requirements/REQUIREMENTS_SPEC.md` on this research branch is version 1.1 (blob `20bf11a6977187366d823523805e35c9335df4b4`) and is historical only; it is not the current requirements authority. Do not merge or use that v1.1 copy as the implementation contract.

### Text requirements and current source evidence

| Requirement | Approval status in v1.2 | Current verified state | Phase 2 disposition |
|---|---|---|---|
| REQ-TEXT-001 Arabic | Approved | Main has exam-level `examLanguage` and uses RTL `Text`/question measurement when the exam is Arabic. | Partial; no persisted per-paragraph direction or full shaping/IME acceptance. |
| REQ-TEXT-002 English | Approved | Main supports an exam-level English direction and LTR question rendering. | Partial; mixed-direction paragraphs/runs inside one exam are not modeled. |
| REQ-TEXT-003 independent formatting | Proposed | `ExamElement` stores whole-element bold/italic/alignment; no persisted inline text-run model. | Do not treat as an approved schema requirement; evaluate a minimal run model. |
| REQ-TEXT-004 Unicode Bidi/HarfBuzz study | Proposed | Research note identifies native Flutter primitives and PDF shaping candidates. | Research/PoC only; no dependency selected. |
| REQ-TEXT-005 partial text enlargement | Approved | No range-level text selection/style payload is persisted by the current `ExamElement` schema. | Gap to specify and test without changing legacy v1 interpretation. |
| REQ-TEXT-006 Arabic kashida | Approved — verify | No verified kashida/justification implementation or test is recorded in main. | Add to the Arabic corpus; define where it is allowed and prove glyph connection/field-boundary safety. |

### Verified implementation boundary on main

- `ExamElement` schema v1 stores content, optional font size, bold/italic flags and `textAlignment`; it does not store paragraph direction, font family, line height/baseline, structured text runs or shaping metadata.
- `ExamDocument.examLanguage` is persisted at exam level (`ar` or `en`). It does not represent mixed paragraph direction within one exam.
- The editor renders text with Flutter widgets and measures question height using the current layout helper. Existing style controls are whole-question controls, not a persisted inline-run editor.
- Current PDF export rasterizes the rendered widget into a PNG on fixed A4. It cannot prove selectable/searchable PDF text, embedded font behavior or independent PDF shaping.
- Schema v1 is frozen. Do not add implicit unit conversion or reinterpret existing values. Any future richer text payload must be versioned and preserve existing v1 documents.

### PoC evidence and limits

`test/engine_poc/text_rtl_poc_test.dart` exists on this branch and covers Arabic RTL constrained wrapping/measurement, styled spans within an RTL paragraph, and an editable TextField accepting Arabic/mixed Latin text with cursor-at-end assertions. The current branch head `7b0be7bc406f83fd877bd1ae4941263f48fb625c` passed CI run `44625494862`, including Analyze, Test, Release APK build and artifact upload. This is automated CI evidence for that exact branch commit; it is not physical Android cursor/IME testing, PDF parity, print acceptance or proof that the same PoC code is on main.

### Text Engine next gate

1. Define the smallest versioned text-block contract needed for paragraph direction, style runs, font resolution, line metrics and kashida behavior; retain schema v1 unchanged.
2. Extend one shared corpus to include Arabic punctuation/diacritics, kashida, Arabic–Latin–Arabic runs, English paragraphs inside Arabic exams, Arabic-Indic and Latin digits, brackets/math symbols, narrow-column wrapping, long paragraphs, selection/caret, paste and IME composition.
3. Compare native Flutter `TextPainter`/`EditableText` against Quill only where the required editing operations exceed the native baseline. Keep Quill an adapter-isolated challenger.
4. Evaluate PDF Arabic shaping separately; `pdf_text_shaper` is a PoC candidate, not an approved dependency. Do not adopt `arabic_pdf_fixer` or any other wrapper without source, license, SDK, offline, size and output review.
5. Record authored tests, executed CI, physical Android evidence, preview/PDF comparison and physical print as separate evidence classes.
6. Do not change production code, schema, package dependencies or PDF export until the text contract and a reversible PoC scope are reviewed.

**Status:** Text Engine remains OPEN. Research exists; the v1.2 kashida requirement and persisted paragraph/run contract need reconciliation. No package or production implementation is approved by this update.
