import 'dart:developer' as developer;

import 'package:flutter/widgets.dart';

/// Temporary, opt-in tracing for the delayed static exam-template image.
///
/// Enable only in a diagnostic build with:
/// --dart-define=PURPLE_TEMPLATE_TRACE=true
/// This class observes events; it does not alter image caching or scheduling.
abstract final class PurpleTemplateDiagnostics {
  static const bool enabled =
      bool.fromEnvironment('PURPLE_TEMPLATE_TRACE', defaultValue: false);

  static final Stopwatch _clock = Stopwatch()..start();
  static final Set<String> _onceKeys = <String>{};
  static AppLifecycleListener? _lifecycleListener;

  static String get _elapsed => '+${_clock.elapsedMicroseconds}us';

  static void log(String event, {String details = ''}) {
    if (!enabled) return;
    developer.log(
      '[PURPLE_TRACE $_elapsed] $event${details.isEmpty ? '' : ' | $details'}',
      name: 'PurpleTemplateDiagnostics',
    );
  }

  static void logOnce(String key, String event, {String details = ''}) {
    if (!enabled || !_onceKeys.add(key)) return;
    log(event, details: details);
  }

  static void installLifecycleObserver() {
    if (!enabled || _lifecycleListener != null) return;
    log('diagnostics.started');
    _lifecycleListener = AppLifecycleListener(
      onStateChange: (state) =>
          log('app.lifecycle', details: 'state=${state.name}'),
    );
  }
}

/// Records Navigator route transitions without changing navigation behavior.
class PurpleTemplateRouteObserver extends NavigatorObserver {
  String _routeLabel(Route<dynamic>? route) {
    if (route == null) return 'null';
    final name = route.settings.name;
    return '${route.runtimeType}(name=${name ?? 'unnamed'})';
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    PurpleTemplateDiagnostics.log(
      'route.didPush',
      details: 'route=${_routeLabel(route)} previous=${_routeLabel(previousRoute)}',
    );
    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    PurpleTemplateDiagnostics.log(
      'route.didPop',
      details: 'route=${_routeLabel(route)} previous=${_routeLabel(previousRoute)}',
    );
    super.didPop(route, previousRoute);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    PurpleTemplateDiagnostics.log(
      'route.didRemove',
      details: 'route=${_routeLabel(route)} previous=${_routeLabel(previousRoute)}',
    );
    super.didRemove(route, previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    PurpleTemplateDiagnostics.log(
      'route.didReplace',
      details: 'new=${_routeLabel(newRoute)} old=${_routeLabel(oldRoute)}',
    );
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
  }
}
