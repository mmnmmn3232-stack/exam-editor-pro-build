import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:professional_exam_editor/app/app_theme.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/features/editor/widgets/noon_content_editor_shell.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
  Future<void> pumpRoutedShell(
    WidgetTester tester, {
    required Widget shell,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context)
                      .push<void>(MaterialPageRoute(builder: (_) => shell));
                },
                child: const Text('فتح المحرر'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('فتح المحرر'));
    await tester.pumpAndSettle();
  }

  Future<void> openQuestionEditor(
    WidgetTester tester, {
    String language = 'ar',
  }) async {
    final document = ExamDocument(
      id: 'shell-test-$language',
      title: 'اختبار المحرر',
      subject: 'الرياضيات',
      createdAt: DateTime(2026, 12, 31),
      examLanguage: language,
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        builder: (context, child) =>
            // ignore: deprecated_member_use
            MaterialUiCompatibilityBridge(child: child!),
        home: ExamEditorPage(document: document),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('إدارة الأسئلة'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('إضافة سؤال'));
    await tester.pumpAndSettle();
  }

  group('NoonContentEditorShell', () {
    testWidgets(
      'uses #F4F6FA background, RTL chrome, and document content dir',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: NoonContentEditorShell(
              title: 'محرر تجريبي',
              contentDirection: TextDirection.ltr,
              errorText: 'خطأ تجريبي',
              onSave: () {},
              toolbar: const Text('أدوات'),
              body: const Text('English body'),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
        expect(scaffold.backgroundColor, const Color(0xFFF4F6FA));

        expect(
          Directionality.of(tester.element(find.text('محرر تجريبي'))),
          TextDirection.rtl,
        );
        expect(
          Directionality.of(tester.element(find.text('خطأ تجريبي'))),
          TextDirection.rtl,
        );
        expect(
          Directionality.of(tester.element(find.text('أدوات'))),
          TextDirection.rtl,
        );
        expect(
          Directionality.of(tester.element(find.text('English body'))),
          TextDirection.ltr,
        );
      },
    );

    testWidgets('hides error banner when errorText is null or whitespace', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: NoonContentEditorShell(
            title: 'محرر',
            errorText: '   ',
            onSave: () {},
            body: const Text('محتوى'),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.error_outline), findsNothing);
    });

    testWidgets('closes immediately without dialog when not dirty', (
      tester,
    ) async {
      await pumpRoutedShell(
        tester,
        shell: NoonContentEditorShell(
          title: 'محرر نظيف',
          isDirty: false,
          onSave: () {},
          body: const Text('محتوى'),
        ),
      );

      await tester.tap(find.byTooltip('إلغاء'));
      await tester.pumpAndSettle();

      expect(find.text('تأكيد الإلغاء'), findsNothing);
      expect(find.text('فتح المحرر'), findsOneWidget);
    });

    testWidgets('system back closes immediately when not dirty', (
      tester,
    ) async {
      await pumpRoutedShell(
        tester,
        shell: NoonContentEditorShell(
          title: 'محرر نظيف',
          isDirty: false,
          onSave: () {},
          body: const Text('محتوى'),
        ),
      );

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      expect(find.text('تأكيد الإلغاء'), findsNothing);
      expect(find.text('فتح المحرر'), findsOneWidget);
    });

    testWidgets('guards dirty close button with confirmation dialog', (
      tester,
    ) async {
      await pumpRoutedShell(
        tester,
        shell: NoonContentEditorShell(
          title: 'محرر معدل',
          isDirty: true,
          onSave: () {},
          body: const Text('محتوى'),
        ),
      );

      await tester.tap(find.byTooltip('إلغاء'));
      await tester.pumpAndSettle();

      expect(find.text('تأكيد الإلغاء'), findsOneWidget);
      await tester.tap(find.text('متابعة التحرير'));
      await tester.pumpAndSettle();

      expect(find.text('محرر معدل'), findsOneWidget);

      await tester.tap(find.byTooltip('إلغاء'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('إلغاء التعديلات'));
      await tester.pumpAndSettle();

      expect(find.text('فتح المحرر'), findsOneWidget);
    });

    testWidgets('blocks dirty system back via PopScope until confirmed', (
      tester,
    ) async {
      await pumpRoutedShell(
        tester,
        shell: NoonContentEditorShell(
          title: 'محرر معدل',
          isDirty: true,
          onSave: () {},
          body: const Text('محتوى'),
        ),
      );

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      expect(find.text('تأكيد الإلغاء'), findsOneWidget);
      await tester.tap(find.text('متابعة التحرير'));
      await tester.pumpAndSettle();
      expect(find.text('محرر معدل'), findsOneWidget);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await tester.tap(find.text('إلغاء التعديلات'));
      await tester.pumpAndSettle();
      expect(find.text('فتح المحرر'), findsOneWidget);
    });

    testWidgets(
      'confirms save before invoking onSave and supports null onSave',
      (tester) async {
        var saveCount = 0;

        await tester.pumpWidget(
          MaterialApp(
            home: NoonContentEditorShell(
              title: 'محرر',
              saveConfirmMessage: 'هل تريد حفظ التغييرات؟',
              onSave: () => saveCount++,
              body: const Text('محتوى'),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('حفظ'));
        await tester.pumpAndSettle();
        expect(find.text('تأكيد الحفظ'), findsOneWidget);
        await tester.tap(find.text('رجوع'));
        await tester.pumpAndSettle();
        expect(saveCount, 0);

        await tester.tap(find.byTooltip('حفظ'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('حفظ'));
        await tester.pumpAndSettle();
        expect(saveCount, 1);

        await tester.pumpWidget(
          const MaterialApp(
            home: NoonContentEditorShell(
              title: 'معطل',
              onSave: null,
              body: Text('محتوى'),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final saveButton = tester.widget<IconButton>(
          find.ancestor(
            of: find.byIcon(Icons.check),
            matching: find.byType(IconButton),
          ),
        );
        expect(saveButton.onPressed, isNull);
      },
    );
  });


    testWidgets('locks save and close actions until async save completes', (
      tester,
    ) async {
      final saveCompleter = Completer<void>();
      var saveCount = 0;

      await pumpRoutedShell(
        tester,
        shell: NoonContentEditorShell(
          title: 'محرر أثناء الحفظ',
          isDirty: true,
          confirmSave: false,
          onSave: () {
            saveCount++;
            return saveCompleter.future;
          },
          body: const Text('المحتوى غير المحفوظ'),
        ),
      );

      await tester.tap(find.byTooltip('حفظ'));
      await tester.pump();
      expect(saveCount, 1);

      final saveButton = tester.widget<IconButton>(
        find.ancestor(
          of: find.byIcon(Icons.check),
          matching: find.byType(IconButton),
        ),
      );
      final closeButton = tester.widget<IconButton>(
        find.ancestor(
          of: find.byIcon(Icons.close),
          matching: find.byType(IconButton),
        ),
      );
      expect(saveButton.onPressed, isNull);
      expect(closeButton.onPressed, isNull);

      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(find.text('محرر أثناء الحفظ'), findsOneWidget);
      expect(find.text('تأكيد الإلغاء'), findsNothing);

      await tester.tap(find.byTooltip('حفظ'), warnIfMissed: false);
      expect(saveCount, 1);

      saveCompleter.complete();
      await tester.pumpAndSettle();

      final reenabledSaveButton = tester.widget<IconButton>(
        find.ancestor(
          of: find.byIcon(Icons.check),
          matching: find.byType(IconButton),
        ),
      );
      expect(reenabledSaveButton.onPressed, isNotNull);
      expect(find.text('المحتوى غير المحفوظ'), findsOneWidget);
    });

    testWidgets('keeps editor open and reports async save failures', (
      tester,
    ) async {
      final previousErrorHandler = FlutterError.onError;
      final reportedErrors = <FlutterErrorDetails>[];
      FlutterError.onError = reportedErrors.add;
      addTearDown(() => FlutterError.onError = previousErrorHandler);

      await tester.pumpWidget(
        MaterialApp(
          home: NoonContentEditorShell(
            title: 'محرر فشل الحفظ',
            confirmSave: false,
            onSave: () async {
              throw StateError('save failed');
            },
            body: const Text('تبقى التعديلات'),
          ),
        ),
      );

      await tester.tap(find.byTooltip('حفظ'));
      await tester.pump();
      await tester.pump();

      expect(find.text('محرر فشل الحفظ'), findsOneWidget);
      expect(find.text('تبقى التعديلات'), findsOneWidget);
      expect(reportedErrors, hasLength(1));
      expect(reportedErrors.single.exception, isA<StateError>());
      expect(
        tester.widget<IconButton>(
          find.ancestor(
            of: find.byIcon(Icons.check),
            matching: find.byType(IconButton),
          ),
        ).onPressed,
        isNotNull,
      );
    });

  group('_QuestionEditorPage via NoonContentEditorShell', () {
    testWidgets('renders inside shell, tracks dirty state, and saves edits', (
      tester,
    ) async {
      await openQuestionEditor(tester);

      expect(find.byType(NoonContentEditorShell), findsOneWidget);

      final imageButton = tester.widget<IconButton>(
        find.ancestor(
          of: find.byIcon(Icons.image_outlined),
          matching: find.byType(IconButton),
        ),
      );
      expect(imageButton.tooltip, 'إضافة صورة (قريبًا)');
      expect(imageButton.onPressed, isNull);

      // Clean close pops back to the editor page without dialog.
      await tester.tap(find.byTooltip('إلغاء'));
      await tester.pumpAndSettle();
      expect(find.text('تأكيد الإلغاء'), findsNothing);
      expect(find.text('إدارة الأسئلة'), findsOneWidget);

      // Re-open, edit text and formatting, verify dirty guard.
      await tester.tap(find.text('إدارة الأسئلة'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('إضافة سؤال'));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.widgetWithText(TextField, 'اكتب نص السؤال هنا...'),
        'ما ناتج ٢ + ٢؟',
      );
      await tester.pump();
      await tester.tap(find.byTooltip('عريض'));
      await tester.tap(find.byTooltip('مائل'));
      await tester.tap(find.byTooltip('توسيط'));
      await tester.tap(find.byIcon(Icons.add));
      await tester.enterText(find.widgetWithText(TextField, 'الدرجة'), '5');
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('إلغاء'));
      await tester.pumpAndSettle();
      expect(find.text('تأكيد الإلغاء'), findsOneWidget);
      await tester.tap(find.text('متابعة التحرير'));
      await tester.pumpAndSettle();

      // Confirm save preserves question editor message and returns to editor.
      await tester.tap(find.byTooltip('حفظ'));
      await tester.pumpAndSettle();
      expect(find.text('تأكيد الحفظ'), findsOneWidget);
      expect(find.text('هل تريد حفظ التعديلات على السؤال؟'), findsOneWidget);
      await tester.tap(find.text('حفظ'));
      await tester.pumpAndSettle();

      expect(find.byType(NoonContentEditorShell), findsNothing);
      final scaffoldContext = tester.element(find.byType(Scaffold).first);
      ScaffoldMessenger.of(scaffoldContext).clearSnackBars();
      await tester.pumpAndSettle();
      await tester.tap(find.text('إدارة الأسئلة'));
      await tester.pumpAndSettle();
      expect(find.text('ما ناتج ٢ + ٢؟'), findsOneWidget);
    });

    testWidgets('keeps chrome RTL and body LTR for English exam documents', (
      tester,
    ) async {
      await openQuestionEditor(tester, language: 'en');

      expect(
        Directionality.of(tester.element(find.text('تحرير السؤال'))),
        TextDirection.rtl,
      );
      expect(
        Directionality.of(tester.element(find.byTooltip('عريض'))),
        TextDirection.rtl,
      );
      expect(
        Directionality.of(
          tester.element(
            find.widgetWithText(TextField, 'Enter question text...'),
          ),
        ),
        TextDirection.ltr,
      );
    });
  });
}
