// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/widgets/exam_paper_template.dart';

void main() {
  testWidgets('editor renders the programmatic Yemen A4 exam sheet', (tester) async {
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
    expect(
      find.byWidgetPredicate((widget) =>
        widget is Image &&
        widget.image is AssetImage &&
        (widget.image as AssetImage).assetName ==
            'assets/images/official_exam_template.jpg'),
      findsNothing,
      reason: 'The exam page must be drawn from Flutter vector/layout code, not a full-page background image.',
    );
    // The bundled school logo is the default header logo unless the user
    // chooses a replacement image from the gallery.
    expect(find.byWidgetPredicate((widget) =>
      widget is Image && widget.image is AssetImage &&
      (widget.image as AssetImage).assetName == 'assets/images/school_logo.jpg'), findsOneWidget);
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
              ExamElement(id: 'question-1', type: 'question', x: 42, y: 185, width: 500, height: 60, content: 'سؤال تجريبي ديناميكي'),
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
    expect(semanticsWidget.properties.label, isNot(contains('اسم الطالب')));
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

  testWidgets('question side labels remain visible in cyan flexible boxes', (tester) async {
    final document = ExamDocument(
      id: 'side-label-test',
      title: 'اختبار الحقول الجانبية',
      subject: 'اللغة العربية',
      createdAt: DateTime(2026, 1, 1),
      pages: const [
        ExamPage(elements: [
          ExamElement(
            id: 'question-with-side-labels',
            type: 'question',
            x: 58,
            y: 185,
            width: 475,
            height: 72,
            content: 'اكتب الإجابة الصحيحة عن السؤال الآتي.',
            fontSize: 16,
            sideLabelRight: 'السؤال الأول',
            sideLabelLeft: 'الدرجة الكاملة',
          ),
        ]),
      ],
    );

    await tester.pumpWidget(MaterialApp(
      home: ExamEditorPage(document: document),
    ));

    expect(find.text('السؤال الأول'), findsOneWidget);
    expect(find.text('الدرجة الكاملة'), findsOneWidget);
    expect(find.text('اكتب الإجابة الصحيحة عن السؤال الآتي.'), findsOneWidget);
    expect(
      find.byWidgetPredicate((widget) =>
        widget is Container &&
        widget.decoration is BoxDecoration &&
        (widget.decoration as BoxDecoration).color == const Color(0xFFE7F8FC)),
      findsNWidgets(2),
    );
  });

  testWidgets('long cyan side labels expand without clipping', (tester) async {
    final document = ExamDocument(
      id: 'long-side-label-test',
      title: 'اختبار النصوص الطويلة',
      subject: 'اللغة العربية',
      createdAt: DateTime(2026, 1, 1),
      pages: const [
        ExamPage(elements: [
          ExamElement(
            id: 'long-question-labels',
            type: 'question',
            x: 58,
            y: 185,
            width: 475,
            height: 92,
            content: 'اكتب الإجابة مع توضيح خطوات الحل.',
            fontSize: 16,
            sideLabelRight: 'السؤال الأول من الاختبار النهائي',
            sideLabelLeft: 'الدرجة الكاملة لهذا السؤال',
          ),
        ]),
      ],
    );

    await tester.pumpWidget(MaterialApp(
      home: ExamEditorPage(document: document),
    ));

    expect(find.text('السؤال الأول من الاختبار النهائي'), findsOneWidget);
    expect(find.text('الدرجة الكاملة لهذا السؤال'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

}
