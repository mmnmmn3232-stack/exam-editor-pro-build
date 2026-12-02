# ROUND-44 — Asset, font and dependency parity audit

**Project:** Exam Editor Pro  
**Round:** 44  
**Date:** 2026-12-03  
**Status:** Completed bounded source-pin, metadata and visual comparison  
**Legacy repository/ref:** `Xhdkxnnd/exam-editor-pro@main`  
**Build repository/ref:** `mmnmmn3232-stack/exam-editor-pro-build@phase-2-engine-map`

## 1. Scope

This round verifies the legacy/build dependency manifests, protected template asset, default school-logo assets, font inventory, and all twelve font files. The purpose is to distinguish byte identity, metadata parity, visual resemblance, and legal/owner acceptance. These are separate evidence classes.

## 2. Exact source-pin verification

**7/7 registered source files matched their recorded blob SHA.**

| Source ID | Repository/ref | Path | Recorded / returned blob SHA | Result |
|---|---|---|---|---|
| SRC-OLD-060 | Legacy / main | `pubspec.yaml` | `7e839baf2536f905bdb1296ec49e1943a3a81ea9` | MATCH |
| SRC-OLD-061 | Legacy / main | `assets/images/official_exam_template_v2.png` | `3751010b35e52c53ff93a226e3ebecd30ebc2d34` | MATCH |
| SRC-OLD-062 | Legacy / main | `assets/images/school_logoV2.jpg` | `c480cfc2d7b9d0b46a774271a7b0c8701d694057` | MATCH |
| SRC-NEW-105 | Build / phase-2-engine-map | `pubspec.yaml` | `90cd5149b94b31d270a7475d94f574b289de20b6` | MATCH |
| SRC-NEW-106 | Build / phase-2-engine-map | `FONT-INVENTORY.md` | `a81727fc1c0c0fbeb834708e10b6abf2986efa32` | MATCH |
| SRC-NEW-107 | Build / phase-2-engine-map | `assets/images/official_exam_template_v2.png` | `3751010b35e52c53ff93a226e3ebecd30ebc2d34` | MATCH |
| SRC-NEW-108 | Build / phase-2-engine-map | `assets/images/school_logo.jpg` | `522ee1df7728d2e5681bee5ed9ed2ae6e3495776` | MATCH |

No recorded path or SHA correction was required.

## 3. Protected official template

The legacy and build copies of `official_exam_template_v2.png` have the exact same Git blob SHA:

`3751010b35e52c53ff93a226e3ebecd30ebc2d34`

This proves byte identity of the tracked source asset. It does **not** prove:
- correct placement/scaling in the live Flutter page;
- pixel parity of the rendered exam;
- PDF renderer parity;
- print output, margins, clipping, or physical-size acceptance.

The existing distinction remains: this PNG is the protected current-product reference; it is not evidence that the old Android application used this PNG as its original full-page background.

## 4. Default school-logo delta

The old and new repositories point to different logo paths and different blobs:

- Legacy: `school_logoV2.jpg`, SHA `c480cfc2d7b9d0b46a774271a7b0c8701d694057`.
- Build: `school_logo.jpg`, SHA `522ee1df7728d2e5681bee5ed9ed2ae6e3495776`.

Visual inspection shows a broadly similar school-emblem composition and Arabic identity text. However, the raster assets are not identical: the old image visibly contains a checkerboard-pattern background and different framing; the new image has a white background and altered framing/scale. This is a visual observation, not proof of official identity, source provenance, or owner approval.

Disposition:
- Keep INV-NEW-148 as a verified repository delta with product acceptance OPEN.
- Do not label the two files byte-identical, interchangeable, or owner-approved equivalents.
- Do not overwrite either asset or silently choose one as the canonical school logo.
- Require explicit owner confirmation of the intended default logo and a controlled source/rights record before treating the replacement as approved.

## 5. Dependency manifest comparison

The two `pubspec.yaml` files were fetched and compared as text.

Common principal runtime dependencies and declared versions are unchanged, including `sqflite ^2.4.2`, `pdf ^3.11.3`, `pdfx ^2.9.2`, `syncfusion_flutter_pdf ^35.1.46`, `printing ^5.14.2`, `flutter_math_fork ^0.7.4`, `image_picker ^1.1.2`, `file_picker ^10.3.10`, and `xml ^7.0.1`.

Two declared differences were confirmed:
1. The build manifest adds `sqflite_common_ffi ^2.3.4+4` under `dev_dependencies`; it is not a production runtime dependency by this declaration.
2. The asset path changes from `assets/images/school_logoV2.jpg` to `assets/images/school_logo.jpg`.

Both manifests register the `NotoKufiArabic` Flutter family using `assets/fonts/nasa_soft160.ttf`. This registration is configuration evidence only; it is not a font-license grant or a completed text/PDF shaping acceptance result.

No dependency is approved for future E2/E3/E4/E5/PDF architecture merely because it is present in the current manifest. Existing package declarations remain an implementation baseline, not a technology-selection decision.

## 6. Twelve-font cross-repository SHA comparison

All twelve font files listed by `FONT-INVENTORY.md` were individually fetched from both repositories. **12/12 font-file blob SHAs and sizes matched exactly.**

| Font file | Shared blob SHA | Size (bytes) |
|---|---|---:|
| `aldewantom.ttf` | `2423dbdf1c9ee768f05c193fca38fbd115e48e47` | 59,128 |
| `arial.ttf` | `3d6805dff02de4f12668b1733a6ca99e81b09e0c` | 774,476 |
| `font.ttf` | `9fa22c9bb7d5a3633724c64d05e57c9e196f6a21` | 92,448 |
| `font700.ttf` | `6e079475ba2022692d408f60d5d4897aeb8f372f` | 43,852 |
| `g4_5899792387474983077.ttf` | `1c6dc85728453bc547766ae3882415c8c6e96ece` | 47,736 |
| `nasa_n.ttf` | `d66b942647119cc201da63ed02f206ed91ac3b43` | 104,608 |
| `nasa_soft154.ttf` | `66222d878bb88b5e2ad036498334d9f3a7230b8e` | 111,748 |
| `nasa_soft160.ttf` | `f61bb5e6f3337a9ba36a50fea082e11b0186dac6` | 80,048 |
| `nasa_soft44.ttf` | `9fa22c9bb7d5a3633724c64d05e57c9e196f6a21` | 92,448 |
| `nasa_soft55.ttf` | `44ade9396589d95afb0e81fa11f2ccf30d573cfe` | 45,448 |
| `s4_5904295987102353672.ttf` | `6233869d7678c603eb8f602100109ed57fc07221` | 48,296 |
| `u4_5899792387474983078.ttf` | `52779af3322c35d8dfa5cdc828865b2e34c3637b` | 45,952 |

The duplicate blob identity between `font.ttf` and `nasa_soft44.ttf` is also present in both repositories; retain the filenames/aliases rather than treating them as two distinct font binaries.

### Licensing and redistribution

The inventory states that these twelve files were extracted from a decompiled APK. Neither the inventory nor the inspected manifests establishes the legal source, license grant, redistribution permission, embedding rights, or commercial-use rights for all twelve fonts.

Therefore:
- technical identity and cross-repository byte parity are VERIFIED;
- font licensing/redistribution clearance remains NOT ESTABLISHED;
- do not treat the Noto Kufi Arabic internal family-name match as proof that the particular extracted binary is an authorized Noto distribution;
- preserve the font inventory as provenance evidence and require per-font license/source verification before public or commercial distribution.

## 7. Reconciliation outcome

- Exact registered source pins: **7/7 MATCH**.
- Font binaries compared across both repositories: **12/12 MATCH**.
- Protected template PNG: exact byte identity across repositories.
- Default school logo: distinct binary/path; visually similar broad emblem, but not proven identical or owner-approved.
- Dependency versions: principal runtime set unchanged; build adds FFI test-support dependency and changes logo asset path.
- Font license/redistribution rights: unresolved.
- INV-NEW-148 and INV-NEW-149 remain valid; this round clarifies their evidence and does not create duplicate inventory IDs.
- No feature/source IDs created or renumbered.

## 8. Explicit non-authorization

This round did not approve a logo replacement, grant font licenses, select future engine/PDF dependencies, certify rendering/printing, run tests/CI, allocate L1/L2/L3, open Phase 3, or begin implementation.

## 9. Progress

- R0: **91% — IN PROGRESS**.
- R1: **99% — IN PROGRESS**.
- R2: **99% — IN PROGRESS**.
- Overall inventory: **85% — IN PROGRESS**.

These percentages remain unchanged because this bounded batch verifies source pins and asset parity but does not close the remaining global source census or semantic reconciliation.
