// ignore: deprecated_member_use
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/app/app_theme.dart';
import 'package:professional_exam_editor/features/editor/widgets/matching_editor_page.dart';
import 'package:professional_exam_editor/features/editor/widgets/noon_content_editor_shell.dart';
import 'package:professional_exam_editor/features/editor/widgets/question_content_view.dart';
import 'package:professional_exam_editor/models/matching_question_data.dart';
import 'package:professional_exam_editor/models/question_payload.dart';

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
    'uses NoonContentEditorShell, edits headers/numbering/rows, and confirms save',
    (tester) async {
      MatchingQuestionData? result;
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () async {
                    result = await openMatchingEditorPage(context);
                  },
                  child: const Text('فتح'),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('فتح'));
      await tester.pumpAndSettle();

      expect(find.byType(NoonContentEditorShell), findsOneWidget);
      final scaffold = tester.widget<Scaffold>(find.byType(Scaffold).last);
      expect(scaffold.backgroundColor, const Color(0xFFF4F6FA));
      expect(find.text('إضافة سؤال صل'), findsOneWidget);

      // No question-editor or table-editor controls leak in.
      expect(find.byTooltip('عريض'), findsNothing);
      expect(find.byKey(const ValueKey('table-page-add-column')), findsNothing);
      expect(
        find.byKey(const ValueKey('table-page-header-row-switch')),
        findsNothing,
      );

      await _enterCell(tester, 'header-a', 'المفاهيم');
      await _enterCell(tester, 'header-b', 'التعريفات');
      await tester.tap(find.byKey(const ValueKey('matching-page-numbering-a')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('a، b، c').last);
      await tester.pumpAndSettle();

      await _enterCell(tester, 'item-a-0', 'الأول');
      await _enterCell(tester, 'item-b-0', 'واحد');

      // Use quick-add toolbar button for Column A, then remove added row.
      await tester.tap(find.byKey(const ValueKey('matching-page-quick-add-a')));
      await tester.pumpAndSettle();
      expect(find.text('العمود أ: 2'), findsOneWidget);
      await tester.ensureVisible(
        find.byKey(const ValueKey('matching-page-item-a-1')),
      );
      await _enterCell(tester, 'item-a-1', 'الثاني');
      final removeSecondItem = find.byKey(
        const ValueKey('matching-page-remove-a-1'),
      );
      await tester.ensureVisible(removeSecondItem);
      await tester.pumpAndSettle();
      await tester.tap(removeSecondItem);
      await tester.pumpAndSettle();
      expect(find.text('العمود أ: 1'), findsOneWidget);

      // Save triggers shell confirmation dialog.
      await tester.tap(find.byTooltip('حفظ'));
      await tester.pumpAndSettle();
      expect(find.text('تأكيد الحفظ'), findsOneWidget);
      expect(find.text('هل تريد حفظ التعديلات على سؤال صل؟'), findsOneWidget);
      await tester.tap(find.text('رجوع'));
      await tester.pumpAndSettle();
      expect(result, isNull);

      await tester.tap(find.byTooltip('حفظ'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('حفظ'));
      await tester.pumpAndSettle();

      expect(result, isNotNull);
      expect(result!.headerA, 'المفاهيم');
      expect(result!.headerB, 'التعريفات');
      expect(result!.itemsA, ['الأول']);
      expect(result!.itemsB, ['واحد']);
      expect(result!.numberingA, MatchingNumbering.latinLetter);
      expect(result!.numberingB, MatchingNumbering.arabicLetter);
    },
  );

  testWidgets(
    'shows validation error in shell banner without save dialog and keeps chrome RTL in English mode',
    (tester) async {
      MatchingQuestionData? result;
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () async {
                    result = await openMatchingEditorPage(
                      context,
                      isEnglish: true,
                    );
                  },
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      // Chrome remains RTL while body content is LTR.
      expect(
        Directionality.of(tester.element(find.text('إضافة سؤال صل'))),
        TextDirection.rtl,
      );
      expect(
        Directionality.of(tester.element(find.text('العمود أ: 1'))),
        TextDirection.rtl,
      );
      await tester.tap(find.byKey(const ValueKey('matching-page-cell-header-a')));
      await tester.pumpAndSettle();
      final headerA = find.byKey(const ValueKey('matching-page-header-a'));
      expect(Directionality.of(tester.element(headerA)), TextDirection.ltr);
      expect(
        tester.widget<TextField>(headerA).textDirection,
        TextDirection.ltr,
      );

      // Saving blank matching question displays shell error banner directly.
      await tester.tap(find.byTooltip('حفظ'));
      await tester.pumpAndSettle();
      expect(find.text('تأكيد الحفظ'), findsNothing);
      expect(find.byIcon(Icons.error_outline), findsOneWidget);
      expect(
        Directionality.of(tester.element(find.byIcon(Icons.error_outline))),
        TextDirection.rtl,
      );
      expect(result, isNull);

      // Filling required fields clears error banner and allows confirmed save.
      await _enterCell(tester, 'item-a-0', 'alpha');
      await _enterCell(tester, 'item-b-0', 'beta');
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.error_outline), findsNothing);

      await tester.tap(find.byTooltip('حفظ'));
      await tester.pumpAndSettle();
      expect(find.text('تأكيد الحفظ'), findsOneWidget);
      await tester.tap(find.text('حفظ'));
      await tester.pumpAndSettle();

      expect(result, isNotNull);
      expect(result!.headerA, 'Column A');
      expect(result!.headerB, 'Column B');
      expect(result!.itemsA, ['alpha']);
      expect(result!.itemsB, ['beta']);
    },
  );

  testWidgets('tracks real dirty state and blocks dirty PopScope back', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () => openMatchingEditorPage(context),
                child: const Text('فتح'),
              ),
            ),
          ),
        ),
      ),
    );

    // Clean close exits directly without confirmation dialog.
    await tester.tap(find.text('فتح'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('إلغاء'));
    await tester.pumpAndSettle();
    expect(find.text('تأكيد الإلغاء'), findsNothing);
    expect(find.text('فتح'), findsOneWidget);

    // Dirty edit blocks system back via PopScope.
    await tester.tap(find.text('فتح'));
    await tester.pumpAndSettle();
    await _enterCell(tester, 'item-a-0', 'عنصر');
    await tester.pump();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('تأكيد الإلغاء'), findsOneWidget);
    await tester.tap(find.text('متابعة التحرير'));
    await tester.pumpAndSettle();
    expect(find.text('إضافة سؤال صل'), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.tap(find.text('إلغاء التعديلات'));
    await tester.pumpAndSettle();
    expect(find.text('فتح'), findsOneWidget);
  });

  testWidgets(
    'does not mark whitespace-only edits dirty when save trims them',
    (tester) async {
      final initial = MatchingQuestionData(
        headerA: 'Column A',
        headerB: 'Column B',
        itemsA: ['alpha'],
        itemsB: ['beta'],
      );
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () => openMatchingEditorPage(
                    context,
                    initial: initial,
                    isEnglish: true,
                  ),
                  child: const Text('open matching'),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('open matching'));
      await tester.pumpAndSettle();

      await _enterCell(tester, 'item-a-0', 'alpha ');
      await tester.pump();

      // The save path trims this value back to "alpha", so the edit must not
      // trigger the unsaved-changes confirmation on close.
      await tester.tap(find.byTooltip('إلغاء'));
      await tester.pumpAndSettle();

      expect(find.text('تأكيد الإلغاء'), findsNothing);
      expect(find.text('open matching'), findsOneWidget);
    },
  );



  testWidgets('renders a two-column matching table with live numbering and direct cell editing', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () => openMatchingEditorPage(context),
                child: const Text('open table'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open table'));
    await tester.pumpAndSettle();

    expect(find.byType(Table), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    for (final id in ['header-a', 'header-b', 'item-a-0', 'item-b-0']) {
      expect(find.byKey(ValueKey('matching-page-cell-$id')), findsOneWidget);
    }
    expect(find.textContaining('1.'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('matching-page-cell-item-a-0')));
    await tester.pumpAndSettle();
    expect(
      tester.widget<TextField>(
        find.byKey(const ValueKey('matching-page-item-a-0')),
      ).decoration!.border,
      InputBorder.none,
    );
  });

  testWidgets('shows an add-only cell for the shorter column and adds its missing item', (tester) async {
    MatchingQuestionData? result;
    final initial = MatchingQuestionData(
      headerA: 'المفاهيم',
      headerB: 'التعريفات',
      itemsA: ['أول', 'ثان'],
      itemsB: ['واحد'],
    );
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () async {
                  result = await openMatchingEditorPage(context, initial: initial);
                },
                child: const Text('open unequal'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open unequal'));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('matching-page-cell-item-a-1')), findsOneWidget);
    expect(find.byKey(const ValueKey('matching-page-cell-item-b-1')), findsNothing);
    final missingCellAdd = find.byKey(const ValueKey('matching-page-add-missing-b'));
    expect(missingCellAdd, findsOneWidget);
    await tester.tap(missingCellAdd);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('matching-page-item-b-1')), findsOneWidget);
    await tester.ensureVisible(
      find.byKey(const ValueKey('matching-page-item-b-1')),
    );
    await _enterCell(tester, 'item-b-1', 'اثنان');
    // Dismiss the keyboard before interacting with the shell app-bar action.
    tester.testTextInput.hide();
    await tester.pumpAndSettle();
    final saveAction = find.byTooltip('حفظ');
    await tester.ensureVisible(saveAction);
    await tester.tap(saveAction);
    await tester.pumpAndSettle();
    expect(find.text('تأكيد الحفظ'), findsOneWidget);
    final confirmSave = find.widgetWithText(FilledButton, 'حفظ');
    await tester.ensureVisible(confirmSave);
    await tester.tap(confirmSave);
    await tester.pumpAndSettle();
    expect(result!.itemsA, ['أول', 'ثان']);
    expect(result!.itemsB, ['واحد', 'اثنان']);
  });

  testWidgets('uses content direction for the table in RTL and LTR and avoids narrow-screen overflow', (tester) async {
    for (final isEnglish in [false, true]) {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () => openMatchingEditorPage(context, isEnglish: isEnglish),
                  child: const Text('open direction'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open direction'));
      await tester.pumpAndSettle();
      final table = find.byType(Table);
      expect(table, findsOneWidget);
      expect(
        Directionality.of(tester.element(table)),
        isEnglish ? TextDirection.ltr : TextDirection.rtl,
      );
      await tester.tap(find.byKey(const ValueKey('matching-page-cell-item-a-0')));
      await tester.pumpAndSettle();
      await tester.showKeyboard(
        find.byKey(const ValueKey('matching-page-item-a-0')),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
      tester.testTextInput.hide();
      await tester.pump();
      await tester.tap(find.byTooltip('إلغاء'));
      await tester.pumpAndSettle();
    }
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  });

  testWidgets('preserves header colors and paragraphs below the table on save', (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    MatchingQuestionData? result;
    final initial = MatchingQuestionData(
      headerA: 'A',
      headerB: 'B',
      itemsA: ['alpha'],
      itemsB: ['beta'],
      headerColorA: 0xFFDCEBFA,
      headerColorB: 0xFFDDF3E4,
      paragraphsBelow: ['ملاحظة سابقة'],
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () async {
                  result = await openMatchingEditorPage(context, initial: initial);
                },
                child: const Text('open preserved'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open preserved'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('matching-page-cell-paragraph-0')), findsOneWidget);
    await tester.tap(find.byTooltip('حفظ'));
    await tester.pumpAndSettle();
    expect(find.text('تأكيد الحفظ'), findsOneWidget);
    final confirmSave = find.widgetWithText(FilledButton, 'حفظ');
    await tester.ensureVisible(confirmSave);
    await tester.tap(confirmSave);
    await tester.pumpAndSettle();
    expect(result, isNotNull);
    expect(result!.headerColorA, 0xFFDCEBFA);
    expect(result!.headerColorB, 0xFFDDF3E4);
    expect(result!.paragraphsBelow, ['ملاحظة سابقة']);
  });

  testWidgets('editor table has the same size as the board table', (tester) async {
    final data = MatchingQuestionData(
      headerA: 'المفاهيم',
      headerB: 'التعريفات',
      itemsA: ['عنصر طويل يلتف على أكثر من سطر داخل الخلية الواحدة', 'ثان'],
      itemsB: ['واحد'],
    );
    final payload = QuestionPayload(
      text: 'صل',
      slots: {
        QuestionAttachmentSlot.bottom: [
          QuestionAttachment(
            id: 'm',
            kind: QuestionAttachmentKind.matching,
            matchingData: data,
          ),
        ],
      },
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(
          body: SingleChildScrollView(
            child: Center(
              child: SizedBox(
                width: MatchingEditorPage.boardTableWidth,
                child: QuestionContentView(
                  content: payload.encode(),
                  style: const TextStyle(fontSize: 15, height: 1.45),
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.right,
                  fullPageUsableHeight: 10000,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    final boardSize = tester.getSize(find.byType(Table));

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: MatchingEditorPage(initial: data),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(Table)), boardSize);
  });
}
