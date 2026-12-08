// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:professional_exam_editor/app/app_theme.dart';
import 'package:professional_exam_editor/app/exam_editor_app.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('main navigation switches between home and settings without losing the bar', (tester) async {
    await AppTheme.load();
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;

    await tester.pumpWidget(const MaterialApp(home: MainNavigationShell()));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('main-navigation-bar')), findsOneWidget);
    expect(find.text('إضافة جديد'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('main-navigation-settings')));
    await tester.pumpAndSettle();

    expect(find.text('المظهر والتخصيص'), findsOneWidget);
    expect(find.text('البيانات والنسخ الاحتياطي'), findsOneWidget);
    expect(find.text('الدعم والمساعدة'), findsOneWidget);

    // The final settings section is below the initial viewport.
    await tester.drag(find.byType(ListView).last, const Offset(0, -700));
    await tester.pumpAndSettle();

    expect(find.text('حول التطبيق'), findsOneWidget);
    expect(find.byKey(const ValueKey('main-navigation-bar')), findsOneWidget);
    expect(find.text('تقديم الملاحظات والشكاوى'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('main-navigation-home')));
    await tester.pumpAndSettle();
    expect(find.text('إضافة جديد'), findsOneWidget);
    expect(find.byKey(const ValueKey('main-navigation-bar')), findsOneWidget);
    expect(tester.takeException(), isNull);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  testWidgets('theme selection applies immediately and persists the existing key', (tester) async {
    await AppTheme.load();
    await tester.pumpWidget(const MaterialApp(home: MainNavigationShell()));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('main-navigation-settings')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('theme-choice-dark')));
    await tester.pumpAndSettle();

    expect(AppTheme.mode.value, ThemeMode.dark);
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString('theme_mode'), 'dark');
    expect(tester.takeException(), isNull);
  });
}
