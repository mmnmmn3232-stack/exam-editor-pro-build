# ADR — E3/E5 WebView Candidate

- **Status:** Candidate selection only; not a production approval.
- **Owner decision:** Use **WebView + static SVG preview** as the first candidate to evaluate at both gates:
  - E3 Gate: `poc/e3-gate`
  - E5 Gate: `poc/e5-gate`

This decision selects the initial proof-of-concept candidate only. It does not establish production readiness or commit `MS-064` for production.

## Mandatory conditions before any production approval

All four conditions are mandatory and must be demonstrated by the two gate experiments:

1. **Fully offline:** operation must be 100% offline, with no CDN dependency.
2. **Shared editing and static preview:** one shared WebView editor is used while editing; the document sheet displays a static SVG preview.
3. **Deterministic high-quality output:** deterministic SVG/high-resolution output must be available for PDF export and printing.
4. **Semantic persistence:** data must be retained semantically, using representations such as LaTeX, SMILES, or equivalent domain-level data rather than relying only on rendered pixels.

## Gate and commitment boundary

- The E3 and E5 proof-of-concept experiments must each evaluate the candidate against all four mandatory conditions.
- Passing one gate does not imply that the other gate has passed.
- No production adoption is authorized by this ADR.
- `MS-064` remains **not committed for production** unless and until both experiments succeed and the owner makes a separate production-approval decision.
