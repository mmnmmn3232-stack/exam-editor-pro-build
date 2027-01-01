// ignore: deprecated_member_use
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/app/app_theme.dart';
import 'package:professional_exam_editor/models/exam_table_data.dart';
import 'package:professional_exam_editor/features/editor/widgets/table_editor_page.dart';

const _addColumn = ValueKey('table-page-add-column');
const _removeColumn = ValueKey('table-page-remove-column');
const _addRow = ValueKey('table-page-add-row');
const _insertColumn = ValueKey('table-insert-column-after');

/// Taps with at most one 16 ms frame in between; never pumpAndSettle.
Future<void> _tap(WidgetTester tester, Key key, {required bool frame}) async {
  await tester.tap(find.byKey(key), warnIfMissed: false);
  if (frame) await tester.pump(const Duration(milliseconds: 16));
}

/// Runs [body] and fails with every framework error and its full stack trace.
Future<void> _captureErrors(
  WidgetTester tester,
  Future<void> Function() body,
) async {
  final errors = <String>[];
  final previous = FlutterError.onError;
  FlutterError.onError = (details) {
    errors.add(
      '${details.exceptionAsString()}\n'
      'library: ${details.library}\n'
      'context: ${details.context}\n'
      '${details.stack}',
    );
  };
  try {
    await body();
    await tester.pump(const Duration(milliseconds: 16));
    await tester.pump(const Duration(milliseconds: 200));
  } catch (error, stack) {
    errors.add('$error\n$stack');
  } finally {
    FlutterError.onError = previous;
  }
  if (errors.isNotEmpty) {
    fail('${errors.length} error(s):\n\n${errors.join('\n\n=====\n\n')}');
  }
  expect(find.byType(ErrorWidget), findsNothing);
  expect(find.byType(TableEditorPage), findsOneWidget);
}

Future<void> _open(
  WidgetTester tester, {
  required Size size,
  required bool keyboard,
  int initialRows = 2,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.reset);

  final initial = ExamTableData(
    columns: 2,
    rows: initialRows,
    hasHeaderRow: true,
    cells: List.generate(initialRows, (_) => List<String>.filled(2, '')),
  );
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.lightTheme,
      home: TableEditorPage(initial: initial),
    ),
  );

  if (keyboard) {
    await tester.showKeyboard(
      find.byKey(const ValueKey('table-page-cell-0-0')),
    );
    tester.view.viewInsets = const FakeViewPadding(bottom: 260);
    await tester.pump(const Duration(milliseconds: 16));
  }
}

void main() {
  for (final size in const [Size(320, 568), Size(360, 640), Size(412, 915)]) {
    for (final keyboard in [false, true]) {
      for (final frame in [false, true]) {
        final variant =
            '${size.width.toInt()}x${size.height.toInt()} '
            'keyboard=$keyboard frameBetweenTaps=$frame';

        testWidgets('rapid add column then add row: $variant', (tester) async {
          await _captureErrors(tester, () async {
            await _open(tester, size: size, keyboard: keyboard);
            for (var i = 0; i < 6; i++) {
              await _tap(tester, _addColumn, frame: frame);
            }
            for (var i = 0; i < 6; i++) {
              await _tap(tester, _addRow, frame: frame);
            }
          });
        });

        testWidgets('16x2 table: rapid add columns then add rows: $variant', (
          tester,
        ) async {
          await _captureErrors(tester, () async {
            await _open(
              tester,
              size: size,
              keyboard: keyboard,
              initialRows: 16,
            );
            // Reproduce the reported sequence on a realistic existing table:
            // repeatedly press + column, then immediately + row.
            for (var i = 0; i < 6; i++) {
              await _tap(tester, _addColumn, frame: frame);
            }
            for (var i = 0; i < 6; i++) {
              await _tap(tester, _addRow, frame: frame);
            }
          });
        });

        testWidgets('alternating delete and add column: $variant', (
          tester,
        ) async {
          await _captureErrors(tester, () async {
            await _open(tester, size: size, keyboard: keyboard);
            await _tap(tester, _addColumn, frame: true);
            await tester.showKeyboard(
              find.byKey(const ValueKey('table-page-cell-0-2')),
            );
            for (var i = 0; i < 8; i++) {
              await _tap(tester, _removeColumn, frame: frame);
              await _tap(tester, _addColumn, frame: frame);
            }
            await _tap(tester, _addRow, frame: frame);
          });
        });

        testWidgets('insert column after selection then add row: $variant', (
          tester,
        ) async {
          await _captureErrors(tester, () async {
            await _open(tester, size: size, keyboard: keyboard);
            await tester.showKeyboard(
              find.byKey(const ValueKey('table-page-cell-0-0')),
            );
            await tester.pump(const Duration(milliseconds: 16));
            for (var i = 0; i < 4; i++) {
              await _tap(tester, _insertColumn, frame: frame);
            }
            for (var i = 0; i < 4; i++) {
              await _tap(tester, _addRow, frame: frame);
            }
          });
        });
      }
    }
  }
}
