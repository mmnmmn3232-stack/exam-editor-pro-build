import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// Opt-in diagnostics for the Route Snapshotting investigation.
///
/// Enable with:
///   --dart-define=ROUTE_SNAPSHOT_DIAGNOSTICS=true
///
/// Disabled by default; this must not alter normal application behavior.
const bool routeSnapshotDiagnosticsEnabled =
    bool.fromEnvironment('ROUTE_SNAPSHOT_DIAGNOSTICS', defaultValue: false);

class RouteSnapshottingDiagnostics {
  RouteSnapshottingDiagnostics._();

  static final Stopwatch _clock = Stopwatch()..start();
  static final Set<String> _firstImageFrames = <String>{};

  static void mark(String event) {
    if (!routeSnapshotDiagnosticsEnabled) return;
    debugPrint(
      '[RouteSnapshotProbe +${_clock.elapsedMicroseconds / 1000.0}ms] $event',
    );
  }

  /// Called by Image.frameBuilder. Logs the first rendered frame per source
  /// label in this process; it does not resolve providers or trigger decoding.
  static void imageFrame(String source, int? frame, bool wasSynchronouslyLoaded) {
    if (!routeSnapshotDiagnosticsEnabled || frame == null) return;
    if (_firstImageFrames.add(source)) {
      mark(
        'IMAGE_FIRST_FRAME source=$source frame=$frame '
        'sync=$wasSynchronouslyLoaded',
      );
    }
  }
}

/// Observes route lifecycle and frame timings only while route transitions run.
class RouteSnapshottingObserver extends NavigatorObserver
    with WidgetsBindingObserver {
  RouteSnapshottingObserver() {
    WidgetsBinding.instance.addObserver(this);
    SchedulerBinding.instance.addTimingsCallback(_onFrameTimings);
    mark('OBSERVER_ATTACHED');
  }

  final Set<Route<dynamic>> _transitioningRoutes = <Route<dynamic>>{};
  final Set<Route<dynamic>> _routesPopping = <Route<dynamic>>{};
  final Map<Route<dynamic>, AnimationStatusListener> _listeners =
      <Route<dynamic>, AnimationStatusListener>{};

  static void mark(String event) => RouteSnapshottingDiagnostics.mark(event);

  String _routeLabel(Route<dynamic>? route) {
    if (route == null) return 'none';
    final name = route.settings.name;
    final snapshot = route is TransitionRoute<dynamic>
        ? route.allowSnapshotting
        : 'n/a';
    return '${name ?? route.runtimeType}#${identityHashCode(route)}'
        '(snapshot=$snapshot)';
  }

  void _watch(Route<dynamic> route) {
    if (route is! TransitionRoute<dynamic>) return;
    final animation = route.animation;
    if (animation == null || _listeners.containsKey(route)) return;

    late final AnimationStatusListener listener;
    listener = (status) {
      if (status == AnimationStatus.forward ||
          status == AnimationStatus.reverse) {
        _transitioningRoutes.add(route);
      } else {
        _transitioningRoutes.remove(route);
      }
      mark('ROUTE_ANIMATION route=${_routeLabel(route)} status=$status');
      if (status == AnimationStatus.dismissed && _routesPopping.remove(route)) {
        _unwatch(route);
      }
    };
    _listeners[route] = listener;
    animation.addStatusListener(listener);
    listener(animation.status);
  }

  void _unwatch(Route<dynamic> route) {
    final listener = _listeners.remove(route);
    if (listener != null && route is TransitionRoute<dynamic>) {
      route.animation?.removeStatusListener(listener);
    }
    _transitioningRoutes.remove(route);
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    mark('ROUTE_PUSH route=${_routeLabel(route)} from=${_routeLabel(previousRoute)}');
    _watch(route);
    if (previousRoute != null) _watch(previousRoute);
    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    mark('ROUTE_POP route=${_routeLabel(route)} to=${_routeLabel(previousRoute)}');
    _routesPopping.add(route);
    _watch(route);
    if (previousRoute != null) _watch(previousRoute);
    super.didPop(route, previousRoute);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    mark('ROUTE_REMOVE route=${_routeLabel(route)}');
    _unwatch(route);
    super.didRemove(route, previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    mark('ROUTE_REPLACE old=${_routeLabel(oldRoute)} new=${_routeLabel(newRoute)}');
    if (oldRoute != null) _unwatch(oldRoute);
    if (newRoute != null) _watch(newRoute);
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    mark('APP_LIFECYCLE state=$state');
  }

  void _onFrameTimings(List<FrameTiming> timings) {
    if (_transitioningRoutes.isEmpty) return;
    for (final timing in timings) {
      mark(
        'TRANSITION_FRAME build=${timing.buildDuration.inMicroseconds}us '
        'raster=${timing.rasterDuration.inMicroseconds}us '
        'total=${timing.totalSpan.inMicroseconds}us '
        'vsync_overhead=${timing.vsyncOverhead.inMicroseconds}us',
      );
    }
  }
}
