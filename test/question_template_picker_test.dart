// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/question_template_picker.dart';

void main() {
  testWidgets('legacy question templates are selectable', (tester) async {
    String? selected;
    await tester.pumpWidget(MaterialApp(home: Builder(builder: (context) =>
      Scaffold(body: ElevatedButton(
        onPressed: () async => selected = await showQuestionTemplatePicker(context),
        child: const Text('open'),
      )),
    )));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('قوالب تحرير السؤال'), findsOneWidget);

    final target = find.text('إختر الاجابه الصحيحه من بين الاقواس :-');
    final listScrollable = find.descendant(
      of: find.byType(ListView).first,
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(
      target,
      200,
      scrollable: listScrollable,
      maxScrolls: 20,
      alignment: 0.5,
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    expect(tester.getRect(target).overlaps(Offset.zero & tester.view.physicalSize), isTrue);
    await tester.tap(target);
    await tester.pumpAndSettle();
    expect(selected, 'إختر الاجابه الصحيحه من بين الاقواس :-');
  });
}
