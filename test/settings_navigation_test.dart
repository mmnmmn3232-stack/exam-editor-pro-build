// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:material_ui/material_ui.dart' as modern;
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/app/app_theme.dart';
import 'package:professional_exam_editor/app/exam_editor_app.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets(
    'settings opens above the original bottom bar and returns to home',
    (tester) async {
      tester.view.physicalSize = const Size(412, 915);
      tester.view.devicePixelRatio = 1;

      await tester.pumpWidget(const ExamEditorApp());
      await tester.pumpAndSettle();

      // ignore: deprecated_member_use
      expect(find.byType(modern.MaterialUiCompatibilityBridge), findsOneWidget);

      final originalBar = find.byKey(
        const ValueKey('noon-home-empty-bottom-bar'),
      );
      expect(originalBar, findsOneWidget);
      expect(find.byKey(const ValueKey('noon-home-brand-phrase')), findsOneWidget);

      await tester.tap(find.text('الإعدادات'));
      await tester.pumpAndSettle();

      expect(originalBar, findsOneWidget);
      final settingsPage = find.byKey(const ValueKey('settings-empty-page'));
      expect(settingsPage, findsOneWidget);
      expect(find.byKey(const ValueKey('noon-home-brand-phrase')), findsNothing);
      expect(
        find.byKey(
          const ValueKey('noon-home-brand-phrase'),
          skipOffstage: false,
        ),
        findsOneWidget,
        reason: 'The home subtree must stay mounted while settings is visible.',
      );
      expect(find.text('الإعدادات'), findsNWidgets(2));
      expect(find.text('المظهر والتخصيص'), findsOneWidget);
      expect(find.text('تلقائي'), findsOneWidget);
      expect(find.text('فاتح'), findsOneWidget);
      expect(find.text('داكن'), findsOneWidget);

      final settingsScroll = find.descendant(
        of: settingsPage,
        matching: find.byType(Scrollable),
      ).first;

      await tester.scrollUntilVisible(
        find.text('البيانات والنسخ الاحتياطي'),
        300,
        scrollable: settingsScroll,
      );
      await tester.pumpAndSettle();
      expect(find.text('البيانات والنسخ الاحتياطي'), findsOneWidget);
      expect(find.text('تصدير نسخة احتياطية'), findsOneWidget);
      expect(find.text('استيراد نسخة احتياطية'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('الدعم والمساعدة'),
        300,
        scrollable: settingsScroll,
      );
      await tester.pumpAndSettle();
      expect(find.text('الدعم والمساعدة'), findsOneWidget);
      expect(find.text('إرسال ملاحظة'), findsOneWidget);
      expect(find.text('إرسال شكوى'), findsOneWidget);
      expect(find.text('الإبلاغ عن مشكلة'), findsOneWidget);
      expect(find.text('طلب مساعدة'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('حول التطبيق'),
        300,
        scrollable: settingsScroll,
      );
      await tester.pumpAndSettle();
      expect(find.text('حول التطبيق'), findsOneWidget);
      expect(find.text('محرر الامتحانات'), findsOneWidget);
      expect(find.text('معلومات التطبيق'), findsOneWidget);
      expect(find.text('الإصدار'), findsOneWidget);
      expect(find.text('حقوق التطبيق'), findsOneWidget);

      expect(
        find.text('تقديم الملاحظات والشكاوى'),
        findsOneWidget,
        reason: 'The original bottom bar must remain unchanged.',
      );
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('الرئيسية'));
      await tester.pumpAndSettle();

      expect(originalBar, findsOneWidget);
      expect(settingsPage, findsNothing);
      expect(find.byKey(const ValueKey('noon-home-brand-phrase')), findsOneWidget);
      expect(tester.takeException(), isNull);

      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    },
  );


  testWidgets('theme changes in settings reach home and the exam route',
      (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;

    SharedPreferences.setMockInitialValues({});
    AppTheme.mode.value = modern.ThemeMode.light;

    await tester.pumpWidget(const ExamEditorApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('الإعدادات'));
    await tester.pumpAndSettle();

    final settingsPage = find.byKey(const ValueKey('settings-empty-page'));
    expect(
      modern.Theme.of(tester.element(settingsPage)).brightness,
      modern.Brightness.light,
    );

    await tester.tap(find.text('داكن').first);
    await tester.pumpAndSettle();

    expect(AppTheme.mode.value, modern.ThemeMode.dark);
    expect(
      modern.Theme.of(tester.element(settingsPage)).brightness,
      modern.Brightness.dark,
    );

    final homeBrand = find.byKey(
      const ValueKey('noon-home-brand-phrase'),
      skipOffstage: false,
    );
    expect(
      modern.Theme.of(tester.element(homeBrand)).brightness,
      modern.Brightness.dark,
    );

    await tester.tap(find.text('الرئيسية'));
    await tester.pumpAndSettle();

    final homeBrandOnScreen = find.byKey(
      const ValueKey('noon-home-brand-phrase'),
    );
    expect(homeBrandOnScreen, findsOneWidget);

    await Navigator.of(tester.element(homeBrandOnScreen)).push(
      MaterialPageRoute<void>(
        builder: (_) => const _LegacyThemeProbePage(),
      ),
    );
    await tester.pumpAndSettle();

    final legacyProbe = find.byKey(const ValueKey('legacy-theme-probe'));
    expect(legacyProbe, findsOneWidget);
    expect(
      Theme.of(tester.element(legacyProbe)).brightness,
      Brightness.dark,
    );
    expect(tester.takeException(), isNull);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  testWidgets(
    'compatibility bridge forwards the modern theme and localizations to legacy Material',
    (tester) async {
      await tester.pumpWidget(
        modern.MaterialApp(
          locale: const Locale('en', 'US'),
          theme: modern.ThemeData(
            colorScheme: const modern.ColorScheme.light(
              primary: Color(0xFF123456),
            ),
          ),
          localizationsDelegates: modern.GlobalMaterialLocalizations.delegates,
          builder: (context, child) {
            // ignore: deprecated_member_use
            return modern.MaterialUiCompatibilityBridge(child: child!);
          },
          home: Builder(
            builder: (context) {
              final receivesTheme =
                  Theme.of(context).colorScheme.primary == const Color(0xFF123456);
              final receivesLocalizations =
                  MaterialLocalizations.of(context).okButtonLabel == 'OK';
              return Text('$receivesTheme|$receivesLocalizations');
            },
          ),
        ),
      );

      expect(find.text('true|true'), findsOneWidget);
      expect(tester.takeException(), isNull);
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


class _LegacyThemeProbePage extends StatelessWidget {
  const _LegacyThemeProbePage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('legacy-theme-probe'),
      appBar: AppBar(title: const Text('Legacy theme probe')),
      body: Center(
        child: Text(
          Theme.of(context).brightness == Brightness.dark
              ? 'dark'
              : 'light',
        ),
      ),
    );
  }
}
