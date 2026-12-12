// TEMPORARY DIAGNOSTIC — remove after Round 4/5 root-cause confirmation.
// Exercises the real production editor route and compatibility bridge in both
// theme modes, then records inherited and final icon colors for the three
// reported controls. This test does not modify production behavior.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as material;
import 'package:material_ui/src/constants.dart' as material_constants;
import 'package:professional_exam_editor/app/app_theme.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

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
      'inheritedIsPackageDefaultLight=${identical(inheritedIconTheme.color, material_constants.kDefaultIconLightColor)} '\n      'inheritedIsPackageDefaultDark=${identical(inheritedIconTheme.color, material_constants.kDefaultIconDarkColor)} '\n      'iconButtonThemeStyle=$buttonTheme '
      'themeForeground=$resolvedForeground '
      'finalIconColor=${finalIconTheme.color} '
      'finalIconOpacity=${finalIconTheme.opacity}',
    );

    expect(finalIconTheme.color, isNotNull, reason: '$label must resolve a foreground color');
  }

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
