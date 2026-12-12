// TEMPORARY DIAGNOSTIC — remove after Round 4/5 root-cause confirmation.
// Exercises the real production editor route and compatibility bridge in both
// theme modes, then records inherited and final icon colors for the three
// reported controls. This test does not modify production behavior.

import 'package:flutter/material.dart' as flutter;
import 'package:flutter/src/material/constants.dart' as flutter_constants;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as material;
import 'package:material_ui/src/constants.dart' as material_constants;
import 'package:professional_exam_editor/app/app_theme.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void _noop() {}

void main() {
  Future<void> openQuestionEditor(
    WidgetTester tester, {
    required material.ThemeMode mode,
  }) async {
    final document = ExamDocument(
      id: 'dark-mode-icon-diagnostic',
      title: 'اختبار تشخيصي',
      subject: 'الرياضيات',
      createdAt: DateTime(2026, 12, 12),
    );

    await tester.pumpWidget(
      material.MaterialApp(
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: mode,
        builder: (context, child) =>
            // ignore: deprecated_member_use
            material.MaterialUiCompatibilityBridge(child: child!),
        home: ExamEditorPage(document: document),
      ),
    );
    await tester.pumpAndSettle();

    // Follow the same production navigation used to create a new question.
    await tester.tap(find.text('إدارة الأسئلة'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('إضافة سؤال'));
    await tester.pumpAndSettle();

    expect(find.byTooltip('قوالب ونماذج الأسئلة'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) => widget is material.Icon && widget.icon == material.Icons.remove,
      ),
      findsOneWidget,
    );
    expect(
      find.byWidgetPredicate(
        (widget) => widget is material.Icon && widget.icon == material.Icons.add,
      ),
      findsOneWidget,
    );
    expect(
      find.byWidgetPredicate(
        (widget) => widget is material.Icon && widget.icon == material.Icons.playlist_add,
      ),
      findsOneWidget,
    );
  }

  void recordIcon(
    WidgetTester tester, {
    required String label,
    required material.IconData iconData,
  }) {
    final iconFinder = find.byWidgetPredicate(
      (widget) => widget is material.Icon && widget.icon == iconData,
    );
    final iconElement = tester.element(iconFinder);
    final buttonFinder = find.ancestor(
      of: iconFinder,
      matching: find.byType(material.IconButton),
    ).first;
    final buttonContext = tester.element(buttonFinder);
    final modernTheme = material.Theme.of(buttonContext);
    final inheritedIconTheme = material.IconTheme.of(buttonContext);
    final finalIconTheme = material.IconTheme.of(iconElement);
    final buttonTheme = material.IconButtonTheme.of(buttonContext);
    final resolvedForeground = buttonTheme.style?.foregroundColor?.resolve(
      const <material.WidgetState>{},
    );

    // ignore: avoid_print
    print(
      'ICON_DIAGNOSTIC '
      'label=$label '
      'brightness=${material.Theme.brightnessOf(buttonContext)} '
      'useMaterial3=${modernTheme.useMaterial3} '
      'onSurfaceVariant=${modernTheme.colorScheme.onSurfaceVariant} '
      'inheritedIconThemeColor=${inheritedIconTheme.color} '
      'inheritedIsConstWhite=${identical(inheritedIconTheme.color, const material.Color(0xFFFFFFFF))} '
      'inheritedIsConstDark=${identical(inheritedIconTheme.color, const material.Color(0xDD000000))} '
      'inheritedIsPackageDefaultLight=${identical(inheritedIconTheme.color, material_constants.kDefaultIconLightColor)} '
      'inheritedIsPackageDefaultDark=${identical(inheritedIconTheme.color, material_constants.kDefaultIconDarkColor)} '
      'iconButtonThemeStyle=$buttonTheme '
      'themeForeground=$resolvedForeground '
      'finalIconColor=${finalIconTheme.color} '
      'finalIconOpacity=${finalIconTheme.opacity}',
    );

    expect(finalIconTheme.color, isNotNull, reason: '$label must resolve a foreground color');
  }

  testWidgets(
    'compare Flutter and material_ui IconButton under the same dark compatibility bridge',
    (tester) async {
      await tester.pumpWidget(
        material.MaterialApp(
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: material.ThemeMode.dark,
          builder: (context, child) =>
              // ignore: deprecated_member_use
              material.MaterialUiCompatibilityBridge(child: child!),
          home: const flutter.Scaffold(
            body: flutter.Row(
              children: [
                flutter.IconButton(
                  tooltip: 'flutter-icon-button',
                  onPressed: _noop,
                  icon: flutter.Icon(flutter.Icons.add),
                ),
                material.IconButton(
                  tooltip: 'material-ui-icon-button',
                  onPressed: _noop,
                  icon: material.Icon(material.Icons.add),
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final flutterButton = find.byTooltip('flutter-icon-button');
      final packageButton = find.byTooltip('material-ui-icon-button');
      expect(flutterButton, findsOneWidget);
      expect(packageButton, findsOneWidget);

      final flutterContext = tester.element(flutterButton);
      final packageContext = tester.element(packageButton);
      final flutterIconFinder = find.descendant(
        of: flutterButton,
        matching: find.byType(flutter.Icon),
      );
      final packageIconFinder = find.descendant(
        of: packageButton,
        matching: find.byType(material.Icon),
      );
      final flutterIconContext = tester.element(flutterIconFinder);
      final packageIconContext = tester.element(packageIconFinder);

      final inherited = flutter.IconTheme.of(flutterContext).color;
      final flutterFinal = flutter.IconTheme.of(flutterIconContext);
      final packageFinal = material.IconTheme.of(packageIconContext);

      // ignore: avoid_print
      print(
        'ICON_BUTTON_DIFFERENTIAL '
        'brightness=${flutter.Theme.brightnessOf(flutterContext)} '
        'inheritedColor=$inherited '
        'inheritedIsFlutterDefaultDark=${identical(inherited, flutter_constants.kDefaultIconLightColor)} '
        'flutterFinalColor=${flutterFinal.color} '
        'flutterFinalOpacity=${flutterFinal.opacity} '
        'materialUiFinalColor=${packageFinal.color} '
        'materialUiFinalOpacity=${packageFinal.opacity}',
      );

      expect(
        identical(inherited, flutter_constants.kDefaultIconLightColor),
        isTrue,
        reason: 'The legacy Flutter Theme should provide its own dark default icon color identity.',
      );
      expect(flutterFinal.color, isNot(packageFinal.color));
      expect(tester.takeException(), isNull);
    },
  );

  for (final mode in <material.ThemeMode>[
    material.ThemeMode.light,
    material.ThemeMode.dark,
  ]) {
    testWidgets('diagnose reported icon colors in ${mode.name} mode', (tester) async {
      await openQuestionEditor(tester, mode: mode);

      recordIcon(
        tester,
        label: 'font-size-decrement',
        iconData: material.Icons.remove,
      );
      recordIcon(
        tester,
        label: 'font-size-increment',
        iconData: material.Icons.add,
      );
      recordIcon(
        tester,
        label: 'question-template-picker',
        iconData: material.Icons.playlist_add,
      );

      expect(tester.takeException(), isNull);
    });
  }
}
