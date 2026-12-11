// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart' as legacy;
import 'package:flutter/rendering.dart' as rendering;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as modern;

void main() {
  testWidgets(
    'legacy and migrated route transitions render the same frame at 100ms',
    (tester) async {
      final legacyFrame = await _captureTransitionFrame(
        tester,
        modernApp: false,
        modernRoute: false,
      );

      await tester.pumpWidget(const legacy.SizedBox.shrink());

      final migratedFrame = await _captureTransitionFrame(
        tester,
        modernApp: true,
        modernRoute: true,
      );

      await tester.pumpWidget(const legacy.SizedBox.shrink());

      final migratedAppLegacyRouteFrame = await _captureTransitionFrame(
        tester,
        modernApp: true,
        modernRoute: false,
      );

      expect(migratedFrame, equals(legacyFrame));
      expect(migratedAppLegacyRouteFrame, equals(legacyFrame));
    },
  );
}

Future<Uint8List> _captureTransitionFrame(
  WidgetTester tester, {
  required bool modernApp,
  required bool modernRoute,
}) async {
  final completer = Completer<void>();
  final boundaryKey = legacy.GlobalKey();
  legacy.PageRoute<void>? pushedRoute;

  final home = legacy.Builder(
    builder: (context) => legacy.Scaffold(
      body: legacy.Center(
        child: legacy.TextButton(
          onPressed: () {
            final route = modernRoute
                ? modern.MaterialPageRoute<void>(
                    builder: (_) => _PendingPage(completion: completer.future),
                  )
                : legacy.MaterialPageRoute<void>(
                    builder: (_) => _PendingPage(completion: completer.future),
                  );
            pushedRoute = route;
            legacy.Navigator.of(context).push(route);
          },
          child: const legacy.Text('Open'),
        ),
      ),
    ),
  );

  if (modernApp) {
    await tester.pumpWidget(
      modern.MaterialApp(
        theme: _modernTheme,
        builder: (context, child) => modern.RepaintBoundary(
          key: boundaryKey,
          child: modern.MaterialUiCompatibilityBridge(child: child!),
        ),
        home: home,
      ),
    );
  } else {
    await tester.pumpWidget(
      legacy.MaterialApp(
        theme: _legacyTheme,
        builder: (context, child) => legacy.RepaintBoundary(
          key: boundaryKey,
          child: child!,
        ),
        home: home,
      ),
    );
  }

  await tester.tap(find.text('Open'));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 100));

  expect(pushedRoute, isNotNull);
  expect(pushedRoute!.animation, isNotNull);

  final boundary = tester.renderObject<rendering.RenderRepaintBoundary>(
    find.byKey(boundaryKey),
  );
  final image = await boundary.toImage(pixelRatio: 1);
  final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
  expect(data, isNotNull);
  final bytes = Uint8List.fromList(
    data!.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
  );
  image.dispose();

  completer.complete();
  await tester.pump();
  // Advance past the finite route transition explicitly. Do not use
  // pumpAndSettle here: an indeterminate progress indicator schedules frames
  // continuously and can make pumpAndSettle wait for its ten-minute timeout.
  await tester.pump(const Duration(milliseconds: 400));

  expect(find.text('Complete'), findsOneWidget);
  expect(find.byType(legacy.CircularProgressIndicator), findsNothing);
  expect(pushedRoute!.animation!.status, legacy.AnimationStatus.completed);
  expect(tester.takeException(), isNull);
  return bytes;
}

final legacy.ThemeData _legacyTheme = legacy.ThemeData(
  platform: legacy.TargetPlatform.android,
  useMaterial3: true,
  colorScheme: legacy.ColorScheme.fromSeed(
    seedColor: const legacy.Color(0xFF102B46),
  ),
  fontFamily: 'Arial',
  scaffoldBackgroundColor: const legacy.Color(0xFFFFF7EC),
  appBarTheme: const legacy.AppBarTheme(centerTitle: false),
);

final modern.ThemeData _modernTheme = modern.ThemeData(
  platform: modern.TargetPlatform.android,
  useMaterial3: true,
  colorScheme: modern.ColorScheme.fromSeed(
    seedColor: const legacy.Color(0xFF102B46),
  ),
  fontFamily: 'Arial',
  scaffoldBackgroundColor: const legacy.Color(0xFFFFF7EC),
  appBarTheme: const modern.AppBarTheme(centerTitle: false),
);

class _PendingPage extends legacy.StatelessWidget {
  const _PendingPage({required this.completion});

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
            return const legacy.Text('Complete');
          },
        ),
      ),
    );
  }
}
