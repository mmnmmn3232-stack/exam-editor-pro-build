import 'dart:convert';

import '../../core/admission/engine_validation.dart';
import '../../core/admission/value_objects.dart';
import '../../core/history/command_history.dart';
import '../../models/exam_document.dart';
import 'editor_bounds_policy.dart';
import '../../models/page_workspace.dart';

/// Builds an immutable command that moves exactly one element on [pageId].
///
/// Coordinates are page-local NPP. The command does not mutate [current], any
/// page, or any element; admission remains the authority for accepting a move.
NoonDocumentCommand<List<ExamPage>> buildElementMoveCommand({
  required String pageId,
  required String elementId,
  required double deltaX,
  required double deltaY,
  required String operationId,
  required String documentId,
  required Revision expectedBaseRevision,
  EditableBodyBounds? editableBounds,
}) {
  List<ExamPage> move(List<ExamPage> current, double direction, {bool clampResult = true}) {
    var matchingPages = 0;
    var matchingElements = 0;

    for (final page in current) {
      if (page.id != pageId) continue;
      matchingPages++;
      matchingElements +=
          page.elements.where((element) => element.id == elementId).length;
    }

    if (matchingPages != 1 || matchingElements != 1) {
      throw StateError(
        'Expected exactly one page and element for the requested move.',
      );
    }

    final next = current.map((page) {
      if (page.id != pageId) return page;
      final elements = page.elements.map((element) {
        if (element.id != elementId) return element;
        final moved = editableBounds == null || !clampResult
            ? (x: element.x + (deltaX * direction), y: element.y + (deltaY * direction), width: element.width, height: element.height)
            : clampEditableElementBounds(
                x: element.x + (deltaX * direction),
                y: element.y + (deltaY * direction),
                width: element.width,
                height: element.height,
                bounds: editableBounds,
              );
        return ExamElement(
          id: element.id,
          type: element.type,
          x: moved.x,
          y: moved.y,
          width: moved.width,
          height: moved.height,
          content: element.content,
          fontSize: element.fontSize,
          isBold: element.isBold,
          isItalic: element.isItalic,
          textAlignment: element.textAlignment,
          sideLabelRight: element.sideLabelRight,
          sideLabelLeft: element.sideLabelLeft,
          questionGroupId: element.questionGroupId,
          segmentIndex: element.segmentIndex,
          segmentCount: element.segmentCount,
        );
      }).toList(growable: false);
      return ExamPage(
        id: page.id,
        width: page.width,
        height: page.height,
        isImportedPdf: page.isImportedPdf,
        elements: elements,
      );
    }).toList(growable: false);

    return List<ExamPage>.unmodifiable(next);
  }

  return NoonDocumentCommand<List<ExamPage>>(
    operationId: OperationId(operationId),
    documentId: DocumentId(documentId),
    expectedBaseRevision: expectedBaseRevision,
    candidateDigest: (candidate) => CandidateDigest(_pagesDigest(candidate)),
    apply: (current) => move(current, 1),
    invert: (current) => move(current, -1, clampResult: false),
  );
}

/// Validates every page using the shared G16 geometry contract.
EngineValidationResult validatePagesForAdmission(List<ExamPage> pages) {
  try {
    for (final page in pages) {
      validateExamPageGeometry(page);
    }
    return EngineValidationResult(engineId: 'E1', passed: true);
  } on Object catch (error) {
    return EngineValidationResult(
      engineId: 'E1',
      passed: false,
      reason: error.toString(),
    );
  }
}

String _pagesDigest(List<ExamPage> pages) {
  // Preserve a deterministic representation even for invalid non-finite
  // candidates, so E1 validation can reject them through DocumentCoreAdmission.
  final canonical = pages.map((page) => _canonicalize(page.toMap())).toList();
  return jsonEncode(canonical);
}

Object? _canonicalize(Object? value) {
  if (value is double && !value.isFinite) {
    if (value.isNaN) return 'NaN';
    return value.isNegative ? '-Infinity' : 'Infinity';
  }
  if (value is Map) {
    return <String, Object?>{
      for (final entry in value.entries)
        entry.key.toString(): _canonicalize(entry.value),
    };
  }
  if (value is Iterable) {
    return value.map(_canonicalize).toList(growable: false);
  }
  return value;
}
