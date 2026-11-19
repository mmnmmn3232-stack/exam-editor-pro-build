# Exam Template Layout Requirements

**Status:** User-confirmed product requirements; implementation not started.  
**Date recorded:** 2026-11-19  
**Repository:** `Xhdkxnnd/exam-editor-pro`  
**Target branch:** `phase-2-engine-map`

## 1. Authoritative template

- Use the existing GitHub asset `official_exam_template_v2.png` as the ready-made exam-paper template.
- The template image is the authority for the positions, dimensions, proportions, spacing, borders, and visual arrangement of its fields and sections.
- Do not redesign the template, invent new positions, or approximate field placement from memory. Place the corresponding content/fields at the locations defined by the existing template.
- This requirement records the user's direction; exact pixel/point measurements and asset dimensions still need to be read from the repository asset during implementation.

## 2. Logo

- Use the existing logo asset in the GitHub repository and place it in the logo position provided by the template.
- Allow the user to choose a replacement logo from the Android phone's image gallery.
- Replacing the logo must not move or redesign the template's logo area; the selected image occupies the same designated position and follows an explicitly tested fit/crop policy.

## 3. Student-name labels

- Provide exactly two parallel labels/areas for the student's handwritten name:
  - Arabic on the right: **اسم الطالب**
  - English on the left: **Student Name**
- Do not add an in-app text-entry field for the student's name. The student writes their name by hand on the printed exam sheet.
- Preserve the parallel alignment and the right/left language placement.

## 4. Cyan vertical side panels

- The vertical cyan side rectangles shown in the user's visual example must have rounded corners; their corners must not be sharp.
- They must sit flush against the corresponding edges of the question/content area, matching the example's edge relationship and placement.
- Preserve their vertical orientation and visual treatment. Do not introduce arbitrary gaps or offsets.

## 5. Text clarity and output consistency

- Arabic text must remain legible, correctly shaped, and right-to-left; English labels must remain correctly left-to-right.
- Text placement, alignment, sizing, and contrast must be clear in the editor preview and in the exported PDF and printed result.
- Preview, PDF export, and print output must be checked for visual consistency. A successful build or a widget test alone does not prove print fidelity.

## 6. Acceptance checks

Before considering this template work complete, verify on representative Android devices and exported/printed output that:

1. The existing v2 background/template is used without an unrequested redesign.
2. All overlaid fields align with the positions defined by the v2 template.
3. The existing logo appears in its designated location.
4. A replacement logo can be selected from the phone gallery and appears in the same designated area.
5. Arabic **اسم الطالب** is on the right and English **Student Name** is parallel on the left, with no in-app student-name entry box.
6. Cyan vertical side panels have rounded corners and are flush with the adjacent content edges as specified.
7. Arabic and English text remain readable and correctly directed in preview, PDF, and print.

## 7. Scope and evidence boundary

This file captures requirements stated by the user. It is not a measured layout specification, implementation plan approval, or test report. Exact field geometry must be derived from the repository's v2 template asset. No implementation or runtime/device/print test is claimed by this document.
