# YouTube Source 01 Features — Phase 3 Implementation Package

**Package name:** YouTube Source 01 features  
**Origin:** Capabilities collected from YouTube videos and reference material.  
**Status:** Planned; implementation is not authorized until Phase 2 closes and the mandatory Phase 2.5 checkpoint exits.  
**Separation:** Independent from the three teacher-requested features, Level 1, Level 2, and other legacy-parity work.

## Phase 3 — Incremental implementation work packages

Implement incrementally according to engine contracts, dependencies, and acceptance evidence. Flutter remains the application foundation. WebView is permitted only in E3 Math & Matrix and E5 Chemistry. Canonical exam data, app state, persistence, assets, page composition, and PDF/print remain Flutter/product-owned.

1. **Question Builder (E7/shared contracts):** build question types, structure, options, subquestions, marks and components.
2. **RTL Math Editor (E3):** implement specialist equation/notation editing with bounded WebView integration where required.
3. **Matrix Generator (E3):** create/edit matrices and insert them into questions; canonical model remains Flutter-owned.
4. **Chemistry Editor (E5):** implement chemical notation/formulas and structure editing with bounded WebView integration where required.
5. **Geometry Canvas (E4, coordinated with E1):** implement geometric objects, construction, measurement and interactive editing while preserving separate Geometry and Page & Canvas ownership.
6. **Multi-Version Exams (E7/shared document model):** create alternate exam forms and controlled question variation while preserving content, relationships, marks and answer-key integrity.
7. **Header & Layout (E1/E7):** integrate content with the approved protected template. No redesign, geometry, typography, color or placement change without explicit approval.
8. **A4 PDF Export & Print (shared system):** implement/verify page mapping, A4 output, print fidelity and output acceptance.

## Implementation and acceptance rules
- Phase 3 is incremental/dependency-driven; unrelated Flutter-native work may proceed as engine contracts stabilize, subject to the formal start gates.
- Each feature has a separate work package, owner, dependencies, explicit acceptance criteria and evidence (tests, save/reopen, offline/recovery, assets, pagination, PDF/print as applicable).
- Phase 2 preparation is not implementation completion.
- Do not expand WebView to other engines or move canonical exam/application ownership into JavaScript.
- Header & Layout is integration-only; the protected template cannot be redesigned without explicit approval.
- Keep the package visible in Phase 3 tracking; close only with implementation and acceptance evidence.

## Cross-reference
Phase 2 preparation and the E3/E5 WebView gate are tracked in PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md. The continuity record links both phase documents under the package name **YouTube Source 01 features**.
