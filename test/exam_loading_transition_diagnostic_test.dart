// ignore_for_file: deprecated_member_use

import 'dart:async';

import 'package:flutter/material.dart' as legacy;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as modern;

void main() {
  testWidgets(
    'loading indicator and route transition: legacy baseline vs modern app with bridge',
    (tester) async {
      final baseline = await _runScenario(
        tester,
        appKind: _AppKind.legacy,
        routeKind: _RouteKind.legacy,
        useBridge: false,
      );

      await tester.pumpWidget(const legacy.SizedBox.shrink());

      final modernApp = await _runScenario(
        tester,
        appKind: _AppKind.modern,
        routeKind: _RouteKind.modern,
        useBridge: true,
      );

      await tester.pumpWidget(const legacy.SizedBox.shrink());

      final modernAppLegacyRoute = await _runScenario(
        tester,
        appKind: _AppKind.modern,
        routeKind: _RouteKind.legacy,
        useBridge: true,
      );

      expect(
        modernApp.transitionDuration,
        baseline.transitionDuration,
        reason: 'Compare the route transition duration across library versions.',
      );
      expect(
        modernAppLegacyRoute.transitionDuration,
        baseline.transitionDuration,
        reason: 'Isolate the route implementation from the app implementation.',
      );

      expect(
        modernApp.animationAt100ms,
        closeTo(baseline.animationAt100ms, 0.08),
        reason: 'The route animation should be sampled at the same elapsed time.',
      );
      expect(
        modernAppLegacyRoute.animationAt100ms,
        closeTo(baseline.animationAt100ms, 0.08),
      );

      expect(baseline.loadingVisibleBeforeCompletion, isTrue);
      expect(modernApp.loadingVisibleBeforeCompletion, isTrue);
      expect(modernAppLegacyRoute.loadingVisibleBeforeCompletion, isTrue);
      expect(baseline.loadingVisibleAfterCompletion, isFalse);
      expect(modernApp.loadingVisibleAfterCompletion, isFalse);
      expect(modernAppLegacyRoute.loadingVisibleAfterCompletion, isFalse);
    },
  );

  testWidgets(
    'compatibility bridge keeps legacy indicator theme defaults explicit',
    (tester) async {
      legacy.ThemeData? observedLegacyTheme;

      await tester.pumpWidget(
        modern.MaterialApp(
          theme: modern.ThemeData(
            colorScheme: const modern.ColorScheme.light(
              primary: legacy.Color(0xFF345678),
            ),
          ),
          builder: (context, child) =>
              modern.MaterialUiCompatibilityBridge(child: child!),
          home: legacy.Builder(
            builder: (context) {
              observedLegacyTheme = legacy.Theme.of(context);
              return const legacy.Scaffold(
                body: legacy.CircularProgressIndicator(),
              );
            },
          ),
        ),
      );

      expect(observedLegacyTheme, isNotNull);
      expect(
        observedLegacyTheme!.progressIndicatorTheme,
        legacy.ThemeData().progressIndicatorTheme,
        reason: 'The bridge currently leaves this legacy theme field at its default.',
      );
      expect(
        observedLegacyTheme!.pageTransitionsTheme,
        legacy.ThemeData().pageTransitionsTheme,
        reason: 'The bridge currently leaves this legacy theme field at its default.',
      );
      expect(observedLegacyTheme!.useMaterial3, legacy.ThemeData().useMaterial3);
      expect(find.byType(legacy.CircularProgressIndicator), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}

enum _AppKind { legacy, modern }
enum _RouteKind { legacy, modern }

class _ScenarioResult {
  const _ScenarioResult({
    required this.transitionDuration,
    required this.animationAt100ms,
    required this.loadingVisibleBeforeCompletion,
    required this.loadingVisibleAfterCompletion,
  });

  final Duration transitionDuration;
  final double animationAt100ms;
  final bool loadingVisibleBeforeCompletion;
  final bool loadingVisibleAfterCompletion;
}

Future<_ScenarioResult> _runScenario(
  WidgetTester tester, {
  required _AppKind appKind,
  required _RouteKind routeKind,
  required bool useBridge,
}) async {
  final loadingCompleter = Completer<void>();
  legacy.PageRoute<void>? pushedRoute;

  final home = legacy.Builder(
    builder: (context) => legacy.Scaffold(
      body: legacy.Center(
        child: legacy.TextButton(
          onPressed: () {
            final route = routeKind == _RouteKind.legacy
                ? legacy.MaterialPageRoute<void>(
                    builder: (_) => _LoadingProbePage(
                      completion: loadingCompleter.future,
                    ),
                  )
                : modern.MaterialPageRoute<void>(
                    builder: (_) => _LoadingProbePage(
                      completion: loadingCompleter.future,
                    ),
                  );
            pushedRoute = route;
            legacy.Navigator.of(context).push(route);
          },
          child: const legacy.Text('Open loading probe'),
        ),
      ),
    ),
  );

  if (appKind == _AppKind.legacy) {
    await tester.pumpWidget(
      legacy.MaterialApp(
        theme: legacy.ThemeData(platform: legacy.TargetPlatform.android),
        home: home,
      ),
    );
  } else {
    await tester.pumpWidget(
      modern.MaterialApp(
        theme: modern.ThemeData(platform: modern.TargetPlatform.android),
        builder: (context, child) => useBridge
            ? modern.MaterialUiCompatibilityBridge(child: child!)
            : child!,
        home: home,
      ),
    );
  }

  await tester.tap(find.text('Open loading probe'));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 100));

  final route = pushedRoute;
  expect(route, isNotNull);
  final animation = route!.animation;
  expect(animation, isNotNull);

  final animationAt100ms = animation!.value;
  final transitionDuration = route.transitionDuration;
  final loadingVisibleBeforeCompletion =
      find.byType(legacy.CircularProgressIndicator).evaluate().isNotEmpty;

  loadingCompleter.complete();
  await tester.pump();
  await tester.pumpAndSettle();

  final loadingVisibleAfterCompletion =
      find.byType(legacy.CircularProgressIndicator).evaluate().isNotEmpty;

  expect(tester.takeException(), isNull);

  return _ScenarioResult(
    transitionDuration: transitionDuration,
    animationAt100ms: animationAt100ms,
    loadingVisibleBeforeCompletion: loadingVisibleBeforeCompletion,
    loadingVisibleAfterCompletion: loadingVisibleAfterCompletion,
  );
}

class _LoadingProbePage extends legacy.StatelessWidget {
  const _LoadingProbePage({required this.completion});

  final Future<void> completion;

  @override
  legacy.Widget build(legacy.BuildContext context) {
    return legacy.Scaffold(
      body: legacy.Center(
        child: legacy.FutureBuilder<void>(
          future: completion,
          builder: (context, snapshot) {
            if (snapshot.connectionState != legacy.ConnectionState.done) {
              return const legacy.CircularProgressIndicator();
            }
            return const legacy.Text('Loading complete');
          },
        ),
      ),
    );
  }
}
