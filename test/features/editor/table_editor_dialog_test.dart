// ignore_for_file: deprecated_member_use
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:professional_exam_editor/features/editor/widgets/table_editor_dialog.dart';
import 'package:professional_exam_editor/models/exam_table_data.dart';

void main() {
  testWidgets('enforces column bounds 2..5 and minimum 1 row', (tester) async {
    ExamTableData? saved;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async {
                saved = await showTableEditorDialog(context);
              },
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    final addCol = find.byKey(const ValueKey('table-add-column'));
    final removeCol = find.byKey(const ValueKey('table-remove-column'));
    final removeRow = find.byKey(const ValueKey('table-remove-row'));

    // Starts at 2 columns => remove column disabled.
    expect(tester.widget<IconButton>(removeCol).onPressed, isNull);

    // Grow to 5 columns => add column disabled.
    for (var i = 0; i < 3; i++) {
      await tester.tap(addCol);
      await tester.pump();
    }
    expect(find.text('الأعمدة: 5'), findsOneWidget);
    expect(tester.widget<IconButton>(addCol).onPressed, isNull);

    // Shrink rows from 2 to 1 => remove row disabled.
    await tester.tap(removeRow);
    await tester.pump();
    expect(find.text('الصفوف: 1'), findsOneWidget);
    expect(tester.widget<IconButton>(removeRow).onPressed, isNull);

    await tester.enterText(find.byKey(const ValueKey('table-cell-0-0')), 'رأس 1');
    await tester.enterText(find.byKey(const ValueKey('table-cell-0-4')), 'رأس 5');
    await tester.tap(find.byKey(const ValueKey('table-header-row-switch')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('table-save-button')));
    await tester.pumpAndSettle();

    expect(saved, isNotNull);
    expect(saved!.columns, 5);
    expect(saved!.rows, 1);
    expect(saved!.hasHeaderRow, isFalse);
    expect(saved!.cells[0][0], 'رأس 1');
    expect(saved!.cells[0][4], 'رأس 5');
  });

  testWidgets('edits existing table and updates cell text and direction',
      (tester) async {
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
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async {
                saved = await showTableEditorDialog(context, initial: initial);
              },
              child: const Text('edit'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('edit'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('يسار → يمين'));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('table-add-row')));
    await tester.pump();
    await tester.enterText(find.byKey(const ValueKey('table-cell-2-1')), '4');
    await tester.tap(find.byKey(const ValueKey('table-save-button')));
    await tester.pumpAndSettle();

    expect(saved, isNotNull);
    expect(saved!.rows, 3);
    expect(saved!.columns, 2);
    expect(saved!.textDirection, 'ltr');
    expect(saved!.cells[0], ['A', 'B']);
    expect(saved!.cells[2][1], '4');
  });
}
