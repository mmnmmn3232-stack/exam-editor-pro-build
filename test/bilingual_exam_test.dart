import 'package:material_ui/material_ui.dart' as material;
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/features/editor/question_side_panels.dart';
import 'package:professional_exam_editor/widgets/exam_paper_template.dart';

void main() {
  test('exam date formatter keeps western year/month/day order', () {
    expect(formatExamDate(DateTime(2028, 3, 5)), '2028/03/05 م');
  });

  test('exam language is persisted independently from application locale', () {
    final english = ExamDocument(
      id: 'english-exam',
      title: 'English paper',
      subject: 'Chemistry',
      createdAt: DateTime.utc(2026, 11, 20),
      examLanguage: 'en',
    );

    final restored = ExamDocument.fromMap(english.toMap());

    expect(restored.examLanguage, 'en');
    expect(restored.isEnglish, isTrue);
    expect(ExamDocument.fromMap(ExamDocument(
      id: 'legacy-arabic',
      title: 'امتحان',
      subject: 'الكيمياء',
      createdAt: DateTime.utc(2026, 11, 20),
    ).toMap()).examLanguage, 'ar');
  });

  test('English capsule labels use English ordinal words', () {
    expect(
      QuestionSidePanelsPainter.questionNumberLabel(1, isEnglish: true),
      'Question One',
    );
    expect(
      QuestionSidePanelsPainter.questionNumberLabel(12, isEnglish: true),
      'Question Twelve',
    );
    expect(
      QuestionSidePanelsPainter.questionNumberLabel(21, isEnglish: true),
      'Question 21',
    );
  });

  test('English question numbering continues across pages without duplication', () {
    const first = ExamPage(elements: [
      ExamElement(
        id: 'q1', type: 'question', x: 58, y: 185,
        width: 475, height: 50, content: 'Define an element',
        questionGroupId: 'q1',
      ),
    ]);
    const second = ExamPage(elements: [
      ExamElement(
        id: 'q2', type: 'question', x: 58, y: 185,
        width: 475, height: 50, content: 'Explain a reaction',
        questionGroupId: 'q2',
      ),
    ]);

    final labels = QuestionSidePanelsPainter.questionLabelsForPage(
      [first, second],
      1,
      isEnglish: true,
    );

    expect(labels['q2'], 'Question Two');
  });

  test('English layout keeps the editable grade value separate from ordinal', () {
    const question = ExamElement(
      id: 'q1', type: 'question', x: 58, y: 185,
      width: 475, height: 50, content: 'Balance the equation',
      sideLabelLeft: '5 marks',
      questionGroupId: 'q1',
    );

    final painter = QuestionSidePanelsPainter(
      const [question],
      questionLabels: const {'q1': 'Question One'},
      isEnglish: true,
    );

    expect(painter.isEnglish, isTrue);
    expect(painter.questionLabels['q1'], 'Question One');
    expect(question.sideLabelLeft, '5 marks');
  });
  testWidgets('default Arabic lower-strip labels remain visible in the English paper template', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(material.MaterialApp(
      home: material.Scaffold(
        body: material.SizedBox(
          width: 595,
          height: 842,
          child: ExamPaperTemplate(
            settings: const ExamSheetSettings(),
            subject: 'Science',
            pageNumber: 1,
            totalPages: 1,
            isEnglish: true,
          ),
        ),
      ),
    ));
    final labels = tester.getSemantics(find.byWidgetPredicate(
      (widget) => widget is material.Semantics &&
          widget.container &&
          (widget.properties.label ?? '').contains('السؤال'),
    ));
    expect(labels.label, contains('السؤال'));
    expect(labels.label, contains('الدرجة'));
    semantics.dispose();
  });

  testWidgets('editable lower-strip labels remain exposed in the English paper template', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(material.MaterialApp(
      home: material.Scaffold(
        body: material.SizedBox(
          width: 595,
          height: 842,
          child: ExamPaperTemplate(
            settings: const ExamSheetSettings(
              lowerStripQuestionLabel: 'Question Label',
              lowerStripGradeLabel: 'Grade Label',
            ),
            subject: 'Science',
            pageNumber: 1,
            totalPages: 1,
            isEnglish: true,
          ),
        ),
      ),
    ));
    final labelNode = tester.getSemantics(find.byWidgetPredicate(
      (widget) => widget is material.Semantics &&
          widget.container &&
          (widget.properties.label ?? '').contains('Question Label'),
    ));
    expect(labelNode.label, contains('Question Label'));
    expect(labelNode.label, contains('Grade Label'));
    semantics.dispose();
  });

}
