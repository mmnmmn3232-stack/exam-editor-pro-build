# Round 38 — Legacy Template, Side-Panel, Recovery & Font Source Pins

**Date:** 2026-12-02  
**Scope:** Exact blob verification of legacy template/recovery references and evidence classification. No implementation work.

## 1. Exact source checks — 6/6 matches

| Source ID | Repository/ref | Path | Expected and fetched blob SHA | Result |
|---|---|---|---|---|
| SRC-OLD-027 | Legacy / main | `docs/rebuild/EXAM_TEMPLATE_MEASUREMENT_MAP.md` | `83c1de4ad9622eb5c24a9465edf118e863f3dc0f` | MATCH |
| SRC-OLD-028 | Legacy / main | `docs/rebuild/DYNAMIC_QUESTION_SIDE_PANELS.md` | `a08453f78089f31da8a1469a8f723e1654e4dcac` | MATCH |
| SRC-OLD-029 | Legacy / phase-2-engine-map | `docs/legacy-app-recovery/README.md` | `4b2ebff68c8448b6a36815aa740543fb9c099255` | MATCH |
| SRC-OLD-030 | Legacy / phase-2-engine-map | `docs/rebuild/PROGRAMMATIC_A4_TEMPLATE.md` | `d9db1af4a00476df1e5b22171a6c047703c5787a` | MATCH |
| SRC-OLD-061 | Legacy / main | `assets/images/official_exam_template_v2.png` | `3751010b35e52c53ff93a226e3ebecd30ebc2d34` | MATCH |
| SRC-NEW-106 | Build / phase-2-engine-map | `FONT-INVENTORY.md` | `a81727fc1c0c0fbeb834708e10b6abf2986efa32` | MATCH |

The official template image was fetched as base64 from legacy main and its SHA matches SRC-OLD-061. The already-recorded build copy SRC-NEW-107 has the same SHA `3751010b35e52c53ff93a226e3ebecd30ebc2d34`; this proves the inspected binary template asset is identical across those two refs, not that every code path or rendered output is identical.

## 2. Evidence classification and conflicts

### 2.1 Measurement map

The map defines a 595×842 logical A4 coordinate space and measured regions for the frame, header, instruction band, lower strip, question area and footer. It also records page ordinals 1–7, 8–14 and 15–21 across three measured pages.

This is measured legacy-template evidence, not a global current Document Core page-count cap. The later owner-approved grade matrix supersedes the old seven-physical-row/Q14-Q21 replacement interpretation: six normal printable question rows, seventh exceptional/manual, and no displacement of a real question. INV-NEW-129/133/152 remain the controlling crosswalk.

### 2.2 Dynamic side panels

The specification describes two separate vector capsules per logical question group, painted independently of the stationery background; page layout owns vertical placement/height. It documents `sideLabelRight` and `sideLabelLeft`, pair alignment, measured-height expansion, Arabic rotation and tests.

This is a technical rendering/legacy-behavior source, not permission to populate protected handwriting fields. The left grade capsule remains in conflict with REQ-LAYOUT-005's blank teacher-handwriting requirement until an explicit owner-approved template amendment exists (INV-NEW-132).

### 2.3 Programmatic A4 template note

The document describes a Flutter programmatic template approach, a shared preview/PDF widget tree and a historical three-page PDF reference. It is an architectural implementation note, not an authority to replace the approved template artwork or geometry. Its statement that the reference has no student-data/grade matrix must not override later owner-approved grade-grid requirements.

### 2.4 Legacy recovery README

The APK is a reverse-engineered reference, not a clean Android source project. Legacy UI behavior can inform parity, but decompiled code must not be treated as build-ready source. The old SQLite upgrade path can drop a table and must not be transplanted; migration must be explicit, tested and non-destructive. APK presence alone does not prove recoverable user data.

### 2.5 Font inventory

The twelve TTFs are extracted from the decompiled APK. This establishes inventory/provenance only; it does not establish redistribution rights, source licensing, suitability, or approval to bundle them in the new application. Font licensing and rendering/output acceptance remain separate gates.

## 3. Disposition

- All six pinned files match their recorded blobs; no source-reference defect found.
- SRC-OLD-061 and SRC-NEW-107 are the same binary template asset across inspected refs.
- Measurement, side-panel and programmatic-template sources remain distinct evidence classes; none overrides current protected-template decisions.
- No new feature or source ID is needed. No L1/L2/L3 allocation, schema/API freeze, code change, tests, CI, build, device, PDF or print execution occurred.

## 4. Progress after Round 38

R0 91% | R1 99% | R2 99% | Overall 85% — all **IN PROGRESS**.
