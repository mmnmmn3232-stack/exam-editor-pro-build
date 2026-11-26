import 'dart:math' as math;
import 'dart:ui' as ui;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'canvas_viewport_controller.dart';
import 'page_coordinate_system.dart';

enum CanvasInteractionMode { select, hand, textEditing }

enum _CanvasGestureMode { idle, pan, move, resize, zoom }

/// Geometry-only adapter supplied by the owning engine.
/// E1 does not own the element model or its persistence.
class CanvasElementGeometry {
  const CanvasElementGeometry({
    required this.id,
    required this.rect,
    this.locked = false,
  });

  final String id;
  final ui.Rect rect;
  final bool locked;
}

/// Finite page viewport with camera, hit testing, selection, move and resize.
///
/// [child] is rendered in canonical page coordinates at [pageSize]. Preview
/// geometry is transient; only [onTransformCommit] should update the document.
class PageCanvas extends StatefulWidget {
  const PageCanvas({
    super.key,
    required this.pageSize,
    required this.elements,
    required this.child,
    this.selectedElementId,
    this.onSelectionChanged,
    this.onTransformPreview,
    this.onTransformCommit,
    this.controller,
    this.interactionMode = CanvasInteractionMode.select,
    this.fitToViewport = true,
  });

  final ui.Size pageSize;
  final List<CanvasElementGeometry> elements;
  final Widget child;
  final String? selectedElementId;
  final ValueChanged<String?>? onSelectionChanged;
  final void Function(String id, ui.Rect rect)? onTransformPreview;
  final void Function(String id, ui.Rect rect)? onTransformCommit;
  final CanvasViewportController? controller;
  final CanvasInteractionMode interactionMode;
  final bool fitToViewport;

  @override
  State<PageCanvas> createState() => _PageCanvasState();
}

class _PageCanvasState extends State<PageCanvas> {
  static const double _handleHitRadius = 40;
  static const double _minimumElementSize = 24;

  late CanvasViewportController _controller;
  bool _ownsController = false;
  bool _didInitialFit = false;
  ui.Size? _lastFitViewportSize;
  ui.Size _viewportSize = ui.Size.zero;

  final Set<int> _pointerIds = <int>{};
  final Map<int, ui.Offset> _pointerPositions = <int, ui.Offset>{};
  ui.Offset? _pointerDownLocal;
  ui.Offset? _twoPointerStartFocalPoint;
  ui.Offset? _lastSinglePointerPosition;
  bool _gestureActive = false;
  int _lastPointerCount = 1;
  double _zoomStartScale = 1;
  double _zoomStartGestureScale = 1;
  ui.Offset _zoomStartTranslation = ui.Offset.zero;
  ui.Offset _zoomStartFocalPoint = ui.Offset.zero;

  _CanvasGestureMode _gestureMode = _CanvasGestureMode.idle;
  String? _activeElementId;
  ui.Rect? _startRect;
  ui.Rect? _previewRect;

  @override
  void initState() {
    super.initState();
    _attachController(widget.controller);
  }

  void _attachController(CanvasViewportController? supplied) {
    _ownsController = supplied == null;
    _controller = supplied ?? CanvasViewportController();
    _controller.addListener(_onViewportChanged);
  }

  @override
  void didUpdateWidget(covariant PageCanvas oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _controller.removeListener(_onViewportChanged);
      if (_ownsController) _controller.dispose();
      _attachController(widget.controller);
      _didInitialFit = false;
    }
    if (oldWidget.pageSize != widget.pageSize ||
        (!oldWidget.fitToViewport && widget.fitToViewport)) {
      _didInitialFit = false;
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onViewportChanged);
    if (_ownsController) _controller.dispose();
    super.dispose();
  }

  void _onViewportChanged() {
    if (mounted) setState(() {});
  }

  void _fitIfNeeded(ui.Size viewportSize) {
    if (!widget.fitToViewport) return;
    if (_lastFitViewportSize != viewportSize) {
      _lastFitViewportSize = viewportSize;
      _didInitialFit = false;
    }
    if (_didInitialFit) return;
    final availableWidth = math.max(1.0, viewportSize.width - 48);
    final availableHeight = math.max(1.0, viewportSize.height - 48);
    final fitted = math.min(
      availableWidth / widget.pageSize.width,
      availableHeight / widget.pageSize.height,
    ).clamp(_controller.minScale, 1.0).toDouble();
    final translation = ui.Offset(
      (viewportSize.width - widget.pageSize.width * fitted) / 2,
      (viewportSize.height - widget.pageSize.height * fitted) / 2,
    );
    _controller.setView(scale: fitted, translation: translation, notify: false);
    _didInitialFit = true;
  }

  CanvasElementGeometry? _elementById(String? id) {
    if (id == null) return null;
    for (final element in widget.elements) {
      if (element.id == id) return element;
    }
    return null;
  }

  CanvasElementGeometry? _hitTest(ui.Offset viewportPoint) {
    final pagePoint = PageCoordinateSystem(pageSize: widget.pageSize).viewportToPage(
      viewportPoint,
      scale: _controller.scale,
      translation: _controller.translation,
    );
    for (final element in widget.elements.reversed) {
      if (element.rect.contains(pagePoint)) return element;
    }
    return null;
  }

  bool _isResizeHandleHit(ui.Offset viewportPoint, ui.Rect pageRect) {
    final handleCenter = _controller.toViewport(pageRect.bottomRight);
    return (viewportPoint - handleCenter).distance <= _handleHitRadius;
  }

  void _handlePointerDown(PointerDownEvent event) {
    if (_pointerIds.isEmpty) {
      _pointerDownLocal = event.localPosition;
    }
    _pointerIds.add(event.pointer);
    _pointerPositions[event.pointer] = event.localPosition;
    if (_pointerIds.length >= 2) {
      var focal = ui.Offset.zero;
      for (final position in _pointerPositions.values) {
        focal += position;
      }
      _twoPointerStartFocalPoint =
          focal / _pointerPositions.length.toDouble();
    }
  }

  void _handlePointerMove(PointerMoveEvent event) {
    if (_pointerIds.contains(event.pointer)) {
      _pointerPositions[event.pointer] = event.localPosition;
    }
  }

  void _handlePointerUp(PointerEvent event) {
    _pointerIds.remove(event.pointer);
    _pointerPositions.remove(event.pointer);
    if (_pointerIds.length < 2) {
      _twoPointerStartFocalPoint = null;
    }
  }
  void _handleScaleStart(ScaleStartDetails details) {
    if (widget.interactionMode == CanvasInteractionMode.textEditing) return;
    _gestureActive = true;
    _lastPointerCount = math.max(1, _pointerIds.length).toInt();
    _zoomStartScale = _controller.scale;
    _zoomStartGestureScale = 1;
    _zoomStartTranslation = _controller.translation;
    _zoomStartFocalPoint = _lastPointerCount >= 2
        ? (_twoPointerStartFocalPoint ?? details.localFocalPoint)
        : details.localFocalPoint;
    _lastSinglePointerPosition = _pointerDownLocal ?? details.localFocalPoint;
    _activeElementId = null;
    _startRect = null;
    _previewRect = null;

    if (_lastPointerCount >= 2 || widget.interactionMode == CanvasInteractionMode.hand) {
      _gestureMode = _lastPointerCount >= 2
          ? _CanvasGestureMode.zoom
          : _CanvasGestureMode.pan;
    } else {
      final down = _pointerDownLocal ?? details.localFocalPoint;
      final selected = _elementById(widget.selectedElementId);
      if (selected != null &&
          !selected.locked &&
          (_isResizeHandleHit(down, selected.rect) ||
              _isResizeHandleHit(details.localFocalPoint, selected.rect))) {
        _gestureMode = _CanvasGestureMode.resize;
        _activeElementId = selected.id;
        _startRect = selected.rect;
        _previewRect = selected.rect;
      } else {
        final hit = _hitTest(down);
        if (hit == null) {
          _gestureMode = _CanvasGestureMode.pan;
          widget.onSelectionChanged?.call(null);
        } else {
          widget.onSelectionChanged?.call(hit.id);
          if (hit.locked) {
            _gestureMode = _CanvasGestureMode.pan;
          } else {
            _gestureMode = _CanvasGestureMode.move;
            _activeElementId = hit.id;
            _startRect = hit.rect;
            _previewRect = hit.rect;
          }
        }
      }
    }

    // ScaleGestureRecognizer may accept the gesture only after touch slop has
    // already been crossed. Consume that initial displacement here so a short
    // drag (one move event followed by pointer-up) is not lost.
    if (_lastPointerCount == 1) {
      final down = _pointerDownLocal ?? details.localFocalPoint;
      final initialDelta = details.localFocalPoint - down;
      if (initialDelta != ui.Offset.zero) {
        _applySinglePointerDelta(initialDelta);
      }
      _lastSinglePointerPosition = details.localFocalPoint;
    }
  }

  void _switchToZoomMode(ui.Offset focalPoint) {
    if (_gestureMode == _CanvasGestureMode.move ||
        _gestureMode == _CanvasGestureMode.resize) {
      final id = _activeElementId;
      final original = _startRect;
      if (id != null && original != null) {
        widget.onTransformPreview?.call(id, original);
      }
    }
    _gestureMode = _CanvasGestureMode.zoom;
    _zoomStartScale = _controller.scale;
    // ScaleUpdateDetails.scale is measured from the two-pointer span at the
    // moment the second pointer joined, so the transition baseline is 1.
    _zoomStartGestureScale = 1;
    _zoomStartTranslation = _controller.translation;
    _zoomStartFocalPoint = focalPoint;
    _activeElementId = null;
    _startRect = null;
    _previewRect = null;
  }

  void _handleScaleUpdate(ScaleUpdateDetails details) {
    if (!_gestureActive ||
        widget.interactionMode == CanvasInteractionMode.textEditing) {
      return;
    }

    final pointerCount = math.max(1, details.pointerCount).toInt();
    if (pointerCount != _lastPointerCount) {
      if (pointerCount >= 2) {
        _switchToZoomMode(
          _twoPointerStartFocalPoint ?? details.localFocalPoint,
        );
      } else if (_gestureMode == _CanvasGestureMode.zoom) {
        // After a pinch ends, the remaining finger pans the camera rather
        // than unexpectedly grabbing an element.
        _gestureMode = _CanvasGestureMode.pan;
      }
      _lastPointerCount = pointerCount;
      _lastSinglePointerPosition = details.localFocalPoint;
      return;
    }

    if (pointerCount >= 2 || _gestureMode == _CanvasGestureMode.zoom) {
      // Derive every pinch update from the camera and focal point captured
      // when the second pointer joined. This avoids applying focal translation
      // twice and keeps the page point under the fingers stable.
      _controller.updateFocalZoom(
        startScale: _zoomStartScale,
        startTranslation: _zoomStartTranslation,
        startFocalPoint: _zoomStartFocalPoint,
        currentFocalPoint: details.localFocalPoint,
        gestureScale: details.scale / _zoomStartGestureScale,
        viewportSize: _viewportSize,
        pageSize: widget.pageSize,
      );
      return;
    }

    final previous = _lastSinglePointerPosition ?? details.localFocalPoint;
    final singlePointerDelta = details.localFocalPoint - previous;
    _lastSinglePointerPosition = details.localFocalPoint;
    _applySinglePointerDelta(singlePointerDelta);
  }

  void _applySinglePointerDelta(ui.Offset viewportDelta) {
    if (viewportDelta == ui.Offset.zero) return;
    switch (_gestureMode) {
      case _CanvasGestureMode.pan:
        _controller.panBy(
          viewportDelta,
          viewportSize: _viewportSize,
          pageSize: widget.pageSize,
        );
        break;
      case _CanvasGestureMode.move:
        final id = _activeElementId;
        final current = _previewRect;
        if (id == null || current == null) return;
        final pageDelta = viewportDelta / _controller.scale;
        final moved = current.shift(pageDelta);
        final maxLeft = math.max(0.0, widget.pageSize.width - moved.width);
        final maxTop = math.max(0.0, widget.pageSize.height - moved.height);
        _previewRect = ui.Rect.fromLTWH(
          moved.left.clamp(0.0, maxLeft).toDouble(),
          moved.top.clamp(0.0, maxTop).toDouble(),
          moved.width,
          moved.height,
        );
        widget.onTransformPreview?.call(id, _previewRect!);
        setState(() {});
        break;
      case _CanvasGestureMode.resize:
        final id = _activeElementId;
        final current = _previewRect;
        if (id == null || current == null) return;
        final pageDelta = viewportDelta / _controller.scale;
        final width = (current.width + pageDelta.dx)
            .clamp(_minimumElementSize, widget.pageSize.width - current.left)
            .toDouble();
        final height = (current.height + pageDelta.dy)
            .clamp(_minimumElementSize, widget.pageSize.height - current.top)
            .toDouble();
        _previewRect = ui.Rect.fromLTWH(current.left, current.top, width, height);
        widget.onTransformPreview?.call(id, _previewRect!);
        setState(() {});
        break;
      case _CanvasGestureMode.idle:
      case _CanvasGestureMode.zoom:
        break;
    }
  }

  void _handleScaleEnd(ScaleEndDetails details) {
    if (_gestureMode == _CanvasGestureMode.move ||
        _gestureMode == _CanvasGestureMode.resize) {
      final id = _activeElementId;
      final start = _startRect;
      final preview = _previewRect;
      if (id != null && start != null && preview != null && preview != start) {
        widget.onTransformCommit?.call(id, preview);
      }
    }
    _gestureActive = false;
    _gestureMode = _CanvasGestureMode.idle;
    _activeElementId = null;
    _startRect = null;
    _previewRect = null;
    _pointerDownLocal = null;
    _lastSinglePointerPosition = null;
    _lastPointerCount = 1;
    if (mounted) setState(() {});
  }

  void _handleTapUp(TapUpDetails details) {
    if (widget.interactionMode != CanvasInteractionMode.select) return;
    final hit = _hitTest(details.localPosition);
    widget.onSelectionChanged?.call(hit?.id);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        _viewportSize = ui.Size(constraints.maxWidth, constraints.maxHeight);
        _fitIfNeeded(_viewportSize);
        final selected = _elementById(widget.selectedElementId);
        return Listener(
          behavior: HitTestBehavior.opaque,
          onPointerDown: _handlePointerDown,
          onPointerMove: _handlePointerMove,
          onPointerUp: _handlePointerUp,
          onPointerCancel: _handlePointerUp,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onScaleStart: widget.interactionMode == CanvasInteractionMode.textEditing
                ? null
                : _handleScaleStart,
            onScaleUpdate: widget.interactionMode == CanvasInteractionMode.textEditing
                ? null
                : _handleScaleUpdate,
            onScaleEnd: widget.interactionMode == CanvasInteractionMode.textEditing
                ? null
                : _handleScaleEnd,
            onTapUp: widget.interactionMode == CanvasInteractionMode.select
                ? _handleTapUp
                : null,
            child: ClipRect(
              child: Stack(
                clipBehavior: Clip.hardEdge,
                children: [
                  Positioned(
                    left: _controller.translation.dx,
                    top: _controller.translation.dy,
                    child: Transform.scale(
                      scale: _controller.scale,
                      alignment: Alignment.topLeft,
                      child: SizedBox(
                        width: widget.pageSize.width,
                        height: widget.pageSize.height,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            widget.child,
                            IgnorePointer(
                              child: CustomPaint(
                                painter: _CanvasSelectionPainter(
                                  rect: _previewRect ?? selected?.rect,
                                  scale: _controller.scale,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CanvasSelectionPainter extends CustomPainter {
  const _CanvasSelectionPainter({required this.rect, required this.scale});

  final ui.Rect? rect;
  final double scale;

  @override
  void paint(Canvas canvas, ui.Size size) {
    final selected = rect;
    if (selected == null) return;
    final stroke = Paint()
      ..color = const Color(0xFF1976D2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5 / scale;
    canvas.drawRect(selected, stroke);
    canvas.drawCircle(
      selected.bottomRight,
      7 / scale,
      Paint()..color = const Color(0xFF1976D2),
    );
    canvas.drawCircle(
      selected.bottomRight,
      7 / scale,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.25 / scale,
    );
  }

  @override
  bool shouldRepaint(covariant _CanvasSelectionPainter oldDelegate) =>
      oldDelegate.rect != rect || oldDelegate.scale != scale;
}
