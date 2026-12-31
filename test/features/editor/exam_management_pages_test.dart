import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:professional_exam_editor/features/editor/exam_management_pages.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/models/question_payload.dart';

void main() {
  testWidgets('question management summaries never expose structured or opaque JSON',
      (tester) async {
    final structured = QuestionPayload(text: 'سؤال مركب').encode();
    const opaque =
        '{"__noon_question_payload__":99,"private_future_field":"must-not-render"}';
    final questions = [
      ExamElement(
        id: 'structured',
        type: 'question',
        x: 0,
        y: 0,
        width: 100,
        height: 40,
        content: structured,
      ),
      const ExamElement(
        id: 'opaque',
        type: 'question',
        x: 0,
        y: 50,
        width: 100,
        height: 40,
        content: opaque,
      ),
    ];

    await tester.pumpWidget(MaterialApp(
      home: ExamQuestionsPage(
        questions: questions,
        onEdit: (_) {},
        onDelete: (_) async => false,
        onReorder: (_) async => true,
        onAdd: () {},
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text('سؤال مركب'), findsOneWidget);
    expect(find.text('محتوى سؤال محفوظ — لا يمكن عرضه'), findsOneWidget);
    expect(find.textContaining(QuestionPayload.marker), findsNothing);
    expect(find.textContaining('private_future_field'), findsNothing);
  });
}
