// Regression coverage for the three editor icons affected by the
// Flutter/material_ui IconTheme default-color identity mismatch.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as material;
import 'package:professional_exam_editor/app/app_theme.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
  Future<void> openQuestionEditor(
    WidgetTester tester, {
    required material.ThemeMode mode,
  }) async {
    final document = ExamDocument(
      id: 'dark-mode-icon-regression',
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
            // The production migration bridge is intentionally retained here
            // to reproduce the exact legacy-to-material_ui theme topology.
            // ignore: deprecated_member_use
            material.MaterialUiCompatibilityBridge(child: child!),
        home: ExamEditorPage(document: document),
      ),
    );
    await tester.pumpAndSettle();

    // Exercise the real editor navigation path used to create a question.
    await tester.tap(find.text('إدارة الأسئلة'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('إضافة سؤال'));
    await tester.pumpAndSettle();
  }

  void expectIconForeground(
    WidgetTester tester, {
    required String label,
    required material.IconData iconData,
  }) {
    final iconFinder = find.byWidgetPredicate(
      (widget) => widget is material.Icon && widget.icon == iconData,
    );
    expect(iconFinder, findsOneWidget, reason: '$label icon must be present');

    final buttonFinder = find.ancestor(
      of: iconFinder,
      matching: find.byType(material.IconButton),
    ).first;
    final buttonContext = tester.element(buttonFinder);
    final iconContext = tester.element(iconFinder);
    final expectedColor =
        material.Theme.of(buttonContext).colorScheme.onSurfaceVariant;
    final actualColor = material.IconTheme.of(iconContext).color;

    expect(
      actualColor,
      expectedColor,
      reason: '$label must use the active theme onSurfaceVariant foreground',
    );
    expect(
      material.IconTheme.of(iconContext).opacity,
      1.0,
      reason: '$label must not be hidden by inherited opacity',
    );
  }

  for (final mode in <material.ThemeMode>[
    material.ThemeMode.light,
    material.ThemeMode.dark,
  ]) {
    testWidgets(
      'editor action icons use onSurfaceVariant in ${mode.name} mode',
      (tester) async {
        await openQuestionEditor(tester, mode: mode);

        expectIconForeground(
          tester,
          label: 'font-size-decrement',
          iconData: material.Icons.remove,
        );
        expectIconForeground(
          tester,
          label: 'font-size-increment',
          iconData: material.Icons.add,
        );
        expectIconForeground(
          tester,
          label: 'question-template-picker',
          iconData: material.Icons.playlist_add,
        );

        expect(tester.takeException(), isNull);
      },
    );
  }
}
