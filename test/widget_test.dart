// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/widgets/exam_paper_template.dart';
import 'package:professional_exam_editor/features/editor/question_side_panels.dart';
import 'package:professional_exam_editor/app/app_locale.dart';
import 'package:professional_exam_editor/widgets/exam_grade_grid.dart';

void main() {
  test('grade summary columns stay fixed after six question slots on every page', () {
    for (var page = 1; page <= 3; page++) {
      final labels = ExamGradeGridLayout.labelsForPage(
        page,
        totalPages: 3,
        questionCount: 18,
      );
      expect(labels[7], 'المجموع');
      expect(labels[8], 'الدرجة الكلية');
      expect(labels[6], ExamGradeGridLayout.ordinalWord((page - 1) * 6 + 6));
    }

    final pageOneValues = ExamGradeGridLayout.valuesForPage(
      1,
      totalPages: 2,
      questionGrades: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    );
    expect(pageOneValues[16], '21 درجات');
    expect(pageOneValues[17], '78 درجات');

    final pageTwoValues = ExamGradeGridLayout.valuesForPage(
      2,
      totalPages: 2,
      questionGrades: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    );
    expect(pageTwoValues[16], '57 درجات');
    expect(pageTwoValues[17], '78 درجات');
    expect(ExamGradeGridLayout.effectiveGradeCount(21, 1), 6);
    expect(ExamGradeGridLayout.effectiveGradeCount(21, 2), 12);
    expect(ExamGradeGridLayout.effectiveGradeCount(21, 3), 18);
  });


  testWidgets('editor renders the supplied Yemen A4 exam background', (tester) async {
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
    // Printed page artwork is a fixed image; editable text remains a foreground layer.
    expect(find.byType(CustomPaint), findsWidgets);
    expect(
      find.byWidgetPredicate((widget) =>
        widget is Image &&
        widget.image is AssetImage &&
        (widget.image as AssetImage).assetName ==
            'assets/images/official_exam_template_v2.png'),
      findsOneWidget,
      reason: 'The supplied official artwork must be used as the page background.',
    );
    // The bundled school logo is the default header logo unless the user
    // chooses a replacement image from the gallery.
    expect(find.byWidgetPredicate((widget) =>
      widget is Image && widget.image is AssetImage &&
      (widget.image as AssetImage).assetName == 'assets/images/school_logoV2.jpg'), findsOneWidget);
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


  testWidgets('lower strip labels follow application UI language independently of exam language', (tester) async {
    addTearDown(() => AppLocale.languageCode.value = 'ar');

    Future<String> renderLabel({required String uiLanguage, required bool englishExam}) async {
      AppLocale.languageCode.value = uiLanguage;
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 595,
            height: 842,
            child: ExamPaperTemplate(
              settings: const ExamSheetSettings(),
              subject: 'الرياضيات',
              pageNumber: 1,
              totalPages: 1,
              isEnglish: englishExam,
            ),
          ),
        ),
      ));
      final semantics = tester.widget<Semantics>(
        find.descendant(
          of: find.byType(ExamPaperTemplate),
          matching: find.byWidgetPredicate(
            (widget) => widget is Semantics &&
                widget.properties.label?.contains('أجب مستعينًا بالله') == true,
          ),
        ),
      );
      return semantics.properties.label ?? '';
    }

    final arabicUiEnglishExam = await renderLabel(
      uiLanguage: 'ar',
      englishExam: true,
    );
    expect(arabicUiEnglishExam, contains('السؤال'));
    expect(arabicUiEnglishExam, contains('الدرجة'));
    expect(
      arabicUiEnglishExam,
      contains('أجب مستعينًا بالله على جميع الأسئلة الآتية:'),
    );

    final englishUiArabicExam = await renderLabel(
      uiLanguage: 'en',
      englishExam: false,
    );
    expect(englishUiArabicExam, isNot(contains('السؤال')));
    expect(englishUiArabicExam, isNot(contains('الدرجة')));
    expect(
      englishUiArabicExam,
      contains('أجب مستعينًا بالله على جميع الأسئلة الآتية:'),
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

    expect(find.text('اكتب الإجابة الصحيحة عن السؤال الآتي.'), findsOneWidget);
    final panelPaint = tester.widget<CustomPaint>(
      find.byWidgetPredicate((widget) =>
          widget is CustomPaint &&
          widget.painter is QuestionSidePanelsPainter),
    );
    final panelPainter = panelPaint.painter as QuestionSidePanelsPainter;
    expect(panelPainter.visibleGroupCount, 1);
    expect(panelPainter.questions.single.sideLabelRight, 'السؤال الأول');
    expect(panelPainter.questions.single.sideLabelLeft, 'الدرجة الكاملة');
  });

}
