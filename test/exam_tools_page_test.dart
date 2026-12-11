import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:professional_exam_editor/features/editor/exam_tools_page.dart';

void main() {
  testWidgets('math tool returns its edited LaTeX payload through the new Material route', (tester) async {
    ExamToolResult? result;

    await tester.pumpWidget(MaterialApp(
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () async {
                result = await Navigator.of(context).push<ExamToolResult>(
                  MaterialPageRoute(
                    builder: (_) => const ExamToolsPage(initialKind: 'math'),
                  ),
                );
              },
              child: const Text('open tools'),
            ),
          ),
        ),
      ),
    ));

    await tester.tap(find.text('open tools'));
    await tester.pumpAndSettle();
    expect(find.text('أدوات تحرير الأسئلة'), findsOneWidget);
    expect(find.text('المعاينة'), findsOneWidget);

    await tester.tap(find.text('إدراج'));
    await tester.pumpAndSettle();

    expect(result, isNotNull);
    expect(result!.kind, 'math');
    expect(result!.content, contains(r'\frac{x^2+1}{\sqrt{y}}=5'));
    expect(tester.takeException(), isNull);
  });
}
