import 'dart:ui' show FramePhase;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show debugPrintSynchronously;
import 'package:flutter/scheduler.dart';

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
  static int _imageEventSequence = 0;
  static int _homeReturnSequence = 0;
  static int _homeReturnTimingUntilMicroseconds = 0;
  static int _frameTimingSequence = 0;
  static String? _lastHomeLayoutSignature;
  static final Set<VoidCallback> _homeReturnListeners = <VoidCallback>{};

  static int get elapsedMicroseconds => _clock.elapsedMicroseconds;
  static int get homeReturnSequence => _homeReturnSequence;

  static void addHomeReturnListener(VoidCallback listener) {
    _homeReturnListeners.add(listener);
  }

  static void removeHomeReturnListener(VoidCallback listener) {
    _homeReturnListeners.remove(listener);
  }

  static void homeBuildComplete(int startedAtMicroseconds) {
    if (!routeSnapshotDiagnosticsEnabled) return;
    mark(
      'HOME_BUILD duration=${_clock.elapsedMicroseconds - startedAtMicroseconds}us '
      'cycle=$_homeReturnSequence',
    );
  }

  static void mark(String event) {
    if (!routeSnapshotDiagnosticsEnabled) return;
    debugPrint(
      '[RouteSnapshotProbe +${_clock.elapsedMicroseconds / 1000.0}ms] $event',
    );
  }

  /// Called by Image.frameBuilder. Records every callback invocation so
  /// repeated Home exposures can be correlated with route-return cycles.
  /// This is a frameBuilder callback trace, not proof of a newly decoded frame.
  static void imageFrame(
    BuildContext context,
    String source,
    int? frame,
    bool wasSynchronouslyLoaded,
  ) {
    if (!routeSnapshotDiagnosticsEnabled) return;
    final event = ++_imageEventSequence;
    final route = ModalRoute.of(context);
    final routeName = route?.settings.name ?? route?.runtimeType.toString() ?? 'none';
    final theme = Theme.of(context);
    final configuredBuilder = theme.pageTransitionsTheme.builders[theme.platform];
    final snapshot = route is TransitionRoute<dynamic>
        ? route!.allowSnapshotting.toString()
        : 'n/a';
    mark(
      'HOME_IMAGE_BUILDER event=$event source=$source '
      'frame=${frame ?? "waiting"} sync=$wasSynchronouslyLoaded '
      'route=$routeName routeType=${route?.runtimeType ?? "none"} '
      'cycle=$_homeReturnSequence '
      'routeSnapshot=$snapshot platform=${theme.platform} '
      'configuredTransition=${configuredBuilder?.runtimeType ?? "framework-fallback"}',
    );
    if (frame != null) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        mark(
          'HOME_IMAGE_POST_FRAME cycle=$_homeReturnSequence event=$event '
          'source=$source frame=$frame',
        );
      });
    }
  }

  static void homeLayout({
    required String branch,
    required double maxWidth,
    required double maxHeight,
    required double artworkHeight,
    required double gridHeight,
  }) {
    if (!routeSnapshotDiagnosticsEnabled) return;
    final signature = '$branch|${maxWidth.toStringAsFixed(2)}|'
        '${maxHeight.toStringAsFixed(2)}|cycle=$_homeReturnSequence';
    if (_lastHomeLayoutSignature == signature) return;
    final previous = _lastHomeLayoutSignature ?? 'none';
    _lastHomeLayoutSignature = signature;
    debugPrintSynchronously(
      '[RouteSnapshotProbe +${_clock.elapsedMicroseconds / 1000.0}ms] '
      'HOME_LAYOUT branch=$branch previous=$previous '
      'max_width=${maxWidth.toStringAsFixed(2)} '
      'max_height=${maxHeight.toStringAsFixed(2)} '
      'artwork_height=${artworkHeight.toStringAsFixed(2)} '
      'grid_height=${gridHeight.toStringAsFixed(2)} '
      'required_height=${(artworkHeight + gridHeight).toStringAsFixed(2)} '
      'cycle=$_homeReturnSequence',
    );
  }

  static void homeImageStateLifecycle({
    required String event,
    required int stateId,
    required String asset,
    required double width,
    required double height,
  }) {
    if (!routeSnapshotDiagnosticsEnabled) return;
    debugPrintSynchronously(
      '[RouteSnapshotProbe +${_clock.elapsedMicroseconds / 1000.0}ms] '
      'HOME_IMAGE_WIDGET_$event state=$stateId asset=$asset '
      'width=${width.toStringAsFixed(2)} height=${height.toStringAsFixed(2)} '
      'cycle=$_homeReturnSequence',
    );
  }

  static void imageStreamResolved({
    required String asset,
    required int streamId,
    required int bundleId,
    required String keyName,
    required double scale,
  }) {
    if (!routeSnapshotDiagnosticsEnabled) return;
    mark(
      'HOME_IMAGE_STREAM_RESOLVE asset=$asset stream=$streamId '
      'bundle=$bundleId key=$keyName scale=$scale cycle=$_homeReturnSequence',
    );
  }

  static void homeReturn(String route, String destination) {
    if (!routeSnapshotDiagnosticsEnabled) return;
    final cycle = ++_homeReturnSequence;
    _homeReturnTimingUntilMicroseconds =
        _clock.elapsedMicroseconds + const Duration(seconds: 1).inMicroseconds;
    mark('HOME_RETURN cycle=$cycle from=$route to=$destination');
    for (final listener in List<VoidCallback>.of(_homeReturnListeners)) {
      listener();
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
  Route<dynamic>? _gestureRoute;
  VoidCallback? _gestureAnimationListener;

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
    if (previousRoute != null && previousRoute.settings.name == '/') {
      RouteSnapshottingDiagnostics.homeReturn(
        _routeLabel(route),
        _routeLabel(previousRoute),
      );
    }
    _routesPopping.add(route);
    _watch(route);
    if (previousRoute != null) _watch(previousRoute);
    super.didPop(route, previousRoute);
  }

  @override
  void didStartUserGesture(
    Route<dynamic> route,
    Route<dynamic>? previousRoute,
  ) {
    _gestureRoute = route;
    mark(
      'PREDICTIVE_BACK_START route=${_routeLabel(route)} '
      'to=${_routeLabel(previousRoute)}',
    );
    if (route is TransitionRoute<dynamic> && route.animation != null) {
      final animation = route.animation!;
      void listener() {
        mark(
          'PREDICTIVE_BACK_PROGRESS route=${_routeLabel(route)} '
          'value=${animation.value.toStringAsFixed(4)} '
          'status=${animation.status}',
        );
      }
      _gestureAnimationListener = listener;
      animation.addListener(listener);
      listener();
    }
    super.didStartUserGesture(route, previousRoute);
  }

  @override
  void didStopUserGesture() {
    final route = _gestureRoute;
    final listener = _gestureAnimationListener;
    if (route is TransitionRoute<dynamic> && listener != null) {
      route.animation?.removeListener(listener);
    }
    mark('PREDICTIVE_BACK_STOP route=${_routeLabel(route)}');
    _gestureRoute = null;
    _gestureAnimationListener = null;
    super.didStopUserGesture();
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
    final inHomeReturnWindow =
        RouteSnapshottingDiagnostics.elapsedMicroseconds <=
        RouteSnapshottingDiagnostics._homeReturnTimingUntilMicroseconds;
    if (_transitioningRoutes.isEmpty && !inHomeReturnWindow) return;
    for (final timing in timings) {
      if (_transitioningRoutes.isNotEmpty) {
        mark(
          'TRANSITION_FRAME build=${timing.buildDuration.inMicroseconds}us '
          'raster=${timing.rasterDuration.inMicroseconds}us '
          'total=${timing.totalSpan.inMicroseconds}us '
          'vsync_overhead=${timing.vsyncOverhead.inMicroseconds}us',
        );
      }
      if (inHomeReturnWindow) {
        final sequence = ++RouteSnapshottingDiagnostics._frameTimingSequence;
        mark(
          'HOME_RETURN_FRAME_TIMING cycle=${RouteSnapshottingDiagnostics.homeReturnSequence} '
          'event=$sequence '
          'build_start=${timing.timestampInMicroseconds(FramePhase.buildStart)}us '
          'build_finish=${timing.timestampInMicroseconds(FramePhase.buildFinish)}us '
          'raster_start=${timing.timestampInMicroseconds(FramePhase.rasterStart)}us '
          'raster_finish=${timing.timestampInMicroseconds(FramePhase.rasterFinish)}us '
          'build=${timing.buildDuration.inMicroseconds}us '
          'raster=${timing.rasterDuration.inMicroseconds}us '
          'total=${timing.totalSpan.inMicroseconds}us',
        );
      }
    }
  }
}
