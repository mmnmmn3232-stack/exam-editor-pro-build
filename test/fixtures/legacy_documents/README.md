# Legacy schema v1 regression fixtures

These fixtures are **synthetic, source-shaped regression inputs**, not copies of a user's production SQLite database. No historical database backup was present in the repository or attached to this task, so none is claimed as an authentic customer record.

The structures are based on the current `ExamDocument.toMap/fromMap`, `ExamPage.fromMap` and `ExamElement.fromMap` schema:
- `legacy-defaults.json`: schema v1 page with omitted width/height, exercising the model's 595 × 842 defaults.
- `legacy-custom-decimals.json`: custom page dimensions and fractional element geometry/font size.
- `legacy-imported-pdf.json`: one imported page in the legacy normalized 595 × 842 frame, with background asset path and extracted text.
- `legacy-imported-multipage.pdf-pages.json`: two imported pages preserving order and per-page elements.

The fixture asset paths are placeholders. Tests verify model persistence only; they do not assert that those external files exist or that the importer can recreate them.

PDF page-size tests separately verify the fixed A4 format used by the current raster export design and round-trip a custom PDF page size through Syncfusion. They do **not** invoke the private editor export method, render a Flutter widget to PNG, compare visual output, or test physical printing. Those remain integration/device gates.
