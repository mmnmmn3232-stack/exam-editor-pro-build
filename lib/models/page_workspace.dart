import 'exam_document.dart';
import 'page_geometry.dart';

/// Bounds for the active page only; coordinates remain page-local NPP.
class WorkspaceBounds {
  WorkspaceBounds({required this.pageId, required this.pageSize});

  final PageId pageId;
  final PageSize pageSize;

  bool contains(PageQualifiedPoint point) =>
      point.pageId == pageId &&
      point.point.xNpp >= 0 &&
      point.point.yNpp >= 0 &&
      point.point.xNpp <= pageSize.widthNpp &&
      point.point.yNpp <= pageSize.heightNpp;

  @override
  bool operator ==(Object other) =>
      other is WorkspaceBounds &&
      other.pageId == pageId &&
      other.pageSize == pageSize;

  @override
  int get hashCode => Object.hash(pageId, pageSize);
}

/// Throws [ArgumentError] when a page or one of its elements has invalid
/// geometry. Values are validated as stored: nothing is clipped or normalized.
/// Element origins may remain outside the page for legacy compatibility.
void validateExamPageGeometry(ExamPage page) {
  PageSize(page.width, page.height);

  for (var index = 0; index < page.elements.length; index++) {
    final element = page.elements[index];
    final rect = PageRect(
      element.x,
      element.y,
      element.width,
      element.height,
    );
    if (rect.widthNpp <= 0 || rect.heightNpp <= 0) {
      throw ArgumentError.value(
        rect,
        'elements[$index]',
        'element width and height must be greater than zero',
      );
    }
    if (!rect.rightNpp.isFinite || !rect.bottomNpp.isFinite) {
      throw ArgumentError.value(
        rect,
        'elements[$index]',
        'element far edges must be finite',
      );
    }
  }
}
