// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/widgets/exam_paper_template.dart';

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
    expect(find.text('إدارة الأسئلة'), findsOneWidget);
    expect(find.text('تنسيق الورقة'), findsOneWidget);
    expect(find.byTooltip('إضافة صفحة'), findsOneWidget);
    // The exam sheet is painted on Canvas, so its printed labels are not
    // separate Text widgets. Verify the paper painter and logo assets instead.
    expect(find.byType(CustomPaint), findsWidgets);
    // The header logo is intentionally blank until selected from the gallery.
    expect(find.byWidgetPredicate((widget) => widget is Image && widget.image is AssetImage && (widget.image as AssetImage).assetName == 'assets/images/school_logo.jpg'), findsNothing);
  });
  testWidgets('exam template applies every editable heading field', (tester) async {
    const settings = ExamSheetSettings(
      headerLines: ['الجمهورية اليمنية', 'وزارة الاختبار', 'مدرسة التحقق'],
      gradeLabel: 'الصف التجريبي:',
      subjectLabel: 'المقرر:',
      dateLabel: 'موعد الاختبار:',
      examTitle: 'عنوان قابل للتغيير',
      semester: 'الثاني',
      academicYear: '1449هـ',
      instruction: 'تعليمات مخصصة للاختبار',
      examTime: 'ثلاث ساعات',
      studentNameLabel: 'اسم الطالب',
      managerName: 'مدير تجريبي',
      teacherName: 'معلم تجريبي',
      showWatermark: false,
    );

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: 595,
          height: 842,
          child: ExamPaperTemplate(
            settings: settings,
            subject: 'الفيزياء',
            pageNumber: 2,
            totalPages: 3,
            page: const ExamPage(elements: [
              ExamElement(id: 'question-1', type: 'question', x: 42, y: 260, width: 500, height: 60, content: 'سؤال تجريبي ديناميكي'),
            ]),
          ),
        ),
      ),
    ));

    final semanticsWidget = tester.widget<Semantics>(
      find.descendant(
        of: find.byType(ExamPaperTemplate),
        matching: find.byWidgetPredicate(
          (widget) => widget is Semantics &&
              widget.properties.label?.contains('وزارة الاختبار') == true,
        ),
      ),
    );
    for (final expected in [
      'وزارة الاختبار',
      'مدرسة التحقق',
      'الصف التجريبي:',
      'المقرر:',
      'موعد الاختبار:',
      'عنوان قابل للتغيير',
      'الثاني',
      '1449هـ',
      'سؤال تجريبي ديناميكي',
      'تعليمات مخصصة للاختبار',
      'ثلاث ساعات',
      'اسم الطالب',
      'مدير المدرسة:',
      'مدير تجريبي',
      'معلم المادة:',
      'معلم تجريبي',
      'للأسئلة بقية في الورقة التالية',
      'الفيزياء',
      'صفحة 2 من 3',
    ]) {
      expect(semanticsWidget.properties.label, contains(expected), reason: 'Missing setting: $expected');
    }
  });


  testWidgets('vector template uses the A4 painter and exact page ratio', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: 595,
            child: ExamPaperTemplate(
              settings: ExamSheetSettings(),
              subject: 'العلوم',
              pageNumber: 1,
              totalPages: 1,
            ),
          ),
        ),
      ),
    ));

    final paper = tester.getSize(find.byType(ExamPaperTemplate));
    expect(paper.width, 595);
    expect(paper.height, closeTo(842, .01));
    expect(
      find.byWidgetPredicate(
        (widget) => widget is CustomPaint &&
            widget.painter is A4ExamPaperPainter,
      ),
      findsOneWidget,
    );
    expect(
      find.byWidgetPredicate(
        (widget) => widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/images/official_exam_template.jpg',
      ),
      findsNothing,
    );
  });

  testWidgets('final page footer shows the success message', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: 595,
          height: 842,
          child: ExamPaperTemplate(
            settings: const ExamSheetSettings(),
            subject: 'الرياضيات',
            pageNumber: 2,
            totalPages: 2,
          ),
        ),
      ),
    ));

    final semantics = tester.widget<Semantics>(
      find.descendant(
        of: find.byType(ExamPaperTemplate),
        matching: find.byWidgetPredicate(
          (widget) => widget is Semantics &&
              widget.properties.label?.contains('مع تمنياتنا لكم بالتوفيق والنجاح') == true,
        ),
      ),
    );
    expect(semantics.properties.label, contains('مدير المدرسة: محسن هيثم العمري'));
    expect(semantics.properties.label, contains('معلم المادة:'));
    expect(semantics.properties.label, contains('مع تمنياتنا لكم بالتوفيق والنجاح'));
    expect(semantics.properties.label, isNot(contains('للأسئلة بقية في الورقة التالية')));
  });

}
