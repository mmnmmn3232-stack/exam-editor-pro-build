# Phase 2 — Math Engine Candidate Research

**Date:** 2026-11-19  
**Status:** Candidate shortlist and test design; no renderer or dependency approved  
**Scope:** School-level equations, source preservation/editing, constrained layout, offline Android, and PDF output

## 1. Math Engine responsibilities

The Math Engine owns math source, validation/diagnostics, parsing/rendering, formula layout/measurement, source selection/editing workflow, and math-specific export representation. It does not own page geometry, question numbering, persistence transactions, or general text formatting.

Math source must remain editable and portable. Rendered glyphs or image captures are not canonical math data.

## 2. Candidate A — Existing flutter_math_fork (baseline)

The repository already uses `flutter_math_fork`, so it is the baseline and must be tested before replacement.

Documented capabilities:
- Pure Dart/Flutter TeX rendering.
- KaTeX-inspired TeX parser and Flutter AST renderer.
- Inline and display math styles.
- Error fallback callback.
- AST/parser can be invoked directly.
- `SelectableMath` is documented as experimental and selectable/copyable, with limitations.

Risks/limits to verify:
- Package has not recently advanced in the same way as newly published candidates; check maintenance/version at decision time.
- Selectability does not equate to source editing, structured editing, or robust cursor semantics.
- TeX coverage and parser differences from upstream KaTeX must be tested against the school corpus.
- Equation line breaking, complex nesting, matrices, overflow, RTL, font metrics and PDF output are unproven for this app.
- Existing dependency should not be removed until replacement is proven and legacy formulas remain renderable.

References:
- https://pub.dev/packages/flutter_math_fork
- https://pub.dev/documentation/flutter_math_fork/latest/index.html

## 3. Candidate B — val_latex / val_latex_flutter (new challenger)

Package documentation advertises:
- Pure Dart parser and layout engine; no WebView, JavaScript or native code.
- TeXbook-style math layout and OpenType MATH font support.
- Broad LaTeX/AMS command and environment coverage.
- Matrices, align/gather/multline/cases, text, tables and several package-like feature sets.
- mhchem support, including chemical source commands.
- RTL math direction and Arabic/Arabic-Indic/Persian digits.
- Width-aware line breaking and layout reuse for changing width.
- Diagnostics rather than throwing for malformed/incomplete input.
- Source spans on nodes, selection mapping/hit testing, and normalized TeX serialization.
- Isolate-based background layout is advertised.

Potential value: it may cover a broader school math corpus, RTL requirements, and source-aware editing infrastructure while remaining Dart and avoiding WebView.

Risk assessment:
- Newly published and rapidly evolving; package feature claims require executable verification.
- No evidence yet of its complete behavior in our exact exam editor, A4 renderer, or PDF stack.
- Advertised parse/layout microbenchmarks are vendor-provided and not comparative device measurements.
- Font licensing and bundled-font obligations must be audited.
- Editing source spans and selection mapping do not automatically provide a full formula editor UI.
- Verify dependency versions, release build, memory, layout stability and error fallback.

References:
- https://pub.dev/packages/val_latex
- https://pub.dev/packages/val_latex_flutter

## 4. Candidate C — flutter_tex (MathJax path)

The package documentation describes:
- MathJax-based rendering.
- LaTeX, TeX, MathML and AsciiMath formats.
- `Math2SVG` / `TeXWidget` paths advertised as pure Flutter SVG rendering without WebView.
- `TeXView` path for advanced webview-based rendering.
- Offline setup after required assets/setup are provided.

Potential benefits: broad MathJax compatibility and a fallback candidate for expressions unsupported by other renderers.

Risks:
- Installation/setup and asset bundling require verification; offline claims are not assumed proven.
- WebView path may add platform complexity, memory, startup and layout synchronization risk; it is not preferred by default.
- SVG path may have cost and interaction limitations.
- PDF integration, source editing, sizing and Android release compatibility remain untested.

Reference:
- https://pub.dev/packages/flutter_tex

## 5. Candidate matrix (evidence status)

| Criterion | flutter_math_fork | val_latex | flutter_tex |
|---|---|---|---|
| Existing project dependency | Yes | No | No |
| Pure Dart/Flutter rendering | Yes | Advertised | Math2SVG path advertised |
| TeX/LaTeX rendering | Yes | Advertised broad coverage | Yes |
| RTL math | Must test | Explicitly advertised | Must test |
| Matrices/advanced environments | Verify corpus | Broad support advertised | MathJax-based; verify corpus |
| Chemical mhchem | Not established | Advertised | MathJax-based; verify setup |
| Source mapping/editing | AST; editing not established | Source spans/hit-test/serialization advertised | Not established |
| WebView required | No | No | Only TeXView advanced path |
| PDF/export | Must test | Must test adapter | Must test adapter |
| Maintenance/maturity risk | Existing/older baseline | High: new package | Moderate; setup/architecture risks |
| Selection posture | Baseline PoC | Strong challenger PoC | Fallback/challenger PoC |

Package marketing and docs are not runtime test evidence. No scoring or adoption decision is made.

## 6. Shared math validation corpus

Test all candidates with identical inputs and capture rendering, bounds, diagnostics and source round-trip:
1. Basic arithmetic, decimals, fractions and mixed numbers.
2. Nested fractions and complex numerator/denominator.
3. Square, cube and nested roots.
4. Superscripts, subscripts, multi-level scripts and limits.
5. Parentheses/brackets with scalable delimiters.
6. Algebraic expressions, polynomial expansion and factorization.
7. Quadratic formula, simultaneous equations and inequality symbols.
8. Summations, products, integrals, limits and Greek letters.
9. Matrices, determinants, arrays, cases and aligned equations.
10. Long formulas under narrow width and break points.
11. Arabic text within math, Arabic-Indic/Persian digits, RTL direction and mirrored delimiters where expected.
12. Malformed/incomplete TeX while the user is typing; error fallback must not crash or lose source.
13. Save/reopen, source serialization, migration and edit of a formula.
14. Font coverage, baseline alignment with surrounding Arabic text, size scaling.
15. Preview vs PDF output, clipping, font embedding, vector sharpness, line wrapping and export size.
16. Offline first launch and subsequent operation.

## 7. Math editing and data architecture

- Persist the authored source and stable math element ID, not rendered output.
- The initial source format can be TeX/LaTeX with a versioned wrapper, explicit display/inline mode, direction, style and optional macro context.
- Renderer-specific ASTs/layout objects must be derived caches, not canonical persisted data.
- If multiple renderers are retained, isolate them behind a renderer adapter with capabilities and diagnostics.
- Editing may initially use source editing with preview; a visual formula editor is a separate feature and must not be implied by rendering/selection support.
- Renderer errors must be localized to the formula and preserve the original source for correction.
- Macro definitions and any document-wide context must be scoped, serialized and validated rather than leaking across exams.

## 8. Provisional engineering recommendation

1. Run the existing `flutter_math_fork` baseline first against the corpus.
2. Run a challenger PoC for `val_latex_flutter`, with extra attention to RTL, source selection, matrices, cases, error recovery, width measurement, and offline behavior.
3. Use `flutter_tex` only where MathJax compatibility fills a demonstrated gap; compare Math2SVG and WebView paths separately.
4. Do not replace the current renderer or add dependencies before runtime, device and PDF evidence.
5. Keep the canonical exam schema renderer-neutral and preserve TeX source.

## 9. Decision gates

A renderer cannot be selected until:
- Android debug and release builds succeed with compatible SDK/dependency versions.
- Corpus rendering is correct enough for school content and failures are diagnosed.
- RTL and mixed-script output is verified.
- Width/baseline/overflow behavior is deterministic.
- Save/reopen/source edit round-trip works.
- PDF output is measured and reviewed.
- Offline operation, performance, memory, APK size, licensing and maintenance risks are reviewed.
- Existing document compatibility and migration behavior are explicitly tested.

No production code or dependencies were changed in this research pass.
