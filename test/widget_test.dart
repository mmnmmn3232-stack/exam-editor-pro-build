// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
  testWidgets('editor renders the default Yemen A4 exam sheet', (tester) async {
    final document = ExamDocument(
      id: 'test-exam',
      title: 'اختبار تجريبي',
      subject: 'الرياضيات',
      createdAt: DateTime(2026, 1, 1),
    );

    await tester.pumpWidget(MaterialApp(
      home: ExamEditorPage(document: document),
    ));

    expect(find.text('اختبار تجريبي'), findsOneWidget);
    expect(find.byTooltip('أدوات الرياضيات والكيمياء والهندسة والمصفوفات'), findsOneWidget);
    expect(find.byTooltip('إضافة صفحة'), findsOneWidget);
    // The exam sheet is painted on Canvas, so its printed labels are not
    // separate Text widgets. Verify the paper painter and logo assets instead.
    expect(find.byType(CustomPaint), findsWidgets);
    expect(find.byWidgetPredicate((widget) => widget is Image && widget.image is AssetImage && (widget.image as AssetImage).assetName == 'assets/images/school_logo.jpg'), findsNWidgets(3));
  });
}
