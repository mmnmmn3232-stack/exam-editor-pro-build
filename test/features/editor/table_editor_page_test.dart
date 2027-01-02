// ignore: deprecated_member_use
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/app/app_theme.dart';
import 'package:professional_exam_editor/features/editor/widgets/noon_content_editor_shell.dart';
import 'package:professional_exam_editor/features/editor/widgets/table_editor_page.dart';
import 'package:professional_exam_editor/models/exam_table_data.dart';

void main() {
  testWidgets('uses NoonContentEditorShell and enforces column/row bounds', (
    tester,
  ) async {
    ExamTableData? saved;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () async {
                  saved = await openTableEditorPage(context);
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
    expect(find.text('إضافة جدول'), findsOneWidget);

    // No question-editor or matching-editor controls leak in.
    expect(find.byTooltip('عريض'), findsNothing);
    expect(find.byTooltip('إضافة صورة (قريبًا)'), findsNothing);
    expect(find.byKey(const ValueKey('matching-page-header-a')), findsNothing);

    final addCol = find.byKey(const ValueKey('table-page-add-column'));
    final removeCol = find.byKey(const ValueKey('table-page-remove-column'));
    final removeRow = find.byKey(const ValueKey('table-page-remove-row'));

    expect(tester.widget<IconButton>(removeCol).onPressed, isNull);
    for (var i = 0; i < 3; i++) {
      await tester.tap(addCol);
      await tester.pump();
    }
    expect(find.text('الأعمدة: 5'), findsOneWidget);
    expect(tester.widget<IconButton>(addCol).onPressed, isNull);

    await tester.tap(removeRow);
    await tester.pump();
    expect(find.text('الصفوف: 1'), findsOneWidget);
    expect(tester.widget<IconButton>(removeRow).onPressed, isNull);

    await tester.enterText(
      find.byKey(const ValueKey('table-page-cell-0-0')),
      'رأس 1',
    );
    await tester.enterText(
      find.byKey(const ValueKey('table-page-cell-0-4')),
      'رأس 5',
    );
    await tester.tap(
      find.byKey(const ValueKey('table-page-header-row-switch')),
    );
    await tester.pump();

    await tester.tap(find.byTooltip('حفظ'));
    await tester.pumpAndSettle();
    expect(find.text('تأكيد الحفظ'), findsOneWidget);
    expect(find.text('هل تريد حفظ التعديلات على الجدول؟'), findsOneWidget);
    await tester.tap(find.text('حفظ'));
    await tester.pumpAndSettle();

    expect(saved, isNotNull);
    expect(saved!.columns, 5);
    expect(saved!.rows, 1);
    expect(saved!.hasHeaderRow, isFalse);
    expect(saved!.cells[0][0], 'رأس 1');
    expect(saved!.cells[0][4], 'رأس 5');
    expect(saved!.textDirection, 'rtl');
  });

  testWidgets('keeps chrome RTL while switching table body direction to LTR', (
    tester,
  ) async {
    ExamTableData? saved;
    final initial = ExamTableData(
      columns: 2,
      rows: 2,
      hasHeaderRow: true,
      cells: const [
        ['A', 'B'],
        ['1', '2'],
      ],
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () async {
                  saved = await openTableEditorPage(context, initial: initial);
                },
                child: const Text('تحرير'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('تحرير'));
    await tester.pumpAndSettle();

    expect(find.text('تحرير الجدول'), findsOneWidget);
    await tester.tap(find.text('يسار → يمين'));
    await tester.pump();

    // Chrome remains RTL.
    expect(
      Directionality.of(tester.element(find.text('تحرير الجدول'))),
      TextDirection.rtl,
    );
    expect(
      Directionality.of(tester.element(find.text('صف عنوان'))),
      TextDirection.rtl,
    );
    // Body cells switch to LTR.
    final cellFinder = find.byKey(const ValueKey('table-page-cell-0-0'));
    expect(Directionality.of(tester.element(cellFinder)), TextDirection.ltr);
    expect(
      tester.widget<TextField>(cellFinder).textDirection,
      TextDirection.ltr,
    );

    await tester.tap(find.byKey(const ValueKey('table-page-add-row')));
    await tester.pump();
    await tester.enterText(
      find.byKey(const ValueKey('table-page-cell-2-1')),
      '4',
    );
    await tester.tap(find.byTooltip('حفظ'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('حفظ'));
    await tester.pumpAndSettle();

    expect(saved, isNotNull);
    expect(saved!.rows, 3);
    expect(saved!.textDirection, 'ltr');
    expect(saved!.cells[0], ['A', 'B']);
    expect(saved!.cells[2][1], '4');
  });

  testWidgets('tracks real dirty state for close button and system back', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () => openTableEditorPage(context),
                child: const Text('فتح'),
              ),
            ),
          ),
        ),
      ),
    );

    // Clean close pops immediately without dialog.
    await tester.tap(find.text('فتح'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('إلغاء'));
    await tester.pumpAndSettle();
    expect(find.text('تأكيد الإلغاء'), findsNothing);
    expect(find.text('فتح'), findsOneWidget);

    // Dirty edit triggers exit confirmation on close and PopScope back.
    await tester.tap(find.text('فتح'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('table-page-cell-0-0')),
      'معدل',
    );
    await tester.pump();

    await tester.tap(find.byTooltip('إلغاء'));
    await tester.pumpAndSettle();
    expect(find.text('تأكيد الإلغاء'), findsOneWidget);
    await tester.tap(find.text('متابعة التحرير'));
    await tester.pumpAndSettle();
    expect(find.text('إضافة جدول'), findsOneWidget);

    // Reverting cell text back to empty restores clean exit.
    await tester.enterText(
      find.byKey(const ValueKey('table-page-cell-0-0')),
      '',
    );
    await tester.pump();
    await tester.tap(find.byTooltip('إلغاء'));
    await tester.pumpAndSettle();
    expect(find.text('تأكيد الإلغاء'), findsNothing);
    expect(find.text('فتح'), findsOneWidget);

    // System back is blocked while dirty until discard is confirmed.
    await tester.tap(find.text('فتح'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('table-page-add-row')));
    await tester.pump();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('تأكيد الإلغاء'), findsOneWidget);
    await tester.tap(find.text('إلغاء التعديلات'));
    await tester.pumpAndSettle();
    expect(find.text('فتح'), findsOneWidget);
  });

  testWidgets('supports scoped backgrounds, text formatting and selected-column edits', (
    tester,
  ) async {
    ExamTableData? saved;
    final initial = ExamTableData(
      columns: 2,
      rows: 2,
      hasHeaderRow: true,
      cells: const [
        ['A', 'B'],
        ['1', '2'],
      ],
    );
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () async {
                  saved = await openTableEditorPage(context, initial: initial);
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

    final cell = find.byKey(const ValueKey('table-page-cell-0-0'));
    await tester.tap(cell);
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('table-selection-row')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('table-background-4294964173')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('table-format-bold')));
    await tester.pump();

    final insert = find.byKey(const ValueKey('table-insert-column-after'));
    await tester.ensureVisible(insert);
    await tester.tap(insert);
    await tester.pump();
    expect(find.byKey(const ValueKey('table-page-cell-0-2')), findsOneWidget);

    final delete = find.byKey(const ValueKey('table-delete-selected-column'));
    await tester.ensureVisible(delete);
    await tester.tap(delete);
    await tester.pump();
    expect(find.byKey(const ValueKey('table-page-cell-0-2')), findsNothing);

    final save = find.byTooltip('حفظ');
    await tester.ensureVisible(save);
    await tester.tap(save);
    await tester.pumpAndSettle();
    await tester.tap(find.text('حفظ'));
    await tester.pumpAndSettle();

    expect(saved, isNotNull);
    expect(saved!.columns, 2);
    expect(saved!.cellBackgrounds[0][0], 0xFFFFF3CD);
    expect(saved!.cellBackgrounds[0][1], 0xFFFFF3CD);
    expect(saved!.cellBold[0][0], isTrue);
    expect(saved!.cells, [
      ['A', 'B'],
      ['1', '2'],
    ]);
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });


  testWidgets('keeps formatting matrices and selection valid after row and column edits', (
    tester,
  ) async {
    ExamTableData? saved;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () async {
                  saved = await openTableEditorPage(context);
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

    final addRow = find.byKey(const ValueKey('table-page-add-row'));
    final removeRow = find.byKey(const ValueKey('table-page-remove-row'));
    final addColumn = find.byKey(const ValueKey('table-page-add-column'));
    final removeColumn = find.byKey(const ValueKey('table-page-remove-column'));

    await tester.tap(addRow);
    await tester.pump();
    await tester.tap(addColumn);
    await tester.pump();
    await tester.tap(removeColumn);
    await tester.pump();
    expect(tester.takeException(), isNull);

    await tester.tap(find.byKey(const ValueKey('table-page-cell-2-1')));
    await tester.pump();
    await tester.tap(removeRow);
    await tester.pump();
    expect(tester.takeException(), isNull);

    await tester.tap(addColumn);
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('table-page-cell-0-2')));
    await tester.pump();
    await tester.tap(removeColumn);
    await tester.pump();
    expect(tester.takeException(), isNull);

    final save = find.byTooltip('حفظ');
    await tester.ensureVisible(save);
    await tester.tap(save);
    await tester.pumpAndSettle();
    await tester.tap(find.text('حفظ'));
    await tester.pumpAndSettle();

    expect(saved, isNotNull);
    expect(saved!.rows, 2);
    expect(saved!.columns, 2);
    for (var row = 0; row < saved!.rows; row++) {
      expect(saved!.cells[row], hasLength(saved!.columns));
      expect(saved!.cellBackgrounds[row], hasLength(saved!.columns));
      expect(saved!.cellBold[row], hasLength(saved!.columns));
      expect(saved!.cellItalic[row], hasLength(saved!.columns));
    }
  });


  testWidgets('toggles bold by column and italic by row scope', (
    tester,
  ) async {
    ExamTableData? saved;
    final initial = ExamTableData(
      columns: 2,
      rows: 2,
      hasHeaderRow: false,
      cells: const [
        ['A', 'B'],
        ['1', '2'],
      ],
    );
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () async {
                  saved = await openTableEditorPage(context, initial: initial);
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
    await tester.tap(find.byKey(const ValueKey('table-page-cell-0-0')));
    await tester.pump();

    final columnScope = find.byKey(const ValueKey('table-selection-column'));
    await tester.ensureVisible(columnScope);
    await tester.tap(columnScope);
    await tester.pump();
    final bold = find.byKey(const ValueKey('table-format-bold'));
    await tester.ensureVisible(bold);
    await tester.tap(bold);
    await tester.pump();

    final rowScope = find.byKey(const ValueKey('table-selection-row'));
    await tester.ensureVisible(rowScope);
    await tester.tap(rowScope);
    await tester.pump();
    final italic = find.byKey(const ValueKey('table-format-italic'));
    await tester.ensureVisible(italic);
    await tester.tap(italic);
    await tester.pump();

    final save = find.byTooltip('حفظ');
    await tester.ensureVisible(save);
    await tester.tap(save);
    await tester.pumpAndSettle();
    await tester.tap(find.text('حفظ'));
    await tester.pumpAndSettle();

    expect(saved, isNotNull);
    expect(saved!.cellBold, [
      [true, false],
      [true, false],
    ]);
    expect(saved!.cellItalic, [
      [true, true],
      [false, false],
    ]);
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  test('decodes legacy table payloads without formatting fields', () {
    final decoded = ExamTableData.tryDecode(
      '{"version":1,"columns":2,"rows":1,"has_header_row":true,'
      '"cells":[["A","B"]],"text_direction":"rtl"}',
    );
    expect(decoded, isNotNull);
    expect(decoded!.cellBackgrounds, [
      [null, null],
    ]);
    expect(decoded.cellBold, [
      [false, false],
    ]);
    expect(decoded.cellItalic, [
      [false, false],
    ]);
  });
}
