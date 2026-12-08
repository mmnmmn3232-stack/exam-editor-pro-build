// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/app/exam_editor_app.dart';

void main() {
  testWidgets(
    'settings opens above the original bottom bar and returns to home',
    (tester) async {
      tester.view.physicalSize = const Size(412, 915);
      tester.view.devicePixelRatio = 1;

      await tester.pumpWidget(const ExamEditorApp());
      await tester.pumpAndSettle();

      final originalBar = find.byKey(
        const ValueKey('noon-home-empty-bottom-bar'),
      );
      expect(originalBar, findsOneWidget);
      expect(find.byKey(const ValueKey('noon-home-brand-phrase')), findsOneWidget);

      await tester.tap(find.text('الإعدادات'));
      await tester.pumpAndSettle();

      expect(originalBar, findsOneWidget);
      expect(find.byKey(const ValueKey('settings-empty-page')), findsOneWidget);
      expect(find.byKey(const ValueKey('noon-home-brand-phrase')), findsNothing);
      expect(
        find.byKey(
          const ValueKey('noon-home-brand-phrase'),
          skipOffstage: false,
        ),
        findsOneWidget,
        reason: 'The home subtree must stay mounted while settings is visible.',
      );
      expect(find.text('الإعدادات'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('الرئيسية'));
      await tester.pumpAndSettle();

      expect(originalBar, findsOneWidget);
      expect(find.byKey(const ValueKey('settings-empty-page')), findsNothing);
      expect(find.byKey(const ValueKey('noon-home-brand-phrase')), findsOneWidget);
      expect(tester.takeException(), isNull);

      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    },
  );

  testWidgets('Android back returns from empty settings to home', (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;

    await tester.pumpWidget(const ExamEditorApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('الإعدادات'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('settings-empty-page')), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('settings-empty-page')), findsNothing);
    expect(find.byKey(const ValueKey('noon-home-brand-phrase')), findsOneWidget);
    expect(
      find.byKey(const ValueKey('noon-home-empty-bottom-bar')),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}
