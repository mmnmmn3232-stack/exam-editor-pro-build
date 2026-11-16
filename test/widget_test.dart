// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/features/editor/yemen_emblem.dart';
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

    expect(find.text('محرر الامتحان'), findsOneWidget);
    expect(find.text('إضافة سؤال'), findsOneWidget);
    expect(find.text('إضافة نص'), findsOneWidget);
    expect(find.text('تنسيق الورقة'), findsOneWidget);
    expect(find.text('الجمهورية اليمنية'), findsOneWidget);
    expect(find.text('وزارة التربية والتعليم'), findsOneWidget);
    expect(find.text('مكتب التربية والتعليم محافظة شبوة'), findsOneWidget);
    expect(find.text('مديرية الروضة – مدرسة الحذل للتعليم الأساسي'), findsOneWidget);
    expect(find.text('الصف: ................'), findsOneWidget);
    expect(find.text('المادة: ...............'), findsOneWidget);
    expect(find.text('التاريخ: .... / .... / ....'), findsOneWidget);
    expect(find.text('اختبار شهر نوفمبر للعام الدراسي 2027/2026م'), findsOneWidget);
    expect(find.text('أجب مستعيناً بالله عن جميع الأسئلة الآتية:'), findsOneWidget);
    expect(find.byType(YemenEmblem), findsNWidgets(2));
    expect(find.byType(TextField), findsNWidgets(2));
  });
}
