import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// Passive, diagnostic-only probes. Every probe returns its child unchanged.
class ImageLifecycleDiagnostics {
  ImageLifecycleDiagnostics._();

  static const bool enabled =
      bool.fromEnvironment('IMAGE_LIFECYCLE_TRACE');

  static final Stopwatch _clock = Stopwatch()..start();
  static final Set<String> _firstFrameReported = <String>{};
  static final Set<String> _pendingFrameReported = <String>{};
  static final Set<String> _pendingRasterLabels = <String>{};
  static bool _timingsCallbackRegistered = false;
  static bool _frameObserverRegistered = false;
  static int _nextFrameObserverId = 0;
  static final Map<int, String Function()> _frameObservers =
      <int, String Function()>{};
  static final Map<int, String> _lastFrameSnapshots = <int, String>{};

  static int get elapsedMicroseconds => _clock.elapsedMicroseconds;

  static int registerFrameObserver(String Function() snapshot) {
    final id = ++_nextFrameObserverId;
    _frameObservers[id] = snapshot;
    if (!_frameObserverRegistered) {
      _frameObserverRegistered = true;
      SchedulerBinding.instance.addPersistentFrameCallback((_) {
        final observers = Map<int, String Function()>.from(_frameObservers);
        for (final entry in observers.entries) {
          final before = entry.value();
          if (_lastFrameSnapshots[entry.key] != before) {
            _lastFrameSnapshots[entry.key] = before;
            _log(
              'frame-observer-${entry.key}',
              'persistent-frame-state {$before}',
            );
          }
          SchedulerBinding.instance.addPostFrameCallback((__) {
            if (!_frameObservers.containsKey(entry.key)) {
              return;
            }
            final after = entry.value();
            if (_lastFrameSnapshots[entry.key] != after) {
              _lastFrameSnapshots[entry.key] = after;
              _log(
                'frame-observer-${entry.key}',
                'post-frame-state {$after}',
              );
            }
          });
        }
      });
    }
    return id;
  }

  static void unregisterFrameObserver(int? id) {
    if (id == null) return;
    _frameObservers.remove(id);
    _lastFrameSnapshots.remove(id);
  }

  static void event(String label, String event) => _log(label, event);

  static String _routeDescription(Route<dynamic>? route) {
    if (route == null) return 'none';
    final name = route.settings.name ?? 'unnamed';
    return '${route.runtimeType}(name=$name)';
  }

  /// Observes Navigator transitions without changing route construction or behavior.
  static NavigatorObserver routeObserver() => _ImageLifecycleRouteObserver();

  static void routeEvent(String action, Route<dynamic>? route,
      [Route<dynamic>? previousRoute]) {
    _log(
      'navigator-route',
      '$action current=${_routeDescription(route)} '
      'previous=${_routeDescription(previousRoute)}',
    );
  }

  static void pointerDown(PointerDownEvent event) {
    if (!enabled) return;
    _log(
      'screen-sync',
      'pointer-down x=${event.position.dx.toStringAsFixed(1)} '
      'y=${event.position.dy.toStringAsFixed(1)} kind=${event.kind}',
    );
  }

  static void renderProbeEvent(String label, String event) => _log(label, event);

  static void _log(String label, String event) {
    if (!enabled) return;
    debugPrint(
      '[IMAGE_LIFECYCLE +${_clock.elapsedMicroseconds}us] '
      'image=$label event=$event',
    );
  }

  static void probeMounted(String label) {
    if (!enabled) return;
    _firstFrameReported.remove(label);
    _pendingFrameReported.remove(label);
    _log(label, 'image-widget-mounted');
    if (_timingsCallbackRegistered) return;
    _timingsCallbackRegistered = true;
    SchedulerBinding.instance.addTimingsCallback(_onFrameTimings);
  }

  static void probeDisposed(String label) {
    _log(label, 'image-widget-disposed');
  }

  static void lifecycleChanged(String label, AppLifecycleState state) {
    _log(label, 'app-lifecycle state=$state');
  }

  static void routeChanged(String label, bool? isCurrent) {
    _log(label, 'route-state isCurrent=$isCurrent');
  }

  static Widget Function(
    BuildContext context,
    Widget child,
    int? frame,
    bool wasSynchronouslyLoaded,
  ) frameBuilder(String label) {
    return (context, child, frame, wasSynchronouslyLoaded) {
      if (enabled && frame == null && !wasSynchronouslyLoaded &&
          _pendingFrameReported.add(label)) {
        _log(label, 'image-frame-pending');
      }
      if (enabled && (frame != null || wasSynchronouslyLoaded)) {
        if (_firstFrameReported.add(label)) {
          _log(
            label,
            'first-image-frame-delivered frame=$frame '
            'synchronous=$wasSynchronouslyLoaded',
          );
          _pendingRasterLabels.add(label);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _log(label, 'post-frame-after-image-delivery');
          });
        }
      }
      if (!enabled) return child;
      return ImagePaintProbe(
        label: '$label:image-child',
        child: child,
      );
    };
  }

  static void imageError(String label, Object error) {
    _log(label, 'image-error error=$error');
  }

  static void _onFrameTimings(List<ui.FrameTiming> timings) {
    if (!enabled || _pendingRasterLabels.isEmpty || timings.isEmpty) return;
    final labels = _pendingRasterLabels.toList()..sort();
    _pendingRasterLabels.clear();
    for (final timing in timings) {
      debugPrint(
        '[IMAGE_LIFECYCLE +${_clock.elapsedMicroseconds}us] '
        'event=raster-timing-after-image-frame images=${labels.join(",")} '
        'buildUs=${timing.buildDuration.inMicroseconds} '
        'rasterUs=${timing.rasterDuration.inMicroseconds} '
        'totalUs=${timing.totalSpan.inMicroseconds} '
        'vsyncStartUs=${timing.timestampInMicroseconds(ui.FramePhase.vsyncStart)} '
        'buildStartUs=${timing.timestampInMicroseconds(ui.FramePhase.buildStart)} '
        'buildFinishUs=${timing.timestampInMicroseconds(ui.FramePhase.buildFinish)} '
        'rasterStartUs=${timing.timestampInMicroseconds(ui.FramePhase.rasterStart)} '
        'rasterFinishUs=${timing.timestampInMicroseconds(ui.FramePhase.rasterFinish)}',
      );
    }
  }
}

/// Stateful lifecycle wrapper; its child is placed inside a pass-through paint probe.
class ImageLifecycleProbe extends StatefulWidget {
  const ImageLifecycleProbe({
    super.key,
    required this.label,
    required this.child,
  });

  final String label;
  final Widget child;

  @override
  State<ImageLifecycleProbe> createState() => _ImageLifecycleProbeState();
}

class _ImageLifecycleProbeState extends State<ImageLifecycleProbe>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    if (!ImageLifecycleDiagnostics.enabled) return;
    WidgetsBinding.instance.addObserver(this);
    ImageLifecycleDiagnostics.probeMounted(widget.label);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!ImageLifecycleDiagnostics.enabled) return;
    ImageLifecycleDiagnostics.routeChanged(
      widget.label,
      ModalRoute.of(context)?.isCurrent,
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    ImageLifecycleDiagnostics.lifecycleChanged(widget.label, state);
  }

  @override
  void dispose() {
    if (ImageLifecycleDiagnostics.enabled) {
      WidgetsBinding.instance.removeObserver(this);
      ImageLifecycleDiagnostics.probeDisposed(widget.label);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (ImageLifecycleDiagnostics.enabled) {
      ImageLifecycleDiagnostics._log(widget.label, 'image-widget-build');
    }
    if (!ImageLifecycleDiagnostics.enabled) return widget.child;
    return ImagePaintProbe(label: widget.label, child: widget.child);
  }
}

/// A pass-through RenderProxyBox that records layout and paint submissions.
/// It does not alter the child's constraints, size, transform, or paint output.
class ImagePaintProbe extends SingleChildRenderObjectWidget {
  const ImagePaintProbe({super.key, required this.label, required super.child});

  final String label;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderImagePaintProbe(label);

  @override
  void updateRenderObject(BuildContext context, RenderObject renderObject) {
    if (renderObject is _RenderImagePaintProbe) {
      renderObject.label = label;
    }
  }
}

class _RenderImagePaintProbe extends RenderProxyBox {
  _RenderImagePaintProbe(this.label);

  String label;
  int _paintCount = 0;
  bool _hasPainted = false;
  int _lastPaintAtUs = 0;
  String? _lastPaintAncestors;
  String? _lastLayoutSignature;
  int? _frameObserverId;

  String _renderBoxGeometry(RenderBox box) {
    if (!box.hasSize) return 'no-size';
    try {
      final origin = box.localToGlobal(Offset.zero);
      final xAxis = box.localToGlobal(const Offset(1, 0)) - origin;
      final yAxis = box.localToGlobal(const Offset(0, 1)) - origin;
      return 'size=${box.size.width.toStringAsFixed(1)}x'
          '${box.size.height.toStringAsFixed(1)} '
          'origin=(${origin.dx.toStringAsFixed(2)},'
          '${origin.dy.toStringAsFixed(2)}) '
          'basisX=(${xAxis.dx.toStringAsFixed(3)},'
          '${xAxis.dy.toStringAsFixed(3)}) '
          'basisY=(${yAxis.dx.toStringAsFixed(3)},'
          '${yAxis.dy.toStringAsFixed(3)})';
    } catch (_) {
      return 'geometry-unavailable';
    }
  }

  String _ancestorSnapshot() {
    final entries = <String>[];
    RenderObject? ancestor = parent;
    var depth = 0;
    while (ancestor != null && depth < 14) {
      final state = <String>[];
      if (ancestor is RenderOpacity) {
        state.add('opacity=${ancestor.opacity.toStringAsFixed(3)}');
      }
      if (ancestor is RenderOffstage) {
        state.add('offstage=${ancestor.offstage}');
      }
      if (ancestor is RenderClipRect) {
        state.add('clip=${ancestor.clipBehavior}');
      } else if (ancestor is RenderClipRRect) {
        state.add('clip=${ancestor.clipBehavior}');
      } else if (ancestor is RenderClipOval) {
        state.add('clip=${ancestor.clipBehavior}');
      }
      if (ancestor is RenderIgnorePointer) {
        state.add('ignoring=${ancestor.ignoring}');
      }
      if (ancestor is RenderAbsorbPointer) {
        state.add('absorbing=${ancestor.absorbing}');
      }
      final geometry = ancestor is RenderBox
          ? _renderBoxGeometry(ancestor)
          : 'non-box';
      entries.add(
        '${ancestor.runtimeType}($geometry'
        '${state.isEmpty ? '' : ',${state.join(',')}'} )',
      );
      ancestor = ancestor.parent;
      depth++;
    }
    return entries.join(' <- ');
  }

  String _globalBounds() {
    try {
      final origin = localToGlobal(Offset.zero);
      return 'x=${origin.dx.toStringAsFixed(1)},y=${origin.dy.toStringAsFixed(1)},'
          'w=${size.width.toStringAsFixed(1)},h=${size.height.toStringAsFixed(1)}';
    } catch (_) {
      return 'unavailable';
    }
  }

  String _frameStateSnapshot() {
    if (!attached || !hasSize) {
      return 'attached=$attached hasSize=$hasSize';
    }
    return 'phase=${SchedulerBinding.instance.schedulerPhase} '
        'hasScheduledFrame=${SchedulerBinding.instance.hasScheduledFrame} '
        'bounds={${_globalBounds()}} '
        'ancestors={${_ancestorSnapshot()}} '
        'boundary={${_repaintBoundarySnapshot()}}';
  }

  @override
  void performLayout() {
    super.performLayout();
    final ancestors = _ancestorSnapshot();
    final bounds = _globalBounds();
    final signature =
        '${size.width.toStringAsFixed(1)}x${size.height.toStringAsFixed(1)}'
        '|$bounds|$ancestors';
    if (_lastLayoutSignature != signature) {
      _lastLayoutSignature = signature;
      ImageLifecycleDiagnostics.renderProbeEvent(
        label,
        'render-layout '
        'size=${size.width.toStringAsFixed(1)}x'
        '${size.height.toStringAsFixed(1)} '
        'bounds={$bounds} ancestors={$ancestors}',
      );
    }
  }

  int _markNeedsPaintCount = 0;

  String _repaintBoundarySnapshot() {
    RenderObject? ancestor = parent;
    var depth = 0;
    while (ancestor != null && depth < 16) {
      if (ancestor is RenderRepaintBoundary) {
        final layer = ancestor.layer;
        return 'depth=$depth needsPaint=${ancestor.debugNeedsPaint} '
            'layer=${layer?.runtimeType ?? 'null'} '
            'layerId=${layer == null ? 'null' : identityHashCode(layer)} '
            'layerAttached=${layer?.attached ?? false}';
      }
      ancestor = ancestor.parent;
      depth++;
    }
    return 'none';
  }

  void _traceScheduledFrame(int sequence) {
    final scheduler = SchedulerBinding.instance;
    ImageLifecycleDiagnostics.renderProbeEvent(
      label,
      'frame-request-observed sequence=$sequence phase=${scheduler.schedulerPhase} '
      'hasScheduledFrame=${scheduler.hasScheduledFrame} '
      'boundary={${_repaintBoundarySnapshot()}}',
    );
    // addPostFrameCallback is observational: unlike scheduleFrameCallback,
    // it does not request a new frame. It runs only if a frame occurs.
    scheduler.addPostFrameCallback((_) {
      ImageLifecycleDiagnostics.renderProbeEvent(
        label,
        'next-frame-post sequence=$sequence '
        'phase=${scheduler.schedulerPhase} '
        'hasScheduledFrame=${scheduler.hasScheduledFrame} '
        'boundary={${_repaintBoundarySnapshot()}}',
      );
    });
  }

  @override
  void markNeedsPaint() {
    super.markNeedsPaint();
    _markNeedsPaintCount++;
    ImageLifecycleDiagnostics.renderProbeEvent(
      label,
      'render-mark-needs-paint count=$_markNeedsPaintCount attached=$attached '
      'phase=${SchedulerBinding.instance.schedulerPhase} '
      'hasScheduledFrame=${SchedulerBinding.instance.hasScheduledFrame} '
      'boundary={${_repaintBoundarySnapshot()}}',
    );
    _traceScheduledFrame(_markNeedsPaintCount);
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final startUs = ImageLifecycleDiagnostics.elapsedMicroseconds;
    final ancestors = _ancestorSnapshot();
    super.paint(context, offset);
    final endUs = ImageLifecycleDiagnostics.elapsedMicroseconds;
    _paintCount++;
    if (!_hasPainted ||
        ancestors != _lastPaintAncestors ||
        endUs - _lastPaintAtUs >= 250000) {
      ImageLifecycleDiagnostics.renderProbeEvent(
        label,
        'render-paint count=$_paintCount elapsedSincePreviousUs=${_hasPainted ? endUs - _lastPaintAtUs : -1} '
        'paintCallUs=${endUs - startUs} bounds={${_globalBounds()}} '
        'ancestors={$ancestors}',
      );
      _lastPaintAncestors = ancestors;
    }
    _hasPainted = true;
    _lastPaintAtUs = endUs;
  }

  @override
  void detach() {
    ImageLifecycleDiagnostics.unregisterFrameObserver(_frameObserverId);
    _frameObserverId = null;
    ImageLifecycleDiagnostics.renderProbeEvent(label, 'render-detached');
    super.detach();
  }

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    ImageLifecycleDiagnostics.renderProbeEvent(label, 'render-attached');
    _frameObserverId = ImageLifecycleDiagnostics.registerFrameObserver(
      _frameStateSnapshot,
    );
  }
}

/// Passive Navigator observer enabled only in image-lifecycle diagnostic builds.
class _ImageLifecycleRouteObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    ImageLifecycleDiagnostics.routeEvent('push', route, previousRoute);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    ImageLifecycleDiagnostics.routeEvent('pop', route, previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    ImageLifecycleDiagnostics.routeEvent('replace', newRoute, oldRoute);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);
    ImageLifecycleDiagnostics.routeEvent('remove', route, previousRoute);
  }
}
