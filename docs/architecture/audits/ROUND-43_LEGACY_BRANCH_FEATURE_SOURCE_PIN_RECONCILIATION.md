# ROUND-43 — Legacy branch feature source-pin reconciliation

**Project:** Exam Editor Pro  
**Round:** 43  
**Date:** 2026-12-03  
**Status:** Completed bounded six-source pin and feature-evidence review  
**Legacy repository:** `Xhdkxnnd/exam-editor-pro`  
**Build inventory repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Legacy access:** linked legacy-repository account

## 1. Scope

This round re-fetched six branch-only source objects from the legacy repository. The sources cover question side-panel tests, bilingual exam-language persistence, and English-layout/grade-grid/side-panel experiments. The purpose was to verify exact source identity and ensure that branch-local prototypes are not promoted into approved current-product behavior.

This is not a full legacy branch census, PR-state refresh, test execution, or production parity acceptance.

## 2. Exact source-pin results

**6/6 fetched files matched the recorded SRC blob SHA.**

| Source ID | Exact branch | Exact path | Recorded / returned blob SHA | Result |
|---|---|---|---|---|
| SRC-OLD-089 | `feat/automatic-question-numbering-and-side-dividers` | `test/question_side_panels_test.dart` | `2365434b1b549cf6652320e9c6abe31735cbd51b` | MATCH |
| SRC-OLD-090 | `experiment/bilingual-exam-layout` | `lib/models/exam_document.dart` | `d526b8eaa67b4a3eba2976b37a541a501fc4022f` | MATCH |
| SRC-OLD-091 | `experiment/bilingual-exam-layout` | `test/bilingual_exam_test.dart` | `fef234fb64dcd890e14f75e02ddf5c1880782a22` | MATCH |
| SRC-OLD-092 | `experiment/english-layout-and-purple-rules` | `lib/widgets/exam_grade_grid.dart` | `7c3388e98e53736178a022bcf413477ec4cdcf9c` | MATCH |
| SRC-OLD-093 | `experiment/english-layout-and-purple-rules` | `lib/features/editor/question_layout.dart` | `e99aa2f3d90f2556bcd69f4720fd48674fbdbf29` | MATCH |
| SRC-OLD-094 | `experiment/english-layout-and-purple-rules` | `lib/features/editor/question_side_panels.dart` | `77450ea81c93444b9c84937da786915731133b29` | MATCH |

No source path or SHA correction was required.

## 3. Feature/evidence adjudication

### 3.1 SRC-OLD-089 — question side-panel test source

The authored tests cover:
- Arabic ordinal labels for selected question numbers;
- continuous numbering across pages;
- suppression of a repeated label on a continued question;
- divider placement in the gutters between side capsules and question text.

These are authored test cases only. This round did not execute them and they do not prove CI, Android rendering, visual parity or production behavior.

### 3.2 SRC-OLD-090/091 — bilingual exam-layout experiment

The model stores `examLanguage` independently from application locale, serializes it as `exam_language`, defaults missing values to Arabic, and exposes an English-language predicate. The test source covers save/restore of the language field and English ordinal labels/continuity.

Disposition:
- This proves the behavior represented in this branch snapshot and its authored test source.
- It does not prove that the experiment was merged or accepted into the current product.
- Preserve the distinction between exam-content language/direction and application UI locale.
- Do not infer that all English RTL/LTR rendering, mixed-script shaping, PDF parity or template localization is complete.

### 3.3 SRC-OLD-092 — experimental grade-grid numbering

The branch helper computes the first ordinal using a fixed seven-slot page stride: `(pageNumber - 1) * 7 + 1`.

This is branch-local experimental logic, not current grade-grid authority. It must not override the later owner-approved 12-item matrix:
- six normal physical writing rows in the official template;
- seven only as a theoretical Page Flow maximum;
- no displacement or replacement of a real question;
- local subtotal only in an available free slot;
- whole-exam total in the aggregate cell.

The experiment's seven-slot arithmetic must not be copied into the approved template or treated as a global page-capacity contract.

### 3.4 SRC-OLD-093/094 — experimental English layout and side panels

The inspected source includes:
- a fixed side-label font size and vertical padding;
- logical-question grouping across visual fragments;
- page-local 595 × 842 geometry;
- experimental blue fills, outlines and label colors.

These are implementation observations from a branch-only experiment. They do not amend the protected official template, establish the approved typography/color system, or authorize a programmatic replacement of the protected artwork. The experiment's color styling is not approved. Any reusable geometry or grouping insight must be independently reconciled against the current E1/E2/E7 ownership contracts and protected-template acceptance rules.

## 4. Reconciliation outcome

- Six exact source pins verified; 6/6 MATCH.
- No new feature or source IDs required.
- The sources corroborate existing records for numbering, language metadata, side-panel geometry and grade-grid experiments.
- Authored tests remain distinct from executed test/CI/device evidence.
- Branch-only fixed-seven grade arithmetic remains subordinate to the owner-approved six-row physical-template rule.
- No merge, implementation, test execution, L1/L2/L3 allocation, schema/API freeze, APK distribution or phase transition occurred.

## 5. Remaining work

1. Continue pin verification and semantic review of the remaining legacy branch-only sources.
2. Refresh current PR/Issue state only where a decision or acceptance claim depends on it.
3. Complete the final omission/supersession sweep before L1/L2/L3 allocation.

## 6. Progress

- R0: **91% — IN PROGRESS** (unchanged).
- R1: **99% — IN PROGRESS** (unchanged).
- R2: **99% — IN PROGRESS** (unchanged).
- Overall inventory: **85% — IN PROGRESS** (unchanged).

These percentages measure inventory coverage/reconciliation only, not implementation or acceptance.
