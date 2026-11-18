# Modular Editor Architecture

**Status:** Accepted architecture direction; implementation not yet migrated.
**Base:** Existing Flutter application on `main`.
**Goal:** Multiple independently testable editing engines operating on one versioned exam document.

## 1. Non-negotiable invariants

1. The approved original paper artwork is a protected background asset. It is never redrawn, recolored, stretched non-uniformly, or silently replaced by a generated template.
2. Editable content is stored as document elements above the background. Background and foreground have separate identities and lifecycle.
3. All engines read and write the same document model. No engine owns a competing document format.
4. Page geometry is expressed in logical page coordinates, never device-screen coordinates. The current model uses A4 logical points (595 × 842); page width and height remain explicit so imported page sizes can be represented.
5. Preview, PDF export, and print must be tested against the same page geometry and content.
6. Existing documents, backups, and embedded editable-project payloads must remain readable during migration.

## 2. Findings from the current repository

- `lib/models/exam_document.dart` already provides a versioned document model, pages, sheet settings, and editable elements in logical A4 coordinates.
- `lib/features/editor/exam_editor_page.dart` currently combines editor UI/state, element editing, PDF import, PDF export, and embedded-project recovery in one large page.
- `lib/widgets/exam_paper_template.dart` paints a programmatic template with `CustomPainter`; its logo fallback is `assets/images/school_logo.jpg`.
- `assets/images/official_exam_template.jpg` exists in the repository, but the inspected template widget does not currently load it. Its identity as the approved visual reference must be confirmed before wiring it in.
- Current PDF export captures the rendered page through `RepaintBoundary.toImage` and inserts that PNG into a PDF page. The PDF therefore has a raster page appearance; the editable project is additionally embedded as a JSON attachment.
- PDF import already supports restoring this application's embedded project and importing ordinary PDF pages as rendered backgrounds with extracted text elements.
- The existing tests cover document round-tripping, imported pages, question fragments, and the embedded PDF project attachment.

These findings are a baseline, not a reason to discard the working code.

## 3. Shared document contract

Keep `ExamDocument` as the single source of truth and evolve it additively with schema migrations.

Recommended conceptual structure:

- **Document:** identity, title, subject, metadata, schema version, page list, school/sheet settings.
- **Page:** explicit width and height, page/background descriptor, ordered elements, page-level settings.
- **Background descriptor:** asset reference, source kind (approved image, imported PDF page, or none), intrinsic dimensions, fit policy, and locked state. The approved original background defaults to locked.
- **Element:** stable ID, type, page-space rectangle, z-order, content/style, and optional semantic grouping (for example, question fragments).
- **Asset registry:** stable asset IDs and metadata; filesystem paths remain implementation details and are not treated as portable identity.

Do not rename or reinterpret existing serialized fields in the first migration. Add new optional fields with safe defaults, preserve old `content` paths while adapters are introduced, and test old backup/PDF payload compatibility.

## 4. Engine modules

Each engine exposes a narrow interface over the shared document and can be tested without launching the full editor.

| Module | Responsibility | Must not own |
|---|---|---|
| Document core | Models, coordinate transforms, validation, migrations, commands/undo history | Flutter widgets or PDF rendering |
| Canvas/layer engine | Select, move, resize, align, snap, order, lock/unlock foreground elements | Persistent document format |
| Document-flow engine | Long questions, paragraphs, tables, automatic continuation across pages | Freeform canvas transforms |
| PDF engine | Open/import PDF, preserve original page geometry, extract supported text, overlay edits, export PDF | Editor screen state |
| Background/image engine | Register, crop/fit, preview and protect image/PDF backgrounds and logos | Question semantics |
| Render/preview engine | Compose background and elements consistently for screen preview | Database persistence |
| Export/print engine | Produce PDF and print output from the shared document, with vector text where supported and raster fallback only where needed | Editing gestures |
| Persistence/backup adapter | SQLite, portable assets, backup/restore, embedded project compatibility | Visual layout rules |

The UI is an orchestration shell: it selects an engine/tool and dispatches commands; it does not reimplement each engine.

## 5. Coordinate and interaction rules

- Use page-space coordinates as the canonical values.
- A viewport transform maps page coordinates to screen coordinates. Pointer input must be converted with the inverse transform before changing an element.
- Store element rectangles in page units; never persist pixels measured from a phone screen.
- Keep hit-testing, selection handles, snapping and drag constraints in the canvas engine.
- Use stable element IDs and explicit z-order.
- The background is not selectable or movable in normal editing mode. Any intentional background replacement is a separate explicit action with confirmation.
- Keep page dimensions and PDF crop/media boxes explicit; do not assume every imported PDF is A4.

## 6. Rendering and PDF strategy

Use one shared render specification derived from the document. Screen preview and export are separate adapters over that specification.

PDF export should evolve in stages:
1. Preserve the current export path as a compatibility fallback while modularization occurs.
2. Add a vector PDF renderer for supported text, lines, shapes and tables.
3. Keep image and unsupported content as embedded raster assets.
4. Verify Arabic shaping, RTL order, font embedding, line wrapping, clipping, and exact page dimensions before making vector export the default.
5. Compare rendered PDF pages with the on-screen preview using golden-image tests at fixed DPI.

A successful build alone is not acceptance. Visual and print fidelity are required.

## 7. Migration sequence and gates

### Phase A — Protect and characterize
- Record the approved background asset and its checksum/dimensions after the user confirms the exact reference.
- Add regression fixtures for the current document JSON, backup JSON, and embedded PDF project.
- Capture baseline preview/export images for representative Arabic text and question layouts.
- Do not change the visible editor yet.

### Phase B — Extract the document core
- Move pure model validation, coordinate conversion, migrations and document commands into isolated files.
- Keep the old editor page calling the extracted services through adapters.
- Run existing tests plus new unit tests.

### Phase C — Extract rendering and background
- Separate background composition from foreground element rendering.
- Add an explicit locked background layer.
- Verify the approved background remains pixel-identical and in the same position/scale.

### Phase D — Extract engines one at a time
- Canvas/layer engine first.
- Document-flow engine next.
- PDF import/overlay engine next.
- Export/print engine after preview parity tests exist.
- Image/background management as a separate module.

### Phase E — Integrate and release
- Add integration tests for switching tools without losing document state.
- Test save/reopen, backup/restore, PDF export/re-import, Android touch interactions and low-memory behavior.
- Build APK only after analysis, unit tests, integration tests and visual regression gates pass.

## 8. Proposed directory layout

```
lib/
  core/
    document/
      models/
      migrations/
      commands/
      geometry/
      validation/
    assets/
    rendering/
  engines/
    canvas/
    document_flow/
    pdf/
    backgrounds/
    export/
  features/
    editor/
      orchestration/
      tools/
      panels/
  data/
    persistence/
    backup/
  widgets/
test/
  core/
  engines/
  integration/
  golden/
```

This is a target structure, not a command to move every file immediately. Existing paths remain until each extraction has tests and a safe adapter.

## 9. Acceptance criteria

- Original approved background remains unchanged and locked by default.
- Existing exam files and backups load without data loss.
- Every engine has focused unit tests and can be invoked through a small test harness.
- Moving/resizing an element remains correct at different screen sizes and zoom levels.
- Preview and exported PDF page bounds match.
- Arabic text, punctuation, numbers, and mixed RTL/LTR content render correctly.
- PDF export is not considered vector-capable until text extraction and zoom inspection verify it.
- No migration is merged to `main` until CI and visual regression checks pass.
