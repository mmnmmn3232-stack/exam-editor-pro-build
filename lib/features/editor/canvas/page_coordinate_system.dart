import 'dart:ui' as ui;

/// Canonical coordinate contract for one finite exam page.
///
/// Persisted element geometry is expressed in page-local logical points:
/// origin at the page's top-left, +X to the right, +Y down.
/// These values are independent of screen pixels, device density, zoom,
/// pan, scrolling, app directionality, and viewport size.
///
/// Existing schema-v1 documents already store page-local values in this
/// coordinate convention (typically 595 x 842 for the A4 page). This class
/// formalizes that convention; it does not migrate or rewrite stored data.
class PageCoordinateSystem {
  PageCoordinateSystem({required this.pageSize}) {
    if (!pageSize.width.isFinite ||
        !pageSize.height.isFinite ||
        pageSize.width <= 0 ||
        pageSize.height <= 0) {
      throw ArgumentError.value(
        pageSize,
        'pageSize',
        'Page dimensions must be finite and greater than zero.',
      );
    }
  }

  static const double a4Width = 595.0;
  static const double a4Height = 842.0;

  final ui.Size pageSize;

  ui.Rect get pageBounds => ui.Offset.zero & pageSize;

  /// Maps canonical page points into local viewport pixels.
  ui.Offset pageToViewport(
    ui.Offset pagePoint, {
    required double scale,
    required ui.Offset translation,
  }) {
    _validateScale(scale);
    return pagePoint * scale + translation;
  }

  /// Maps local viewport pixels back into canonical page points.
  ui.Offset viewportToPage(
    ui.Offset viewportPoint, {
    required double scale,
    required ui.Offset translation,
  }) {
    _validateScale(scale);
    return (viewportPoint - translation) / scale;
  }

  ui.Rect pageRectToViewport(
    ui.Rect pageRect, {
    required double scale,
    required ui.Offset translation,
  }) {
    return ui.Rect.fromPoints(
      pageToViewport(pageRect.topLeft, scale: scale, translation: translation),
      pageToViewport(pageRect.bottomRight, scale: scale, translation: translation),
    );
  }

  /// Converts a screen/viewport movement into a page-space movement.
  ui.Offset viewportDeltaToPage(ui.Offset delta, {required double scale}) {
    _validateScale(scale);
    return delta / scale;
  }

  bool containsPagePoint(ui.Offset point) => pageBounds.contains(point);

  static void _validateScale(double scale) {
    if (!scale.isFinite || scale <= 0) {
      throw ArgumentError.value(scale, 'scale', 'Must be finite and greater than zero.');
    }
  }
}
