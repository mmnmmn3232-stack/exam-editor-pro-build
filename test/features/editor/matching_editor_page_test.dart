// ignore: deprecated_member_use
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/app/app_theme.dart';
import 'package:professional_exam_editor/features/editor/widgets/matching_editor_page.dart';
import 'package:professional_exam_editor/features/editor/widgets/matching_table_border.dart';
import 'package:professional_exam_editor/features/editor/widgets/noon_content_editor_shell.dart';
import 'package:professional_exam_editor/features/editor/widgets/question_content_view.dart';
import 'package:professional_exam_editor/models/matching_question_data.dart';
import 'package:professional_exam_editor/models/question_layout_plan.dart';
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

Future<void> _tapKey(WidgetTester tester, String key) async {
  final finder = find.byKey(ValueKey(key));
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> _open(
  WidgetTester tester, {
  MatchingQuestionData? initial,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.lightTheme,
      home: Builder(
        builder: (context) => Scaffold(
          body: ElevatedButton(
            onPressed: () => openMatchingEditorPage(context, initial: initial),
            child: const Text('open'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

Future<MatchingQuestionData> _save(WidgetTester tester) async {
  MatchingQuestionData? saved;
  final route = ModalRoute.of(
    tester.element(find.byType(MatchingEditorPage)),
  )!;
  route.popped.then((value) => saved = value as MatchingQuestionData?);
  await tester.tap(find.byTooltip('حفظ'));
  await tester.pumpAndSettle();
  await tester.tap(find.widgetWithText(FilledButton, 'حفظ'));
  await tester.pumpAndSettle();
  return saved!;
}

void main() {
  testWidgets('inserts after a row and deletes both items of a row', (
    tester,
  ) async {
    await _open(
      tester,
      initial: MatchingQuestionData(
        headerA: 'A',
        headerB: 'B',
        itemsA: ['a1', 'a2'],
        itemsB: ['b1', 'b2'],
      ),
    );

    await _tapKey(tester, 'matching-page-number-a-0');
    await _tapKey(tester, 'matching-page-row-insert');
    // Blank rows are numbered while editing.
    expect(find.text('3.'), findsOneWidget);
    await _enterCell(tester, 'item-a-1', 'new');
    await _tapKey(tester, 'matching-page-number-b-0');
    await _tapKey(tester, 'matching-page-row-delete');

    final saved = await _save(tester);
    expect(saved.itemsA, ['new', 'a2']);
    expect(saved.itemsB, ['', 'b2']);
    expect(saved.visibleLabelForIndex(0, columnA: false), isNull);
    expect(saved.visibleLabelForIndex(1, columnA: false), 'أ');
    expect(saved.columnGapMm, 0);
  });

  testWidgets('new question starts mid-range and drops empty rows', (
    tester,
  ) async {
    await _open(tester);
    await _enterCell(tester, 'item-a-0', 'alpha');
    await _tapKey(tester, 'matching-page-row-add');
    final slider = tester.widget<Slider>(
      find.byKey(const ValueKey('matching-page-gap')),
    );
    expect(slider.max, greaterThan(0));
    expect(slider.value, closeTo((slider.min + slider.max) / 2, 0.001));

    final saved = await _save(tester);
    expect(saved.itemsA, ['alpha']);
    expect(saved.itemsB, ['']);
    expect(saved.columnGapMm, greaterThan(0));
  });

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
      expect(find.text('تحرير صل'), findsOneWidget);

      // No question-editor or table-editor controls leak in.
      expect(find.byTooltip('عريض'), findsNothing);
      expect(find.byKey(const ValueKey('table-page-add-column')), findsNothing);
      expect(
        find.byKey(const ValueKey('table-page-header-row-switch')),
        findsNothing,
      );

      await _enterCell(tester, 'header-a', 'المفاهيم');
      await _enterCell(tester, 'header-b', 'التعريفات');
      await _tapKey(tester, 'matching-page-box-a');
      await _tapKey(tester, 'matching-page-numbering-a-latinLetter');

      await _enterCell(tester, 'item-a-0', 'الأول');
      await _enterCell(tester, 'item-b-0', 'واحد');

      // Add a row below the table, then delete it from its number.
      await _tapKey(tester, 'matching-page-row-add');
      await _enterCell(tester, 'item-a-1', 'الثاني');
      await _tapKey(tester, 'matching-page-number-a-1');
      await _tapKey(tester, 'matching-page-row-delete');
      expect(
        find.byKey(const ValueKey('matching-page-number-a-1')),
        findsNothing,
      );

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
        Directionality.of(tester.element(find.text('تحرير صل'))),
        TextDirection.rtl,
      );
      expect(
        Directionality.of(
          tester.element(find.byKey(const ValueKey('matching-page-gap'))),
        ),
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
    expect(find.text('تحرير صل'), findsOneWidget);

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

  testWidgets('pads the shorter column so its missing item can be typed', (tester) async {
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
    expect(
      find.byKey(const ValueKey('matching-page-cell-item-b-1')),
      findsOneWidget,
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

  MatchingQuestionData sample({List<String> paragraphs = const []}) =>
      MatchingQuestionData(
        headerA: 'A',
        headerB: 'B',
        itemsA: ['a1', 'a2'],
        itemsB: ['b1', ''],
        cellSpacingA: const [
          MatchingCellSpacing(top: 3),
          MatchingCellSpacing(),
        ],
        paragraphsBelow: paragraphs,
      );

  MatchingTableBorder border(WidgetTester tester) =>
      tester.widget<Table>(find.byType(Table)).border! as MatchingTableBorder;

  testWidgets('saved zero gap is widened for the dots without being changed', (
    tester,
  ) async {
    await _open(tester, initial: sample());
    final slider = tester.widget<Slider>(
      find.byKey(const ValueKey('matching-page-gap')),
    );
    expect(slider.min, closeTo(matchingMinColumnGapMm, 0.001));
    expect(slider.value, slider.min);
    expect(border(tester).gap, greaterThan(0));
    // The editor numbers, and dots, every cell.
    expect(border(tester).dotsB, [true, true]);
    final saved = await _save(tester);
    expect(saved.columnGapMm, 0);
  });

  testWidgets('board draws no dot beside an unnumbered cell', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: QuestionContentView(
            content: QuestionPayload(
              text: 'q',
              slots: {
                QuestionAttachmentSlot.bottom: [
                  QuestionAttachment(
                    id: 'm',
                    kind: QuestionAttachmentKind.matching,
                    matchingData: sample(),
                  ),
                ],
              },
            ).encode(),
            style: const TextStyle(fontSize: 15),
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            fullPageUsableHeight: 10000,
          ),
        ),
      ),
    );
    expect(border(tester).dotsA, [true, true]);
    expect(border(tester).dotsB, [true, false]);
  });

  test('dots sit inside the gap in both directions', () {
    for (final direction in TextDirection.values) {
      final line = MatchingTableBorder(
        color: Colors.black,
        lineWidth: 1,
        numberWidth: 20,
        textWidth: 80,
        gap: 30,
        textDirection: direction,
        dotsA: const [true],
        dotsB: const [false],
      );
      final dot = line
          .dotCenters(const Rect.fromLTWH(0, 0, 230, 60), [20])
          .single;
      expect(dot.dx, direction == TextDirection.rtl ? 123 : 107);
      expect(dot.dy, 40);
    }
  });

  testWidgets('undo restores a deleted row with its spacing', (tester) async {
    await _open(tester, initial: sample());
    await _tapKey(tester, 'matching-page-number-a-0');
    expect(find.byType(Dialog), findsOneWidget);
    expect(find.byType(BottomSheet), findsNothing);
    await _tapKey(tester, 'matching-page-row-delete');
    await tester.tap(find.text('تراجع'));
    await tester.pumpAndSettle();
    final saved = await _save(tester);
    expect(saved.itemsA, ['a1', 'a2']);
    expect(saved.itemsB, ['b1', '']);
    expect(saved.cellSpacingA.first.top, 3);
  });

  testWidgets('paragraph bin deletes, with undo for written text only', (
    tester,
  ) async {
    await _open(tester, initial: sample(paragraphs: ['note']));
    await _tapKey(tester, 'matching-page-paragraph-add');
    await _tapKey(tester, 'matching-page-paragraph-remove-1');
    expect(find.text('تراجع'), findsNothing);
    await _tapKey(tester, 'matching-page-paragraph-remove-0');
    await tester.tap(find.text('تراجع'));
    await tester.pumpAndSettle();
    final saved = await _save(tester);
    expect(saved.paragraphsBelow, ['note']);
  });

  testWidgets('empty rows and paragraphs neither dirty nor block saving', (
    tester,
  ) async {
    await _open(tester, initial: sample());
    await _tapKey(tester, 'matching-page-row-add');
    await _tapKey(tester, 'matching-page-paragraph-add');
    await tester.tap(find.byTooltip('إلغاء'));
    await tester.pumpAndSettle();
    expect(find.text('تأكيد الإلغاء'), findsNothing);
    expect(find.byType(MatchingEditorPage), findsNothing);

    await _open(tester, initial: sample());
    await _tapKey(tester, 'matching-page-paragraph-add');
    final saved = await _save(tester);
    expect(saved.paragraphsBelow, isEmpty);
  });

  testWidgets('a new paragraph is scrolled into view above the keyboard', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _open(
      tester,
      initial: MatchingQuestionData(
        headerA: 'A',
        headerB: 'B',
        itemsA: List.filled(20, 'x'),
        itemsB: List.filled(20, 'y'),
      ),
    );
    await _tapKey(tester, 'matching-page-paragraph-add');
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pumpAndSettle();
    final field = find.byKey(const ValueKey('matching-page-paragraph-0'));
    expect(tester.getRect(field).bottom, lessThanOrEqualTo(400));
  });

  testWidgets('numbering dialog shows Icons.check on selected option only', (
    tester,
  ) async {
    await _open(tester, initial: sample());
    await _tapKey(tester, 'matching-page-box-a');

    final dialog = find.byType(Dialog);
    expect(
      find.descendant(of: dialog, matching: find.byIcon(Icons.check)),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('matching-page-numbering-a-digit')),
        matching: find.byIcon(Icons.check),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(
          const ValueKey('matching-page-numbering-a-arabicLetter'),
        ),
        matching: find.byIcon(Icons.check),
      ),
      findsNothing,
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('matching-page-numbering-a-latinLetter')),
        matching: find.byIcon(Icons.check),
      ),
      findsNothing,
    );

    await _tapKey(tester, 'matching-page-numbering-a-arabicLetter');
    await _tapKey(tester, 'matching-page-box-a');

    expect(
      find.descendant(of: find.byType(Dialog), matching: find.byIcon(Icons.check)),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(
          const ValueKey('matching-page-numbering-a-arabicLetter'),
        ),
        matching: find.byIcon(Icons.check),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('matching-page-numbering-a-digit')),
        matching: find.byIcon(Icons.check),
      ),
      findsNothing,
    );
  });
}
