// ignore_for_file: deprecated_member_use
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/math_symbol_picker.dart';

void main() {
  testWidgets('math symbol picker returns the selected symbol', (tester) async {
    String? selected;
    await tester.pumpWidget(MaterialApp(
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () async {
                selected = await showMathSymbolPicker(context);
              },
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ));

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('الرموز الرياضية'), findsOneWidget);

    await tester.tap(find.text('π'));
    await tester.pumpAndSettle();
    expect(selected, 'π');
  });
}
