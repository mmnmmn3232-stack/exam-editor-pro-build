# Phase 2 — Chemistry Engine Research Note

**Date:** 2026-11-19  
**Phase:** Phase 2 — Engine Map & Technology Research  
**Status:** Research note / shortlist only — no package selected  
**Scope:** Offline-first school exam editor; chemistry notation must be editable through preserved source, render reliably, and export/print accurately.

## Objective

Evaluate chemistry rendering approaches without prematurely selecting a package or conflating a renderer with a complete chemistry editor. A chemistry source model must remain portable and editable; the renderer is a replaceable implementation.

## Candidate baseline

### A. Existing `flutter_math_fork`

- Already present in the project dependency baseline.
- Keep it as a reference renderer and regression baseline for mathematical notation.
- Do not assume its math support alone proves chemistry coverage; validate `mhchem` commands, charges, state symbols, reaction arrows, organic notation, error handling, and PDF output.
- Avoid replacing a working dependency until a measured PoC shows a clear improvement.

### B. `flutter_tex` / MathJax

Official Pub.dev documentation describes offline rendering after setup and multiple rendering paths, including `Math2SVG` (SVG rendered within Flutter) and `TeXView` (WebView-based HTML/JavaScript content). It advertises LaTeX, TeX, MathML and AsciiMath support.

**Strengths to investigate**
- Broad notation coverage and MathJax ecosystem.
- Chemistry/math rendering and alternate rendering modes.
- Offline package setup is advertised.

**Risks / verification**
- APK/bundle size and initialization cost.
- Android release behavior and dependency/permissions requirements.
- Whether the SVG path supports our required chemistry cases and font needs.
- Whether WebView is necessary for any required case.
- Stable layout measurements, error fallback, and export/print fidelity.
- No assumption that its rendered output is editable: canonical chemistry source must remain in our model.

Official reference: https://pub.dev/packages/flutter_tex

### C. `val_latex` / `val_latex_flutter` (new candidate)

Pub.dev describes `val_latex` as pure Dart and advertises LaTeX, RTL math, `mhchem` commands (including `\\ce` and `\\pu`), diagnostics rather than thrown rendering errors, source spans, and layout output. Its Flutter companion supplies widgets.

**Strengths to investigate**
- No WebView or JavaScript runtime in the described pure-Dart core.
- Advertised chemistry support through mhchem.
- RTL math and source-span mapping could be relevant to editing and selection.
- Render-agnostic layout output may allow screen and export integrations.

**Risks / verification**
- Very recent package and limited maturity/history; published package claims are not proof of product fit.
- Verify actual `mhchem` coverage, especially reactions, ionic charges, state symbols, organic structures, unusual notation and school-level edge cases.
- Verify Flutter widget API, Android release build, offline operation, bundled font licenses, package graph, stability, and layout consistency.
- Source-span mapping is not equivalent to a production chemistry editor; structured chemical editing and round-trip behavior still require product-owned design.

Official references:
- https://pub.dev/packages/val_latex
- https://pub.dev/packages/val_latex_flutter

## Comparative posture

| Criterion | flutter_math_fork | flutter_tex | val_latex |
|---|---|---|---|
| Already in app baseline | Yes | No (candidate) | No (candidate) |
| Rendering approach | Flutter/Dart math renderer | MathJax with SVG and WebView paths | Pure Dart parser/layout core |
| Chemistry/mhchem evidence | Must test | Advertised MathJax chemistry support | Advertised mhchem support |
| Offline | Must verify cases | Advertised after setup | Core described as self-contained |
| WebView required | No | Only for TeXView path; Math2SVG is another path | No |
| Maturity risk | Lower relative to new candidates | Evaluate release history/dependency health | High: very new |
| Editable chemical structure | Not established | Not established | Not established |
| Final selection | Not approved | Not approved | Not approved |

## Required shared chemistry corpus for PoC

All candidates must render the same inputs and preserve the source unchanged through save/reopen:

1. Simple formula: `H_2O`, `CO_2`, `NaCl`.
2. Subscripts/superscripts and ion charge: `Fe^{2+}`, `SO_4^{2-}`, `NH_4^+`.
3. State symbols: `(s)`, `(l)`, `(g)`, `(aq)`.
4. Reaction arrows: forward, reversible/equilibrium, and conditions above/below arrows.
5. Balanced equations and coefficients: `2H_2 + O_2 \rightarrow 2H_2O`.
6. Ionic equations and electron notation.
7. Organic school-level formulas: condensed formulas and common bonds/functional groups; assess whether text notation or diagram primitives are appropriate.
8. Arabic surrounding text, RTL mixed with Latin symbols/numbers, punctuation and formula alignment.
9. Long expressions, wrapping, narrow question width, baseline and font sizing.
10. Malformed/unsupported source: readable fallback and diagnostics without editor crash.

## PoC acceptance gates

- Offline after installation, including airplane-mode testing.
- Android debug and release builds succeed.
- Render each corpus case with screenshots and record known failures.
- Formula source persists exactly or through a documented normalization/round-trip rule.
- Layout dimensions are measurable and stable enough for page flow.
- Preview and PDF/print output are compared at actual exam sizes.
- Error states are recoverable and do not crash or silently discard source.
- License and bundled fonts/dependencies reviewed.
- APK size, startup, memory and repeated rendering measured.
- The engine is integrated behind a chemistry-rendering contract so a candidate can be replaced without changing the canonical document schema.

## Preliminary engineering recommendation

Keep `flutter_math_fork` as the existing baseline. Compare it against `flutter_tex` using its non-WebView SVG route where practical, and `val_latex`/`val_latex_flutter` as the lightweight/new challenger. Do not select a winner yet. The shared corpus, runtime evidence, source preservation, offline/release checks, PDF comparison and license review are required before adoption.

This research is chemistry-specific. It does not reopen Phase 1, introduce a production dependency, or begin implementation.
