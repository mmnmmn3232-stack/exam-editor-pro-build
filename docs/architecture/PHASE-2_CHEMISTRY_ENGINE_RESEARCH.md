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


## Current E5 redesign and technology-gate alignment — 2026-11-30

**Controlling architecture:** The owner-approved current release-one E5 design is C1–C4/F1–F4, not the earlier six-domain C1–C6 design. The detailed contracts and acceptance suites are in the central functional audit register and its §8.14.9 final traceability closure.

| Component | Current responsibility | Current acceptance specification |
|---|---|---|
| C1 | Chemical Editor / authoring orchestration inside the primary question editor | C1-T01…C1-T15 |
| C2 | Formula Processor: typed formula model, parsing/editing, groups, subscripts/superscripts, ionic charges and source preservation | C2-T01…C2-T17 |
| C3 | Equation Processor: typed reaction model, formula delegation to C2, separate parse/check/balance, coefficient-only balancing and teacher approval | C3-T01…C3-T20 |
| C4 | Validation Engine: staged local validation, rule provenance, scientific status/severity and teacher-intent decisions | C4-T01…C4-T20 |

### Scope correction: JSME

JSME is a browser-based molecular-structure editor. Its molecule/atom/bond drawing workflow belongs to the separately governed L3-A molecular-structure extension, not the current F1–F4 release-one scope. Do not add JSME to the current E5 dependency set or use its absence to block F1–F4. Reconsider only after a separate L3-A approval.

Reference: https://jsme-editor.github.io/

### Renderer/editor candidate shortlist — no selection yet

| Candidate | Why it remains in the PoC | Risks / verification gates |
|---|---|---|
| Existing `flutter_math_fork` 0.7.4 | Current project dependency and incumbent baseline | Chemistry/mhchem coverage is not established by math rendering alone; verify exact C2/C3 corpus and error behavior. |
| `val_latex_flutter` with `val_latex` core | Pure Dart/native Flutter; advertises mhchem, RTL, source spans, diagnostics, selection and render-agnostic layout | Young package line; current published SDK requirement is Dart 3.9. Verify current release metadata, font licensing, actual chemistry coverage, source round-trip and app SDK policy before any dependency change. |
| `flutter_tex` `Math2SVG` | MathJax-based candidate with a non-WebView SVG rendering route; useful comparison for chemistry notation | Verify Android support/release build, package dependency graph, local/offline assets, SVG measurement and output fidelity. |
| `flutter_tex` `TeXView` | WebView challenger only if a specific requirement cannot be met natively | WebView lifecycle, offline packaging, bridge isolation, memory/latency and Android release behavior must be measured. Not the default path. |

Current public references (reviewed 2026-11-30):
- `flutter_math_fork`: https://pub.dev/packages/flutter_math_fork
- `val_latex_flutter`: https://pub.dev/packages/val_latex_flutter
- `val_latex`: https://pub.dev/packages/val_latex
- `flutter_tex`: https://pub.dev/packages/flutter_tex

The `val_latex` package advertises mhchem (`\\ce`, `\\pu`), RTL math, diagnostics for malformed input and a render-agnostic layout model; its published Flutter companion provides native Flutter widgets and a compatibility surface for `flutter_math_fork`. These are candidate claims to verify against our fixtures, not product acceptance evidence. The currently published line requires Dart 3.9, so do not silently change the app's minimum supported SDK. `flutter_tex` documents both `Math2SVG` and a WebView-based `TeXView`; evaluate these as separate rendering paths. Public package platform metadata does not by itself establish Android release compatibility.

### Bounded E5 PoC — acceptance corpus

Reuse and instantiate the approved C2/C3 acceptance suites rather than inventing a second chemistry test taxonomy. The PoC corpus must include:
1. Element symbols, explicit/implicit count one, single/multi-digit subscripts.
2. Nested parentheses/brackets and polyatomic groups.
3. Positive/negative monovalent and multivalent charges; simultaneous subscript and superscript charge.
4. State/isotope/hydrate cases only when confirmed by named textbook fixtures; otherwise unsupported-source preservation.
5. Reactants/products, explicit coefficients, arrow variants, conditions and ionic equations.
6. Supported redox examples only after curriculum mapping; do not infer universal redox coverage.
7. Arabic RTL surrounding text, Latin symbols, numerals, punctuation and inline formula/equation baseline.
8. Narrow/wide wrapping, long formulas/reactions, stable bounds and deterministic repeat rendering.
9. Malformed, ambiguous and unsupported input with visible diagnostics and unchanged canonical source.

### PoC exit evidence

- Same versioned fixture set and source strings across candidates.
- Parser/typed-model result is kept separate from the rendered projection.
- Exact or explicitly specified source/semantic round-trip; no renderer becomes canonical.
- Offline/airplane-mode operation after installation.
- Android debug and release build plus interaction/lifecycle smoke test.
- Stable dimensions/baseline and RTL/LTR behavior.
- Preview/PDF comparison against approved semantic and visual fixtures.
- Recoverable malformed/unsupported rendering; no source loss.
- Dependency tree, SDK constraints, license/font notices, APK size, startup, memory and repeated-render measurements.
- Written candidate disposition with evidence and reversibility plan.

**Technology recommendation at this stage:** retain `flutter_math_fork` as the incumbent until measured evidence says otherwise; include `val_latex_flutter` as the strongest current pure-Dart chemistry/RTL challenger and `flutter_tex` Math2SVG as a separate comparison. Do not add a dependency or select WebView yet. If a native candidate passes the release-one corpus, close the mandatory E5 WebView evaluation as “WebView not required for E5 release one.” If not, isolate a WebView PoC to the specific failed requirement.

**Phase boundary:** This is a Phase 2 technology/feasibility evaluation plan only. It does not implement F1–F4 or open Phase 3. Full chemistry feature implementation remains Phase 3 work after the required Phase 2, Phase 2.5 and monetization-ready architecture gates. Curriculum-source research continues in parallel once implementation begins; its evidence remains an L2 coverage gate, not a prerequisite to starting independent engineering work.
