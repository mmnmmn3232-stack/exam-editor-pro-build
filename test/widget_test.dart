// ignore_for_file: deprecated_member_use
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as material;
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/features/editor/exam_management_pages.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/widgets/exam_paper_template.dart';
import 'package:professional_exam_editor/widgets/samsung_style_date_picker.dart';
import 'package:professional_exam_editor/features/editor/question_side_panels.dart';

void main() {
  testWidgets('editor renders the supplied Yemen A4 exam background', (tester) async {
    final document = ExamDocument(
      id: 'test-exam',
      title: 'اختبار تجريبي',
      subject: 'الرياضيات',
      createdAt: DateTime(2026, 1, 1),
    );

    await tester.pumpWidget(MaterialApp(
      builder: (context, child) => material.MaterialUiCompatibilityBridge(child: child!),
      home: ExamEditorPage(document: document),
    ));

    // The editor toolbar intentionally shows the concise subject/grade title;
    // the full exam title remains in the home screen and exported PDF.
    expect(find.text('الرياضيات'), findsOneWidget);
    expect(find.text('اختبار تجريبي'), findsNothing);
    expect(find.text('إدارة الأسئلة'), findsOneWidget);
    expect(find.text('تنسيق الورقة'), findsOneWidget);
    expect(find.byTooltip('إدارة الأوراق'), findsOneWidget);
    // Printed page artwork is a fixed image; editable text remains a foreground layer.
    expect(find.byType(CustomPaint), findsWidgets);
    expect(
      find.byWidgetPredicate((widget) =>
        widget is material.Image &&
        widget.image is AssetImage &&
        (widget.image as AssetImage).assetName ==
            'assets/images/official_exam_template_v2.png'),
      findsOneWidget,
      reason: 'The supplied official artwork must be used as the page background.',
    );
    // The bundled school logo is the default header logo unless the user
    // chooses a replacement image from the gallery.
    expect(find.byWidgetPredicate((widget) =>
      widget is material.Image && widget.image is AssetImage &&
      (widget.image as AssetImage).assetName == 'assets/images/school_logoV2.jpg'), findsOneWidget);
  });
  testWidgets('exam template applies every editable heading field', (tester) async {
    const settings = ExamSheetSettings(
      headerLines: ['الجمهورية اليمنية', 'وزارة الاختبار', 'مدرسة التحقق'],
      lowerStripQuestionLabel: 'مربع السؤال المخصص',
      lowerStripGradeLabel: 'مربع الدرجة المخصص',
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
      builder: (context, child) => material.MaterialUiCompatibilityBridge(child: child!),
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
      'مربع السؤال المخصص',
      'مربع الدرجة المخصص',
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
    expect(semanticsWidget.properties.label, contains('مربع السؤال المخصص'));
    expect(semanticsWidget.properties.label, contains('مربع الدرجة المخصص'));
    expect(semanticsWidget.properties.label, isNot(contains('اسم الطالب')));
  });


  testWidgets('exam template uses the default instruction when the saved value is empty', (tester) async {
    const settings = ExamSheetSettings(instruction: '');

    await tester.pumpWidget(MaterialApp(
      builder: (context, child) => material.MaterialUiCompatibilityBridge(child: child!),
      home: Scaffold(
        body: SizedBox(
          width: 595,
          height: 842,
          child: ExamPaperTemplate(
            settings: settings,
            subject: 'الرياضيات',
            pageNumber: 1,
            totalPages: 1,
          ),
        ),
      ),
    ));

    final semantics = tester.widget<Semantics>(
      find.descendant(
        of: find.byType(ExamPaperTemplate),
        matching: find.byWidgetPredicate(
          (widget) => widget is Semantics &&
              widget.properties.label?.contains('أجب مستعينًا بالله على جميع الأسئلة الآتية:') == true,
        ),
      ),
    );
    expect(
      semantics.properties.label,
      contains('أجب مستعينًا بالله على جميع الأسئلة الآتية:'),
    );
  });

  testWidgets('final page footer shows the success message', (tester) async {
    await tester.pumpWidget(MaterialApp(
      builder: (context, child) => material.MaterialUiCompatibilityBridge(child: child!),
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
      builder: (context, child) => material.MaterialUiCompatibilityBridge(child: child!),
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

  testWidgets('date picker calendar and wheel modes keep actions above system safe area', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: 24);
    await tester.pumpWidget(MaterialApp(
      builder: (context, child) => material.MaterialUiCompatibilityBridge(child: child!),
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () => showSamsungStyleDatePicker(
                context: context,
                initialDate: DateTime(2026, 12, 24),
                firstDate: DateTime(2026, 1, 1),
                lastDate: DateTime(2030, 12, 31),
              ),
              child: const Text('Open date picker'),
            ),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('Open date picker'));
    await tester.pumpAndSettle();
    expect(find.text('تم'), findsOneWidget);
    expect(find.text('إلغاء'), findsOneWidget);
    final confirmRect = tester.getRect(find.text('تم'));
    expect(confirmRect.bottom, lessThanOrEqualTo(776));
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('ديسمبر 2026'));
    await tester.pumpAndSettle();
    expect(find.text('تم'), findsOneWidget);
    expect(find.text('إلغاء'), findsOneWidget);
    expect(tester.takeException(), isNull);
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
    tester.view.resetViewPadding();
  });


  testWidgets('date picker respects top and bottom safe areas on a compact viewport', (tester) async {
    tester.view.physicalSize = const Size(400, 360);
    tester.view.devicePixelRatio = 1;
    const safeInsets = FakeViewPadding(
      top: 48,
      bottom: 24,
    );
    // SafeArea reads MediaQuery.padding, which comes from FlutterView.padding.
    // Set both independently in TestFlutterView so the simulated system insets
    // are consistent instead of retaining the test view's default padding.
    tester.view.viewPadding = safeInsets;
    tester.view.padding = safeInsets;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      tester.view.resetViewPadding();
      tester.view.resetPadding();
    });

    await tester.pumpWidget(MaterialApp(
      builder: (context, child) => material.MaterialUiCompatibilityBridge(child: child!),
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () => showSamsungStyleDatePicker(
                context: context,
                initialDate: DateTime(2026, 12, 24),
                firstDate: DateTime(2026, 1, 1),
                lastDate: DateTime(2030, 12, 31),
              ),
              child: const Text('Open date picker'),
            ),
          ),
        ),
      ),
    ));

    await tester.tap(find.text('Open date picker'));
    await tester.pumpAndSettle();

    // Target the date picker's outer sheet container, not an arbitrary
    // ancestor (the nearest Container may be an internal footer element).
    final sheet = find.byWidgetPredicate((widget) {
      if (widget is! Container) return false;
      final decoration = widget.decoration;
      return widget.padding == const EdgeInsets.fromLTRB(12, 12, 12, 8) &&
          decoration is BoxDecoration &&
          decoration.borderRadius == const BorderRadius.vertical(
            top: Radius.circular(32),
            bottom: Radius.circular(32),
          );
    });
    expect(sheet, findsOneWidget);
    final sheetRect = tester.getRect(sheet);
    expect(sheetRect.top, greaterThanOrEqualTo(48));
    expect(sheetRect.bottom, lessThanOrEqualTo(336));
    expect(tester.takeException(), isNull);
  });


  testWidgets('question management page labels an exam document correctly', (tester) async {
    await tester.pumpWidget(MaterialApp(
      builder: (context, child) => material.MaterialUiCompatibilityBridge(child: child!),
      home: ExamQuestionsPage(
        questions: const <ExamElement>[],
        documentType: 'exam',
        onEdit: (_) {},
        onDelete: (_) async => true,
        onReorder: (_) async => true,
        onAdd: () {},
      ),
    ));

    expect(find.text('إدارة أسئلة الامتحان'), findsOneWidget);
    expect(find.text('إدارة أسئلة الاختبار'), findsNothing);
  });

  testWidgets('question management page labels a test document correctly', (tester) async {
    await tester.pumpWidget(MaterialApp(
      builder: (context, child) => material.MaterialUiCompatibilityBridge(child: child!),
      home: ExamQuestionsPage(
        questions: const <ExamElement>[],
        documentType: 'test',
        onEdit: (_) {},
        onDelete: (_) async => true,
        onReorder: (_) async => true,
        onAdd: () {},
      ),
    ));

    expect(find.text('إدارة أسئلة الاختبار'), findsOneWidget);
    expect(find.text('إدارة أسئلة الامتحان'), findsNothing);
  });

  testWidgets('new settings page opens the legacy Samsung date picker through the compatibility bridge', (tester) async {
    await tester.pumpWidget(MaterialApp(
      builder: (context, child) => material.MaterialUiCompatibilityBridge(child: child!),
      home: ExamSheetSettingsPage(
        initial: const ExamSheetSettings(),
        onPickLogo: () {},
        onRemoveLogo: () {},
        questionCount: 0,
        pageCount: 1,
      ),
    ));

    await tester.tap(find.text('تاريخ الامتحان'));
    await tester.pumpAndSettle();

    expect(find.text('تم'), findsOneWidget);
    expect(find.text('إلغاء'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
