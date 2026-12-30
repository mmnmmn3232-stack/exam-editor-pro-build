import 'exam_document.dart';
import 'page_geometry.dart';

/// A single selected element, qualified by the page that owns it.
class SelectedElementRef {
  const SelectedElementRef({required this.pageId, required this.elementId});

  final String pageId;
  final String elementId;

  @override
  bool operator ==(Object other) =>
      other is SelectedElementRef &&
      other.pageId == pageId &&
      other.elementId == elementId;

  @override
  int get hashCode => Object.hash(pageId, elementId);
}

/// Finds the visually topmost element containing the supplied page point.
///
/// Elements are checked in reverse paint order. The minimum touch target is
/// expanded symmetrically in page space and never changes stored geometry.
SelectedElementRef? hitTestPageElements({
  required List<ExamElement> elements,
  PageQualifiedPoint? qualifiedPoint,
  PagePoint? pagePoint,
  PageSize? pageSize,
  PageId? pageId,
  required double effectiveScale,
  double minLogicalScreenPx = 24,
}) {
  if ((qualifiedPoint == null) == (pagePoint == null)) {
    throw ArgumentError('Provide exactly one of qualifiedPoint or pagePoint.');
  }
  if (!effectiveScale.isFinite || effectiveScale <= 0) {
    throw ArgumentError.value(effectiveScale, 'effectiveScale');
  }
  if (!minLogicalScreenPx.isFinite || minLogicalScreenPx < 0) {
    throw ArgumentError.value(minLogicalScreenPx, 'minLogicalScreenPx');
  }

  late final PagePoint point;
  late final PageId resolvedPageId;
  if (qualifiedPoint != null) {
    if (pageSize != null || pageId != null) {
      throw ArgumentError('pageSize/pageId are only valid with pagePoint.');
    }
    point = qualifiedPoint.point;
    resolvedPageId = qualifiedPoint.pageId;
  } else {
    if (pageSize == null || pageId == null) {
      throw ArgumentError('pagePoint requires pageSize and pageId.');
    }
    final candidate = pagePoint!;
    if (candidate.xNpp < 0 ||
        candidate.yNpp < 0 ||
        candidate.xNpp > pageSize.widthNpp ||
        candidate.yNpp > pageSize.heightNpp) {
      return null;
    }
    point = candidate;
    resolvedPageId = pageId;
  }

  final minimumExtent = minLogicalScreenPx / effectiveScale;
  for (final element in elements.reversed) {
    final width = element.width < minimumExtent ? minimumExtent : element.width;
    final height = element.height < minimumExtent ? minimumExtent : element.height;
    final left = element.x - (width - element.width) / 2;
    final top = element.y - (height - element.height) / 2;
    if (point.xNpp >= left &&
        point.xNpp <= left + width &&
        point.yNpp >= top &&
        point.yNpp <= top + height) {
      return SelectedElementRef(
        pageId: resolvedPageId.value,
        elementId: element.id,
      );
    }
  }
  return null;
}
