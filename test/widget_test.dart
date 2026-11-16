// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
  testWidgets('editor shows A4 canvas tools and document metadata', (tester) async {
    final document = ExamDocument(
      id: 'test-exam',
      title: 'اختبار تجريبي',
      subject: 'الرياضيات',
      createdAt: DateTime(2026, 1, 1),
    );

    await tester.pumpWidget(MaterialApp(
      home: ExamEditorPage(document: document),
    ));

    expect(find.text('محرر الامتحان'), findsOneWidget);
    expect(find.text('إضافة سؤال'), findsOneWidget);
    expect(find.text('إضافة نص'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) => widget is Text && widget.data == 'اختبار تجريبي',
      ),
      findsOneWidget,
    );
    expect(find.byType(TextField), findsNWidgets(2));
  });
}
