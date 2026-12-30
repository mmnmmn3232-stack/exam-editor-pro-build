/// Page geometry primitives expressed in Noon Page Points (NPP).
///
/// One NPP is exactly 1/72 of an international inch. NPP is a document-space
/// unit; this library does not define a fixed conversion to logical pixels.
const double nppPerInch = 72.0;

/// Explicit ISO A4 reference dimensions in NPP.
///
/// This is a reference value only. It does not replace legacy 595 × 842 page
/// dimensions or impose A4 dimensions on documents.
final PageSize isoA4PageSizeNpp = PageSize(595.275590551, 841.889763780);

/// A finite, strictly positive page size measured in NPP.
class PageSize {
  PageSize(this.widthNpp, this.heightNpp) {
    if (!widthNpp.isFinite || widthNpp <= 0) {
      throw ArgumentError.value(
        widthNpp,
        'widthNpp',
        'must be finite and greater than zero',
      );
    }
    if (!heightNpp.isFinite || heightNpp <= 0) {
      throw ArgumentError.value(
        heightNpp,
        'heightNpp',
        'must be finite and greater than zero',
      );
    }
  }

  final double widthNpp;
  final double heightNpp;

  @override
  bool operator ==(Object other) =>
      other is PageSize &&
      other.widthNpp == widthNpp &&
      other.heightNpp == heightNpp;

  @override
  int get hashCode => Object.hash(widthNpp, heightNpp);

  @override
  String toString() =>
      'PageSize(widthNpp: $widthNpp, heightNpp: $heightNpp)';
}

/// A finite point in page-local NPP coordinates.
///
/// Negative coordinates are valid values; page containment is a separate
/// policy and is not enforced by this type.
class PagePoint {
  PagePoint(this.xNpp, this.yNpp) {
    if (!xNpp.isFinite) {
      throw ArgumentError.value(xNpp, 'xNpp', 'must be finite');
    }
    if (!yNpp.isFinite) {
      throw ArgumentError.value(yNpp, 'yNpp', 'must be finite');
    }
  }

  final double xNpp;
  final double yNpp;

  @override
  bool operator ==(Object other) =>
      other is PagePoint && other.xNpp == xNpp && other.yNpp == yNpp;

  @override
  int get hashCode => Object.hash(xNpp, yNpp);

  @override
  String toString() => 'PagePoint(xNpp: $xNpp, yNpp: $yNpp)';
}

/// A finite page-local rectangle with non-negative extents, measured in NPP.
///
/// Its origin may be negative or outside the page. Containment is deliberately
/// not enforced here.
class PageRect {
  PageRect(this.xNpp, this.yNpp, this.widthNpp, this.heightNpp) {
    if (!xNpp.isFinite) {
      throw ArgumentError.value(xNpp, 'xNpp', 'must be finite');
    }
    if (!yNpp.isFinite) {
      throw ArgumentError.value(yNpp, 'yNpp', 'must be finite');
    }
    if (!widthNpp.isFinite || widthNpp < 0) {
      throw ArgumentError.value(
        widthNpp,
        'widthNpp',
        'must be finite and non-negative',
      );
    }
    if (!heightNpp.isFinite || heightNpp < 0) {
      throw ArgumentError.value(
        heightNpp,
        'heightNpp',
        'must be finite and non-negative',
      );
    }
  }

  final double xNpp;
  final double yNpp;
  final double widthNpp;
  final double heightNpp;

  double get rightNpp => xNpp + widthNpp;

  double get bottomNpp => yNpp + heightNpp;

  @override
  bool operator ==(Object other) =>
      other is PageRect &&
      other.xNpp == xNpp &&
      other.yNpp == yNpp &&
      other.widthNpp == widthNpp &&
      other.heightNpp == heightNpp;

  @override
  int get hashCode => Object.hash(xNpp, yNpp, widthNpp, heightNpp);

  @override
  String toString() =>
      'PageRect(xNpp: $xNpp, yNpp: $yNpp, '
      'widthNpp: $widthNpp, heightNpp: $heightNpp)';
}

/// Returns whether [rect] is fully contained by [page].
///
/// This predicate does not modify or clip [rect]. Overflow while calculating
/// the far edges is treated as outside the page.
bool isPageRectWithinPage(PageRect rect, PageSize page) {
  if (rect.xNpp < 0 || rect.yNpp < 0) {
    return false;
  }

  final right = rect.xNpp + rect.widthNpp;
  final bottom = rect.yNpp + rect.heightNpp;

  if (!right.isFinite || !bottom.isFinite) {
    return false;
  }

  return right <= page.widthNpp && bottom <= page.heightNpp;
}


/// Stable identity for a document page.
class PageId {
  PageId(this.value) {
    if (value.trim().isEmpty) {
      throw ArgumentError.value(value, 'value', 'must not be empty');
    }
  }

  final String value;

  @override
  bool operator ==(Object other) => other is PageId && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'PageId($value)';
}

/// A page-local point qualified by the identity of its owning page.
class PageQualifiedPoint {
  const PageQualifiedPoint(this.pageId, this.point);

  final PageId pageId;
  final PagePoint point;

  @override
  bool operator ==(Object other) =>
      other is PageQualifiedPoint &&
      other.pageId == pageId &&
      other.point == point;

  @override
  int get hashCode => Object.hash(pageId, point);

  @override
  String toString() => 'PageQualifiedPoint(pageId: $pageId, point: $point)';
}
