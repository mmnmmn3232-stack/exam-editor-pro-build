// ignore: deprecated_member_use
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../lib/features/editor/widgets/shared_table_grid.dart';

void main() {
  testWidgets('shared grid keeps matching cells paired with a visible gap',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 320,
            child: SharedTableGrid(
              rows: [
                [Text('A header'), Text('B header')],
                [Text('A item'), Text('B item')],
              ],
              columnGap: 12,
              rowGap: 4,
            ),
          ),
        ),
      ),
    );

    final left = tester.getRect(find.text('A item'));
    final right = tester.getRect(find.text('B item'));
    expect(right.left, greaterThan(left.right));
    expect(find.text('A header'), findsOneWidget);
    expect(find.text('B header'), findsOneWidget);
  });

  testWidgets('shared grid follows RTL direction without reversing row pairing',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            body: SizedBox(
              width: 320,
              child: SharedTableGrid(
                rows: [
                  [Text('column A'), Text('column B')],
                ],
                columnGap: 8,
              ),
            ),
          ),
        ),
      ),
    );

    final a = tester.getRect(find.text('column A'));
    final b = tester.getRect(find.text('column B'));
    expect(a.left, greaterThan(b.left));
  });
}
