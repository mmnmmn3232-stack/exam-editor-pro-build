import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';

/// Transient camera state. It must never be serialized into ExamDocument.
class CanvasViewportController extends ChangeNotifier {
  CanvasViewportController({
    double initialScale = 1,
    ui.Offset initialTranslation = ui.Offset.zero,
    this.minScale = 0.35,
    this.maxScale = 4,
  })  : _scale = initialScale.clamp(minScale, maxScale).toDouble(),
        _translation = initialTranslation {
    if (!minScale.isFinite || !maxScale.isFinite ||
        minScale <= 0 || maxScale < minScale) {
      throw ArgumentError('Invalid viewport scale bounds.');
    }
  }

  final double minScale;
  final double maxScale;
  double _scale;
  ui.Offset _translation;

  double get scale => _scale;
  ui.Offset get translation => _translation;

  ui.Offset toViewport(ui.Offset pagePoint) =>
      pagePoint * _scale + _translation;

  ui.Offset toPage(ui.Offset viewportPoint) =>
      (viewportPoint - _translation) / _scale;

  void setView({
    required double scale,
    required ui.Offset translation,
    bool notify = true,
  }) {
    _scale = scale.clamp(minScale, maxScale).toDouble();
    _translation = translation;
    if (notify) notifyListeners();
  }

  void panBy(ui.Offset viewportDelta, {ui.Size? viewportSize, ui.Size? pageSize}) {
    _translation += viewportDelta;
    if (viewportSize != null && pageSize != null) {
      _clampToViewport(viewportSize, pageSize);
    }
    notifyListeners();
  }

  /// Zooms around a viewport focal point without moving the page point beneath it.
  void zoomAt(
    ui.Offset focalPoint,
    double requestedScale, {
    ui.Size? viewportSize,
    ui.Size? pageSize,
  }) {
    final pageAnchor = toPage(focalPoint);
    _scale = requestedScale.clamp(minScale, maxScale).toDouble();
    _translation = focalPoint - pageAnchor * _scale;
    if (viewportSize != null && pageSize != null) {
      _clampToViewport(viewportSize, pageSize);
    }
    notifyListeners();
  }

  /// Applies a gesture-relative zoom while following the moving pinch focal point.
  void updateFocalZoom({
    required double startScale,
    required ui.Offset startTranslation,
    required ui.Offset startFocalPoint,
    required ui.Offset currentFocalPoint,
    required double gestureScale,
    ui.Size? viewportSize,
    ui.Size? pageSize,
  }) {
    if (!startScale.isFinite || startScale <= 0 ||
        !gestureScale.isFinite || gestureScale <= 0) {
      return;
    }
    final pageAnchor = (startFocalPoint - startTranslation) / startScale;
    _scale = (startScale * gestureScale).clamp(minScale, maxScale).toDouble();
    _translation = currentFocalPoint - pageAnchor * _scale;
    if (viewportSize != null && pageSize != null) {
      _clampToViewport(viewportSize, pageSize);
    }
    notifyListeners();
  }

  void centerPage(ui.Size viewportSize, ui.Size pageSize, {double margin = 24}) {
    final availableWidth = (viewportSize.width - margin * 2).clamp(1, double.infinity);
    final availableHeight = (viewportSize.height - margin * 2).clamp(1, double.infinity);
    _scale = (availableWidth / pageSize.width)
        .clamp(minScale, 1.0)
        .toDouble();
    final heightScale = availableHeight / pageSize.height;
    _scale = _scale < heightScale ? _scale : heightScale.clamp(minScale, 1.0).toDouble();
    _translation = ui.Offset(
      (viewportSize.width - pageSize.width * _scale) / 2,
      (viewportSize.height - pageSize.height * _scale) / 2,
    );
    notifyListeners();
  }

  /// Keeps a deliberate visible strip of the finite page reachable at all times.
  void _clampToViewport(ui.Size viewportSize, ui.Size pageSize) {
    const minVisible = 48.0;
    final minX = minVisible - pageSize.width * _scale;
    final maxX = viewportSize.width - minVisible;
    final minY = minVisible - pageSize.height * _scale;
    final maxY = viewportSize.height - minVisible;
    _translation = ui.Offset(
      _translation.dx.clamp(minX, maxX).toDouble(),
      _translation.dy.clamp(minY, maxY).toDouble(),
    );
  }
}
