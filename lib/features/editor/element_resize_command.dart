import 'dart:convert';

import '../../core/admission/value_objects.dart';
import '../../core/history/command_history.dart';
import '../../models/exam_document.dart';
import 'editor_bounds_policy.dart';

enum ResizeCorner { topLeft, topRight, bottomLeft, bottomRight }

/// Minimum editable bounds in logical page points (NPP), by element kind.
({double minWidth, double minHeight}) minSizeForElementType(String type) {
  switch (type) {
    case 'text':
    case 'header':
    case 'question':
      return (minWidth: 40.0, minHeight: 24.0);
    case 'image':
    case 'table':
    case 'matrix':
      return (minWidth: 48.0, minHeight: 32.0);
    default:
      return (minWidth: 24.0, minHeight: 24.0);
  }
}

typedef ResizedBounds = ({double x, double y, double width, double height});

ResizedBounds computeResizedBounds({
  required double x,
  required double y,
  required double width,
  required double height,
  required ResizeCorner corner,
  required double deltaX,
  required double deltaY,
  double minWidth = 24.0,
  double minHeight = 24.0,
}) {
  final values = [x, y, width, height, deltaX, deltaY, minWidth, minHeight];
  if (values.any((value) => !value.isFinite) ||
      width <= 0 || height <= 0 || minWidth <= 0 || minHeight <= 0) {
    throw ArgumentError('Resize geometry and deltas must be finite and positive.');
  }

  final right = x + width;
  final bottom = y + height;
  if (!right.isFinite || !bottom.isFinite) {
    throw ArgumentError('The opposite corner must remain finite.');
  }

  switch (corner) {
    case ResizeCorner.topLeft:
      final nextWidth = (width - deltaX).clamp(minWidth, double.infinity).toDouble();
      final nextHeight = (height - deltaY).clamp(minHeight, double.infinity).toDouble();
      return (x: right - nextWidth, y: bottom - nextHeight,
        width: nextWidth, height: nextHeight);
    case ResizeCorner.topRight:
      final nextWidth = (width + deltaX).clamp(minWidth, double.infinity).toDouble();
      final nextHeight = (height - deltaY).clamp(minHeight, double.infinity).toDouble();
      return (x: x, y: bottom - nextHeight, width: nextWidth, height: nextHeight);
    case ResizeCorner.bottomLeft:
      final nextWidth = (width - deltaX).clamp(minWidth, double.infinity).toDouble();
      final nextHeight = (height + deltaY).clamp(minHeight, double.infinity).toDouble();
      return (x: right - nextWidth, y: y, width: nextWidth, height: nextHeight);
    case ResizeCorner.bottomRight:
      final nextWidth = (width + deltaX).clamp(minWidth, double.infinity).toDouble();
      final nextHeight = (height + deltaY).clamp(minHeight, double.infinity).toDouble();
      return (x: x, y: y, width: nextWidth, height: nextHeight);
  }
}

/// Returns the nearest corner handle hit in page-local NPP, or null.
/// Handle radius is derived from logical screen pixels and the current scale;
/// this function never changes the supplied element geometry.
ResizeCorner? hitTestResizeHandle({
  required double x,
  required double y,
  required double width,
  required double height,
  required double pointX,
  required double pointY,
  required double effectiveScale,
  double minLogicalScreenPx = 24.0,
}) {
  final values = [x, y, width, height, pointX, pointY, effectiveScale, minLogicalScreenPx];
  if (values.any((value) => !value.isFinite) ||
      width <= 0 || height <= 0 || effectiveScale <= 0 || minLogicalScreenPx < 0) {
    return null;
  }
  final radius = minLogicalScreenPx / effectiveScale;
  final candidates = <(ResizeCorner, double)>[
    (ResizeCorner.topLeft, (pointX - x) * (pointX - x) + (pointY - y) * (pointY - y)),
    (ResizeCorner.topRight, (pointX - (x + width)) * (pointX - (x + width)) + (pointY - y) * (pointY - y)),
    (ResizeCorner.bottomLeft, (pointX - x) * (pointX - x) + (pointY - (y + height)) * (pointY - (y + height))),
    (ResizeCorner.bottomRight, (pointX - (x + width)) * (pointX - (x + width)) + (pointY - (y + height)) * (pointY - (y + height))),
  ];
  candidates.sort((a, b) => a.$2.compareTo(b.$2));
  return candidates.first.$2 <= radius * radius ? candidates.first.$1 : null;
}

NoonDocumentCommand<List<ExamPage>> buildElementResizeCommand({
  required String pageId,
  required String elementId,
  required double originalX,
  required double originalY,
  required double originalWidth,
  required double originalHeight,
  required ResizedBounds resizedBounds,
  required String operationId,
  required String documentId,
  required Revision expectedBaseRevision,
  EditableBodyBounds? editableBounds,
}) {
  final boundedResize = editableBounds == null
      ? resizedBounds
      : clampEditableElementBounds(
          x: resizedBounds.x, y: resizedBounds.y,
          width: resizedBounds.width, height: resizedBounds.height,
          bounds: editableBounds,
        );
  final original = [originalX, originalY, originalWidth, originalHeight];
  final resized = [boundedResize.x, boundedResize.y, boundedResize.width, boundedResize.height];
  if (original.any((value) => !value.isFinite) ||
      resized.any((value) => !value.isFinite) ||
      originalWidth <= 0 || originalHeight <= 0 ||
      resizedBounds.width <= 0 || resizedBounds.height <= 0) {
    throw ArgumentError('Original and resized bounds must be finite with positive dimensions.');
  }

  List<ExamPage> replaceBounds(List<ExamPage> current, List<double> bounds) {
    var pageMatches = 0;
    var elementMatches = 0;
    for (final page in current) {
      if (page.id != pageId) continue;
      pageMatches++;
      elementMatches += page.elements.where((element) => element.id == elementId).length;
    }
    if (pageMatches != 1 || elementMatches != 1) {
      throw StateError('Expected exactly one matching page and element.');
    }
    final pages = current.map((page) {
      if (page.id != pageId) return page;
      final elements = page.elements.map((element) {
        if (element.id != elementId) return element;
        return ExamElement(
          id: element.id, type: element.type,
          x: bounds[0], y: bounds[1], width: bounds[2], height: bounds[3],
          content: element.content, fontSize: element.fontSize,
          isBold: element.isBold, isItalic: element.isItalic,
          textAlignment: element.textAlignment,
          sideLabelRight: element.sideLabelRight, sideLabelLeft: element.sideLabelLeft,
          questionGroupId: element.questionGroupId,
          segmentIndex: element.segmentIndex, segmentCount: element.segmentCount,
        );
      }).toList(growable: false);
      return ExamPage(
        id: page.id, width: page.width, height: page.height,
        isImportedPdf: page.isImportedPdf, elements: elements,
      );
    }).toList(growable: false);
    return List<ExamPage>.unmodifiable(pages);
  }

  String digest(List<ExamPage> pages) => jsonEncode(
    pages.map((page) => _resizeCanonical(page.toMap())).toList(),
  );

  return NoonDocumentCommand<List<ExamPage>>(
    operationId: OperationId(operationId),
    documentId: DocumentId(documentId),
    expectedBaseRevision: expectedBaseRevision,
    candidateDigest: (candidate) => CandidateDigest(digest(candidate)),
    apply: (current) => replaceBounds(current, resized),
    invert: (current) => replaceBounds(current, original),
  );
}

Object? _resizeCanonical(Object? value) {
  if (value is double && !value.isFinite) {
    if (value.isNaN) return 'NaN';
    return value.isNegative ? '-Infinity' : 'Infinity';
  }
  if (value is Map) {
    return <String, Object?>{
      for (final entry in value.entries) entry.key.toString(): _resizeCanonical(entry.value),
    };
  }
  if (value is Iterable) return value.map(_resizeCanonical).toList(growable: false);
  return value;
}
