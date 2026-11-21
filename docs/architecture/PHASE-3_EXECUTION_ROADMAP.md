# Phase 3 — Level 2 Legacy Functional Implementation & Acceptance Roadmap

**Branch:** `phase-2-engine-map`  
**Status:** CLOSED DOCUMENT — planning decisions only; Phase 3 not opened.  
**Opening rule:** This document remains closed until Phase 3 is officially opened by the user or the user explicitly requests opening it.

## 1. Phase 3 role

Level 2 is the functional and implementation portion of the legacy application audit, originally scoped under Phase 3. Level 1 was moved into Phase 2 as an architectural-impact review to prepare engine and shared-system contracts. Level 2 must use those Level 1 findings; do not repeat Level 1 from scratch.

This roadmap is separate from the YouTube/reference feature inventory and consolidation work. Do not mix the two inventories.

## 2. Level 2 — Functional implementation and legacy parity

For each legacy feature identified and evidenced in the existing audit:

1. Implement the feature in the responsible engine or shared system, or provide an approved equivalent/improvement.
2. Preserve all legacy behavior, content, formatting, relationships, assets and data where applicable.
3. Compare the old workflow with the new workflow, feature by feature.
4. Verify all edge cases and cross-engine interactions.
5. Maintain traceability from legacy evidence → Level 1 architectural review → implementation task → acceptance test/evidence.
6. Record results as implemented-but-untested, tested, handset-confirmed, PDF/print-verified, or unresolved; never claim parity from the presence of a button alone.
7. Close the feature only when its acceptance criteria and evidence are satisfied.

Level 2 is an implementation and acceptance workstream within Phase 3, not a separate project phase.

## 3. Incremental, dependency-driven execution

Phase 3 implementation proceeds incrementally as responsible engine contracts stabilize. It does not wait for all seven engines or both specialist editors to be completed.

- Flutter-native features proceed independently of E3/E5 specialist editor completion.
- Math/WebView work starts when E3 contracts are stable.
- Chemistry/WebView work starts when E5 contracts are stable.
- Shared integration and regression checks run continuously throughout implementation.

## 4. Teacher's three features — early Phase 3 work packages

These three features have architectural groundwork recorded in Phase 2 and are scheduled for early implementation in Phase 3 after the responsible contracts stabilize. They are not to be forgotten or moved into an ad-hoc Phase 2.5.

### 4.1 Image editing inside a question
Dedicated edit mode for image resize and reposition. On confirmation, return to text editing with the image locked against accidental touch movement. Acceptance covers bounds, save/reopen, cancel/confirm, export and interaction separation.

### 4.2 Move/swap questions
Move or swap question positions without losing question content, formatting, images, linked assets or other associations. Renumbering and marks/total synchronization must be correct. Acceptance covers multiple pages, boundaries, undo/recovery if supported, save/reopen and output parity.

### 4.3 Enlarge a character or text span
Independently enlarge a selected character or text segment inside a question. Must preserve Arabic RTL/Bidi, wrapping, mixed text, selection behavior, formatting, persistence and reopen fidelity. This is a text-run/model feature, not a fragile visual overlay.

## 5. Phase 3 entry and acceptance gates

Phase 3 opens only after Phase 2 closure and the separately defined feature-consolidation gate is completed, unless the user explicitly changes the project sequence.

Level 2 closure requires:
- Every legacy feature in the approved audit is traced to implementation or an approved equivalent.
- Each feature has independent acceptance criteria and evidence.
- Save/reopen, persistence, assets, pagination, preview/PDF/print and cross-engine interactions are verified where applicable.
- No legacy feature is silently dropped.
- Final regression and user/device acceptance gaps are explicitly listed.

## 6. Protected decisions

- Flutter remains the application foundation and owns structured data, state, persistence, page composition and export orchestration.
- WebView is confined to E3 Mathematics and E5 Chemistry, invoked only when needed.
- The approved header and grade template cannot be redesigned or changed without the user's explicit prior permission.
- Multi-page overall total behavior is limited to the final page; one-page exams remain unchanged. This package is separately held for the first upcoming handset build, and the user will signal its timing. It is not a Phase 3 Level 2 implementation item until that trigger.
- Phase 2.5 is not a fixed mandatory phase; it is opened only for qualifying new requirements at its agreed timing.

## 7. Document control

This is a planning-only, closed roadmap. Decisions and requirements may be appended while it remains closed, but adding them does not open Phase 3 or authorize implementation. Opening requires the user to start Phase 3 or explicitly request this document to be opened.
