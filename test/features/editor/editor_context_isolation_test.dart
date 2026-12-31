// ignore: deprecated_member_use
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/app/app_theme.dart';
import 'package:professional_exam_editor/features/editor/widgets/matching_editor_page.dart';
import 'package:professional_exam_editor/features/editor/widgets/table_editor_page.dart';
import 'package:professional_exam_editor/models/exam_table_data.dart';
import 'package:professional_exam_editor/models/matching_question_data.dart';

Future<void> _enterCell(WidgetTester tester, String id, String text) async {
  final field = find.byKey(ValueKey('matching-page-$id'));
  if (field.evaluate().isEmpty) {
    final cell = find.byKey(ValueKey('matching-page-cell-$id'));
    await tester.ensureVisible(cell);
    await tester.pumpAndSettle();
    await tester.tap(cell);
    await tester.pumpAndSettle();
  }
  await tester.enterText(field, text);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'isolates tools, direction, errors, and dirty state across Table and Matching editors',
    (tester) async {
      ExamTableData? tableResult;
      MatchingQuestionData? matchingResult;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: Builder(
            builder: (context) => Scaffold(
              body: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      tableResult = await openTableEditorPage(context);
                    },
                    child: const Text('فتح الجدول'),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      matchingResult = await openMatchingEditorPage(
                        context,
                        isEnglish: true,
                      );
                    },
                    child: const Text('فتح صِل'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      // 1) Edit TableEditorPage to 3 columns, LTR, custom cell text, then save.
      await tester.tap(find.text('فتح الجدول'));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('table-page-add-column')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('matching-page-cell-header-a')),
        findsNothing,
      );
      await tester.tap(find.byKey(const ValueKey('table-page-add-column')));
      await tester.tap(find.text('يسار → يمين'));
      await tester.pump();
      await tester.enterText(
        find.byKey(const ValueKey('table-page-cell-0-2')),
        'خلية-جدول',
      );
      await tester.tap(find.byTooltip('حفظ'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('حفظ'));
      await tester.pumpAndSettle();
      expect(tableResult, isNotNull);
      expect(tableResult!.columns, 3);
      expect(tableResult!.textDirection, 'ltr');

      // 2) Open English MatchingEditorPage: fresh matching context, no table leak.
      await tester.tap(find.text('فتح صِل'));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('matching-page-cell-header-a')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('table-page-add-column')), findsNothing);
      expect(find.text('خلية-جدول'), findsNothing);

      // Trigger validation error in MatchingEditorPage, then fill and save.
      await tester.tap(find.byTooltip('حفظ'));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.error_outline), findsOneWidget);

      await _enterCell(tester, 'item-a-0', 'term-a');
      await _enterCell(tester, 'item-b-0', 'term-b');
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('حفظ'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('حفظ'));
      await tester.pumpAndSettle();
      expect(matchingResult, isNotNull);
      expect(matchingResult!.itemsA, ['term-a']);

      // 3) Re-open TableEditorPage fresh: no LTR, no matching error, no dirty flag.
      await tester.tap(find.text('فتح الجدول'));
      await tester.pumpAndSettle();
      expect(find.text('الأعمدة: 2'), findsOneWidget);
      expect(find.byIcon(Icons.error_outline), findsNothing);
      expect(find.text('term-a'), findsNothing);
      expect(
        Directionality.of(
          tester.element(find.byKey(const ValueKey('table-page-cell-0-0'))),
        ),
        TextDirection.rtl,
      );

      // Modify then discard TableEditorPage so dirty state must not leak.
      await tester.enterText(
        find.byKey(const ValueKey('table-page-cell-0-0')),
        'غير محفوظ',
      );
      await tester.pump();
      await tester.tap(find.byTooltip('إلغاء'));
      await tester.pumpAndSettle();
      expect(find.text('تأكيد الإلغاء'), findsOneWidget);
      await tester.tap(find.text('إلغاء التعديلات'));
      await tester.pumpAndSettle();

      // Re-open MatchingEditorPage: must be clean (close immediately without dialog).
      await tester.tap(find.text('فتح صِل'));
      await tester.pumpAndSettle();
      expect(find.text('غير محفوظ'), findsNothing);
      await tester.tap(find.byTooltip('إلغاء'));
      await tester.pumpAndSettle();
      expect(find.text('تأكيد الإلغاء'), findsNothing);
      expect(find.text('فتح صِل'), findsOneWidget);
    },
  );
}
