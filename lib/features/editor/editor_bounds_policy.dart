import 'dart:math' as math;

import '../../models/exam_document.dart';

typedef EditableBodyBounds = ({double left, double top, double right, double bottom});
typedef EditableElementBounds = ({double x, double y, double width, double height});

/// Only independent visual objects may be freely moved or resized.
/// Unknown and text-bearing kinds deliberately fail closed.
bool isFreelyEditableElementType(String type) =>
    const {'image', 'matrix', 'geometry', 'math', 'chemistry'}.contains(type.trim().toLowerCase());

/// Derives the usable body from the fixed template's measured question-panel rails.
/// Settings change printed text, not the fixed structural panel geometry.
EditableBodyBounds editableBodyBoundsForPage(ExamPage page, ExamSheetSettings settings) {
  if (page.isImportedPdf) {
    return (left: 0, top: 0, right: page.width, bottom: page.height);
  }
  final width = page.width.isFinite && page.width > 0 ? page.width : 595.0;
  final height = page.height.isFinite && page.height > 0 ? page.height : 842.0;
  final scaleX = width / 595.0;
  final scaleY = height / 842.0;
  // PurpleExamTemplatePainter: rails 40.57..547.67 translated by 3.38;
  // inset by half the 2.2 NPP outline stroke.
  return (
    left: (40.57 + 3.38 + 1.1) * scaleX,
    top: (264.32 + 1.1) * scaleY,
    right: (547.67 + 3.38 - 1.1) * scaleX,
    bottom: (773.56 - 1.1) * scaleY,
  );
}

/// Clamps the complete object rectangle to the permitted body.
EditableElementBounds clampEditableElementBounds({
  required double x, required double y, required double width, required double height,
  required EditableBodyBounds bounds, double minWidth = 1.0, double minHeight = 1.0,
}) {
  final bodyWidth = math.max(0.0, bounds.right - bounds.left);
  final bodyHeight = math.max(0.0, bounds.bottom - bounds.top);
  final lowerWidth = math.min(math.max(1.0, minWidth), bodyWidth);
  final lowerHeight = math.min(math.max(1.0, minHeight), bodyHeight);
  final safeWidth = (width.isFinite ? width : lowerWidth).clamp(lowerWidth, bodyWidth).toDouble();
  final safeHeight = (height.isFinite ? height : lowerHeight).clamp(lowerHeight, bodyHeight).toDouble();
  final maxX = math.max(bounds.left, bounds.right - safeWidth);
  final maxY = math.max(bounds.top, bounds.bottom - safeHeight);
  final safeX = (x.isFinite ? x : bounds.left).clamp(bounds.left, maxX).toDouble();
  final safeY = (y.isFinite ? y : bounds.top).clamp(bounds.top, maxY).toDouble();
  return (x: safeX, y: safeY, width: safeWidth, height: safeHeight);
}

/// AABB collision check against every other object on the same page.
bool overlapsAnyElement({
  required ExamPage page, required EditableElementBounds candidate,
  required String ignoredElementId, double safetyMargin = 2.0,
}) {
  final values = [candidate.x, candidate.y, candidate.width, candidate.height, safetyMargin];
  if (values.any((v) => !v.isFinite) || candidate.width <= 0 || candidate.height <= 0 || safetyMargin < 0) return true;
  final left = candidate.x - safetyMargin / 2;
  final top = candidate.y - safetyMargin / 2;
  final right = candidate.x + candidate.width + safetyMargin / 2;
  final bottom = candidate.y + candidate.height + safetyMargin / 2;
  for (final element in page.elements) {
    if (element.id == ignoredElementId || element.type == 'pdf_background') continue;
    final otherRight = element.x + element.width;
    final otherBottom = element.y + element.height;
    if (![element.x, element.y, element.width, element.height, otherRight, otherBottom].every((v) => v.isFinite) || element.width <= 0 || element.height <= 0) return true;
    if (left < otherRight && right > element.x && top < otherBottom && bottom > element.y) return true;
  }
  return false;
}
