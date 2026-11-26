import 'dart:async';
import 'dart:io';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:professional_exam_editor/data/exam_database.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/features/editor/question_layout.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/widgets/exam_grade_grid.dart';
import 'package:professional_exam_editor/widgets/exam_paper_template.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  Future<T> traced<T>(
    String stage,
    Future<T> Function() action, {
    Duration timeout = const Duration(seconds: 25),
  }) async {
    debugPrint('[E1-TRACE] START $stage');
    try {
      final result = await action().timeout(
        timeout,
        onTimeout: () => throw TimeoutException(
          'E1 diagnostic stage timed out: $stage',
          timeout,
        ),
      );
      debugPrint('[E1-TRACE] END $stage');
      return result;
    } catch (error, stackTrace) {
      debugPrint('[E1-TRACE] FAIL $stage: $error');
      debugPrintStack(stackTrace: stackTrace);
      rethrow;
    }
  }

  Future<T> tracedReal<T>(
    WidgetTester tester,
    String stage,
    Future<T> Function() action, {
    Duration timeout = const Duration(seconds: 25),
  }) async {
    // Widget tests use FakeAsync by default. Run database I/O in the real
    // async zone so Future.timeout is backed by wall-clock time, not fake time.
    // Wrap the value in a non-null record: a successful Future<void> has a
    // null value, which must not be confused with runAsync returning null
    // because its callback failed.
    final result = await tester.runAsync<(T value,)>(
      () async => (await traced(stage, action, timeout: timeout),),
    );
    if (result == null) {
      throw TimeoutException('E1 real-time watchdog expired: $stage', timeout);
    }
    return result.$1;
  }

  Future<void> settle(WidgetTester tester, String stage) => traced(
    stage,
    () => tester.pumpAndSettle(),
  );

  late Directory directory;

  late ExamDatabase database;

  Future<List<ExamDocument>> tracedReadAll(
    WidgetTester tester, String stage) async {
    final connection = await tracedReal(
      tester,
      '$stage/open-connection',
      () => database.database,
    );
    final rows = await tracedReal(
      tester,
      '$stage/sqlite-query',
      () => connection.query('exams', orderBy: 'created_at DESC'),
    );
    return tracedReal(
      tester,
      '$stage/decode-rows',
      () async => rows.map(ExamDocument.fromMap).toList(),
    );
  }


  setUpAll(() {
    sqfliteFfiInit();
  });

  setUp(() async {
    directory = await traced(
      'setup/create-temp-directory',
      () => Directory.systemTemp.createTemp('exam-editor-ui-'),
    );
    database = ExamDatabase.forTesting(
      factory: databaseFactoryFfi,
      databasePath: p.join(directory.path, 'editor.db'),
    );
    debugPrint('[E1-TRACE] END setup/database-created');
  });

  tearDown(() async {
    await traced('teardown/database-close', () => database.close());
    await traced(
      'teardown/delete-temp-directory',
      () => directory.delete(recursive: true),
    );
  });

  ExamElement question(String id, int grade, double y) => ExamElement(
    id: 'element-$id',
    type: 'question',
    x: 58,
    y: y,
    width: 475,
    height: 54,
    content: 'محتوى $id',
    fontSize: 18,
    sideLabelLeft: grade.toString(),
    questionGroupId: id,
  );

  Future<void> reopenDatabase(WidgetTester tester) async {
    debugPrint('[E1-TRACE] START persistence/reopen-database');
    // Drain any UI-triggered quiet save before closing the SQLite connection.
    await tracedReal(tester, 'persistence/drain-pending-save', () => database.all());
    await tracedReal(tester, 'persistence/close-before-reopen', () => database.close());
    database = ExamDatabase.forTesting(
      factory: databaseFactoryFfi,
      databasePath: p.join(directory.path, 'editor.db'),
    );
    debugPrint('[E1-TRACE] END persistence/reopen-database');
  }

  Future<void> openEditor(
    WidgetTester tester,
    ExamDocument document,
  ) async {
    // Keep a stable host route underneath the editor. Popping the editor as a
    // normal Navigator route lets Flutter complete focus/IME teardown before
    // the test binding disposes the root widget tree.
    await traced('editor/open/pump-widget', () => tester.pumpWidget(MaterialApp(
      home: Builder(
        builder: (context) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Navigator.of(context).push<void>(
              MaterialPageRoute<void>(
                builder: (_) => ExamEditorPage(
                  document: document,
                  database: database,
                ),
              ),
            );
          });
          return const Scaffold();
        },
      ),
    )));
    await settle(tester, 'editor/open/initial-settle');
  }

  Future<void> closeEditor(WidgetTester tester, String stage) async {
    final editorContext = tester.element(find.byType(ExamEditorPage));
    final editorRoute = ModalRoute.of(editorContext);
    final navigator = Navigator.of(editorContext);
    debugPrint(
      '[E1-TRACE] $stage/route-before-pop '
      'route=${editorRoute.runtimeType} current=${editorRoute?.isCurrent} '
      'transition=${editorRoute?.transitionDuration} '
      'reverse=${editorRoute?.reverseTransitionDuration} '
      'animation=${editorRoute?.animation?.status} '
      'canPop=${navigator.canPop()} '
      'questionManager=${find.text('إدارة أسئلة الامتحان').evaluate().length}',
    );
    // Remove any active text caret so it cannot keep scheduling frames while
    // the route's reverse transition is being observed.
    FocusManager.instance.primaryFocus?.unfocus();
    await traced(
      '$stage/pop-editor-route',
      () async { navigator.pop(); },
    );
    // Use bounded frame advancement rather than pumpAndSettle: an active
    // TextField caret/IME can keep scheduling frames during route teardown.
    await traced('$stage/transition-frame-1', () => tester.pump());
    debugPrint(
      '[E1-TRACE] $stage/after-frame-1 '
      'routeCurrent=${editorRoute?.isCurrent} '
      'animation=${editorRoute?.animation?.status} '
      'value=${editorRoute?.animation?.value} '
      'editorCount=${find.byType(ExamEditorPage).evaluate().length}',
    );
    await traced(
      '$stage/transition-350ms',
      () => tester.pump(const Duration(milliseconds: 350)),
    );
    debugPrint(
      '[E1-TRACE] $stage/after-350ms '
      'routeCurrent=${editorRoute?.isCurrent} '
      'editorCount=${find.byType(ExamEditorPage).evaluate().length}',
    );
    await traced('$stage/transition-frame-2', () => tester.pump());
    debugPrint(
      '[E1-TRACE] $stage/after-frame-2 '
      'animation=${editorRoute?.animation?.status} '
      'value=${editorRoute?.animation?.value} '
      'editorCount=${find.byType(ExamEditorPage).evaluate().length}',
    );
    await traced('$stage/transition-extra-1000ms',
        () => tester.pump(const Duration(milliseconds: 1000)));
    debugPrint(
      '[E1-TRACE] $stage/after-extra-1000ms '
      'animation=${editorRoute?.animation?.status} '
      'value=${editorRoute?.animation?.value} '
      'editorCount=${find.byType(ExamEditorPage).evaluate().length}',
    );
    expect(find.byType(ExamEditorPage), findsNothing);
  }

  Future<void> addQuestion(
    WidgetTester tester, {
    required String text,
    required String grade,
  }) async {
    await traced('add-question/open-manager/tap', () => tester.tap(find.text('إدارة الأسئلة')));
    await settle(tester, 'add-question/open-manager/settle');
    await traced('add-question/tap-add', () => tester.tap(find.text('إضافة سؤال')));
    // The question editor requests autofocus, so the caret keeps scheduling
    // frames. Do not use pumpAndSettle here: advance only through the route
    // transition and the first stable layout frames.
    await traced('add-question/editor-first-frame/pump', () => tester.pump());
    await traced('add-question/editor-transition/350ms', () => tester.pump(const Duration(milliseconds: 350)));
    await traced('add-question/editor-layout/pump', () => tester.pump());

    final fields = find.byType(TextField);
    expect(fields, findsNWidgets(2));
    await traced('add-question/enter-grade', () => tester.enterText(fields.at(0), grade));
    await traced('add-question/enter-text', () => tester.enterText(fields.at(1), text));
    await traced('add-question/tap-save', () => tester.tap(find.text('حفظ السؤال')));
    // The editor is popped; bounded pumping also lets the queued persistence
    // callback and the returning route complete without relying on global
    // frame quiescence.
    await traced('add-question/return-route/pump-1', () => tester.pump());
    await traced('add-question/return-route/350ms', () => tester.pump(const Duration(milliseconds: 350)));
    await traced('add-question/return-route/pump-2', () => tester.pump());
    await settle(tester, 'add-question/return-route/settle');
  }

  test('concurrent database access shares one in-flight open', () async {
    final firstOpen = database.database;
    final secondOpen = database.database;
    expect(identical(firstOpen, secondOpen), isTrue,
        reason: 'Concurrent callers must share the same pending open Future.');
    final connections = await Future.wait([firstOpen, secondOpen]);
    expect(identical(connections[0], connections[1]), isTrue);
    final rows = await connections.first.query('exams');
    expect(rows, isEmpty);
  });

  testWidgets(
    'actual add and delete actions update question IDs, grade grid and persisted marks',
    (tester) async {
      final empty = ExamDocument(
        id: 'ui-add-delete',
        title: 'اختبار الإضافة والحذف',
        subject: 'الرياضيات',
        createdAt: DateTime.utc(2026, 11, 26),
      );
      await traced('test/open-editor', () => openEditor(tester, empty));

      // Acceptance item 1: no placeholder question cells in an empty exam.
      var grid = tester.widget<ExamPaperTemplate>(
        find.byType(ExamPaperTemplate),
      );
      expect(grid.questionIds, isEmpty);
      expect(grid.allQuestionIds, isEmpty);

      await traced(
        'test/add-first-question',
        () => addQuestion(tester, text: 'السؤال الأول المضاف', grade: '5'),
      );
      grid = tester.widget<ExamPaperTemplate>(find.byType(ExamPaperTemplate));
      expect(grid.questionIds, hasLength(1));
      expect(grid.allQuestionIds, hasLength(1));

      var saved = (await tracedReadAll(tester, 'persistence/read-after-first-add')).single;
      expect(saved.pages.expand((page) => page.elements)
          .where((element) => element.type == 'question'), hasLength(1));
      expect(saved.pages.single.elements.single.sideLabelLeft, '5');

      await traced(
        'test/add-second-question',
        () => addQuestion(tester, text: 'السؤال الثاني المضاف', grade: '7'),
      );
      grid = tester.widget<ExamPaperTemplate>(find.byType(ExamPaperTemplate));
      expect(grid.questionIds, hasLength(2));
      expect(grid.allQuestionIds, hasLength(2));
      saved = (await tracedReadAll(tester, 'persistence/read-after-second-add')).single;
      final addedQuestions = saved.pages
          .expand((page) => page.elements)
          .where((element) => element.type == 'question')
          .toList();
      expect(addedQuestions, hasLength(2));
      final secondId = addedQuestions.last.questionGroupId;
      expect(addedQuestions.map((element) => element.sideLabelLeft), ['5', '7']);

      await traced('delete/open-manager/tap', () => tester.tap(find.text('إدارة الأسئلة')));
      await settle(tester, 'delete/open-manager/settle');
      await traced('delete/tap-delete', () => tester.tap(find.byTooltip('حذف السؤال').first));
      await settle(tester, 'delete/confirm-and-settle');

      debugPrint('[E1-TRACE] START return-to-editor');
      await tester.pageBack();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pump();
      await settle(tester, 'return-to-editor/settle');
      debugPrint('[E1-TRACE] END return-to-editor');

      // Deleting one question must remove exactly its grade-grid cell.
      grid = tester.widget<ExamPaperTemplate>(find.byType(ExamPaperTemplate));
      expect(grid.questionIds, [secondId]);
      expect(grid.allQuestionIds, [secondId]);

      await traced('persistence/reopen', () => reopenDatabase(tester));
      saved = (await tracedReadAll(tester, 'persistence/read-after-reopen')).single;
      debugPrint('[E1-TRACE] CHECK read-after-reopen returned document');
      final remaining = saved.pages
          .expand((page) => page.elements)
          .where((element) => element.type == 'question')
          .toList();
      expect(remaining, hasLength(1));
      debugPrint('[E1-TRACE] CHECK remaining question count');
      expect(remaining.single.questionGroupId, secondId);
      debugPrint('[E1-TRACE] CHECK remaining question ID');
      expect(remaining.single.sideLabelLeft, '7');
      debugPrint('[E1-TRACE] CHECK persisted grade');

      debugPrint('[E1-TRACE] START grade-grid/create-finder-sync');
      final Finder templateFinder = find.byType(ExamPaperTemplate);
      debugPrint('[E1-TRACE] END grade-grid/create-finder-sync');

      debugPrint('[E1-TRACE] START grade-grid/enumerate-matches-sync');
      final templateElements = templateFinder.evaluate().toList();
      debugPrint(
        '[E1-TRACE] END grade-grid/enumerate-matches-sync '
        'count=${templateElements.length}',
      );
      debugPrint('[E1-TRACE] CHECK grade-grid matching element count');
      expect(templateElements, hasLength(1));

      debugPrint('[E1-TRACE] START grade-grid/extract-widget-sync');
      final template =
          templateElements.single.widget as ExamPaperTemplate;
      debugPrint('[E1-TRACE] END grade-grid/extract-widget-sync');

      debugPrint('[E1-TRACE] START grade-grid/extract-question-ids-sync');
      final questionIds = template.questionIds;
      debugPrint('[E1-TRACE] END grade-grid/extract-question-ids-sync');

      debugPrint(
        '[E1-TRACE] START grade-grid/extract-all-question-ids-sync',
      );
      final allQuestionIds = template.allQuestionIds;
      debugPrint(
        '[E1-TRACE] END grade-grid/extract-all-question-ids-sync',
      );

      debugPrint(
        '[E1-TRACE] START grade-grid/extract-question-grades-sync',
      );
      final questionGradesById = template.questionGradesById;
      debugPrint(
        '[E1-TRACE] END grade-grid/extract-question-grades-sync',
      );

      debugPrint('[E1-TRACE] START grade-grid/assert-source-values');
      expect(questionIds, [secondId]);
      expect(allQuestionIds, [secondId]);
      expect(questionGradesById[secondId], 7);
      debugPrint('[E1-TRACE] END grade-grid/assert-source-values');

      debugPrint('[E1-TRACE] START grade-grid/calculate-page-values-sync');
      final values = ExamGradeGridLayout.valuesForPage(
        1,
        totalPages: 1,
        questionIds: questionIds,
        allQuestionIds: allQuestionIds,
        questionGradesById: questionGradesById,
      );
      debugPrint('[E1-TRACE] END grade-grid/calculate-page-values-sync');
      debugPrint('[E1-TRACE] START grade-grid/assert-calculated-values');
      expect(values[10], '7');
      expect(values[17], '7 درجات');
      debugPrint('[E1-TRACE] END grade-grid/assert-calculated-values');

      await closeEditor(tester, 'test/cleanup');
    },
    tags: 'acceptance-item-1',
  );

  testWidgets(
    'reordering in the real question manager moves questions across pages and keeps marks by ID',
    (tester) async {
      tester.view.physicalSize = const Size(900, 1800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final initial = ExamDocument(
        id: 'ui-reorder-pages',
        title: 'اختبار إعادة الترتيب',
        subject: 'العلوم',
        createdAt: DateTime.utc(2026, 11, 26),
        pages: [
          ExamPage(elements: [
            question('q1', 2, 265.5),
            question('q2', 3, 337.5),
            question('q3', 4, 409.5),
            question('q4', 5, 481.5),
          ]),
          ExamPage(elements: [question('q5', 6, 265.5)]),
        ],
      );
      await openEditor(tester, initial);

      await tester.tap(find.text('إدارة الأسئلة'));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.drag_handle), findsNWidgets(5));

      await tester.drag(
        find.byIcon(Icons.drag_handle).last,
        const Offset(0, -550),
      );
      await tester.pumpAndSettle();

      await reopenDatabase(tester);
      final saved = (await tracedReal(
        tester,
        'reorder/read-after-reopen',
        () => database.all(),
      )).single;
      debugPrint('[E1-TRACE] reorder/page-count=${saved.pages.length} page-elements=${saved.pages.map((page) => page.elements.map((element) => '${element.type}:${element.questionGroupId ?? element.id}').toList()).toList()}');
      // The full Arabic ordinal is painted vertically in the side capsule.
      // Its measured width makes five questions occupy two physical pages.
      expect(saved.pages, hasLength(2));
      final ordered = saved.pages
          .expand((page) => page.elements)
          .where((element) => element.type == 'question')
          .toList();
      expect(ordered.map((element) => element.questionGroupId),
          ['q5', 'q1', 'q2', 'q3', 'q4']);
      expect(ordered.map((element) => element.sideLabelLeft),
          ['6', '2', '3', '4', '5']);
      expect(saved.pages[0].elements
          .where((element) => element.type == 'question')
          .map((element) => element.questionGroupId), ['q5', 'q1', 'q2']);
      expect(saved.pages[1].elements
          .where((element) => element.type == 'question')
          .map((element) => element.questionGroupId), ['q3', 'q4']);

      await tester.pageBack();
      await tester.pumpAndSettle();
      var template = tester.widget<ExamPaperTemplate>(
        find.byType(ExamPaperTemplate),
      );
      expect(template.questionIds, ['q5', 'q1', 'q2']);
      expect(template.questionOrdinals, [1, 2, 3]);
      expect(template.allQuestionIds, ['q5', 'q1', 'q2', 'q3', 'q4']);
      expect(template.questionGradesById,
          {'q5': 6, 'q1': 2, 'q2': 3, 'q3': 4, 'q4': 5});

      await tester.tap(find.text('الورقة 2'));
      await tester.pumpAndSettle();
      template = tester.widget<ExamPaperTemplate>(
        find.byType(ExamPaperTemplate),
      );
      expect(template.questionIds, ['q3', 'q4']);
      expect(template.questionOrdinals, [4, 5]);
      expect(template.questionGradesById,
          {'q5': 6, 'q1': 2, 'q2': 3, 'q3': 4, 'q4': 5});
      await closeEditor(tester, 'reorder/cleanup');
    },
    tags: 'exclude-reordering',
  );

  testWidgets(
    'editing a question to exceed remaining space moves the complete next question and syncs page totals',
    (tester) async {
      final initial = ExamDocument(
        id: 'ui-question-overflow',
        title: 'اختبار انتقال السؤال',
        subject: 'اللغة العربية',
        createdAt: DateTime.utc(2026, 11, 26),
        pages: [
          ExamPage(elements: [
            question('q1', 4, 265.5),
            question('q2', 6, 337.5),
          ]),
        ],
      );
      await openEditor(tester, initial);

      final shortHeight = QuestionLayout.measureHeight(
        'محتوى q2',
        18,
        maxWidth: 441,
        isBold: false,
        isItalic: false,
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.right,
      );
      double measuredHeight(int wordCount) =>
          QuestionLayout.measureHeight(
            List.filled(wordCount, 'سؤال').join(' '),
            18,
            maxWidth: 441,
            isBold: false,
            isItalic: false,
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
          );

      // Binary-search the smallest content length that no longer fits beside
      // q2, then inspect neighboring line-break boundaries for a valid
      // single-page question height. This keeps the widget test deterministic
      // and avoids repeatedly shaping hundreds of increasingly large strings.
      var low = 1;
      var high = 1200;
      while (low < high) {
        final middle = (low + high) ~/ 2;
        if (measuredHeight(middle) + shortHeight + 18 > 505) {
          high = middle;
        } else {
          low = middle + 1;
        }
      }

      String? longQuestion;
      for (final wordCount in {
        for (var candidate = low - 2; candidate <= low + 2; candidate++)
          if (candidate >= 1 && candidate <= 1200) candidate,
      }) {
        final candidate = List.filled(wordCount, 'سؤال').join(' ');
        final height = measuredHeight(wordCount);
        if (height < 497 && height + shortHeight + 18 > 505) {
          longQuestion = candidate;
          break;
        }
      }
      expect(longQuestion, isNotNull,
          reason: 'The fixture must create a valid question that fits alone but not beside q2.');

      await tester.tap(find.text('إدارة الأسئلة'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('تعديل السؤال').first);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).at(1), longQuestion!);
      await tester.tap(find.text('حفظ السؤال'));
      await tester.pumpAndSettle();

      await reopenDatabase(tester);
      final saved = (await tracedReal(
        tester,
        'overflow/read-after-reopen',
        () => database.all(),
      )).single;
      expect(saved.pages, hasLength(2));
      final firstPageQuestions = saved.pages[0].elements
          .where((element) => element.type == 'question')
          .toList();
      final secondPageQuestions = saved.pages[1].elements
          .where((element) => element.type == 'question')
          .toList();
      expect(firstPageQuestions.map((element) => element.questionGroupId), ['q1']);
      expect(secondPageQuestions.map((element) => element.questionGroupId), ['q2']);
      expect(secondPageQuestions.single.y, 265.5);
      expect(saved.pages.expand((page) => page.elements)
          .where((element) => element.questionGroupId == 'q2'), hasLength(1));
      expect(secondPageQuestions.single.sideLabelLeft, '6');

      // The edit action already closed the question manager before pushing
      // the question editor. Saving therefore returns directly to ExamEditorPage.
      final firstTemplate = tester.widget<ExamPaperTemplate>(
        find.byType(ExamPaperTemplate),
      );
      expect(firstTemplate.questionIds, ['q1']);
      expect(firstTemplate.questionGradesById['q1'], 4);
      expect(firstTemplate.allQuestionIds, ['q1', 'q2']);

      await tester.tap(find.text('الورقة 2'));
      await tester.pumpAndSettle();
      final secondTemplate = tester.widget<ExamPaperTemplate>(
        find.byType(ExamPaperTemplate),
      );
      expect(secondTemplate.questionIds, ['q2']);
      expect(secondTemplate.questionGradesById['q2'], 6);

      final secondPageValues = ExamGradeGridLayout.valuesForPage(
        2,
        totalPages: 2,
        questionIds: secondTemplate.questionIds,
        allQuestionIds: secondTemplate.allQuestionIds,
        questionGradesById: secondTemplate.questionGradesById,
      );
      expect(secondPageValues[10], '6');
      expect(secondPageValues[17], '10 درجات');
      await closeEditor(tester, 'overflow/cleanup');
    },
  );

  testWidgets(
    'a multi-segment logical question is kept indivisible through editor reflow and persistence',
    (tester) async {
      const logicalId = 'logical-multi-segment';
      final initial = ExamDocument(
        id: 'ui-multi-segment-reflow',
        title: 'اختبار السؤال متعدد المقاطع',
        subject: 'اللغة العربية',
        createdAt: DateTime.utc(2026, 11, 26),
        pages: [
          ExamPage(elements: [
            question('before', 4, 265.5),
            const ExamElement(
              id: 'logical-part-0',
              type: 'question',
              x: 58,
              y: 337.5,
              width: 475,
              height: 100,
              content: 'بداية السؤال متعدد المقاطع ',
              fontSize: 18,
              sideLabelRight: 'السؤال الثاني',
              sideLabelLeft: '8',
              questionGroupId: logicalId,
              segmentIndex: 0,
              segmentCount: 2,
            ),
          ]),
          ExamPage(elements: [
            const ExamElement(
              id: 'logical-part-1',
              type: 'question',
              x: 58,
              y: 265.5,
              width: 475,
              height: 100,
              content: 'وتكملة السؤال متعدد المقاطع',
              fontSize: 18,
              questionGroupId: logicalId,
              segmentIndex: 1,
              segmentCount: 2,
            ),
            question('after', 3, 337.5),
          ]),
        ],
      );
      await openEditor(tester, initial);

      // The source document contains two persisted fragments on two pages,
      // but the question manager must expose one logical question for them.
      await tester.tap(find.text('إدارة الأسئلة'));
      await tester.pumpAndSettle();
      expect(find.text('تعديل السؤال'), findsNWidgets(3));
      await tester.tap(find.text('تعديل السؤال').at(1));
      await tester.pumpAndSettle();

      double measuredHeight(int wordCount) => QuestionLayout.measureHeight(
        List.filled(wordCount, 'سؤال').join(' '),
        18,
        maxWidth: 441,
        isBold: false,
        isItalic: false,
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.right,
      );
      var low = 1;
      var high = 1200;
      while (low < high) {
        final middle = (low + high) ~/ 2;
        if (measuredHeight(middle) > 450) {
          high = middle;
        } else {
          low = middle + 1;
        }
      }
      String? expandedText;
      for (var count = low - 2; count <= low + 2; count++) {
        if (count < 1 || count > 1200) continue;
        final candidate = List.filled(count, 'سؤال').join(' ');
        final height = measuredHeight(count);
        if (height > 433 && height < 497) {
          expandedText = candidate;
          break;
        }
      }
      expect(expandedText, isNotNull,
          reason: 'The edited logical question must exceed page-one remaining space but fit on a full page.');

      // The editor is initialized with the concatenation of both source
      // fragments. Replacing it with a long body forces the logical question
      // to move as a whole to page two.
      await tester.enterText(find.byType(TextField).at(1), expandedText!);
      await tester.tap(find.text('حفظ السؤال'));
      await tester.pumpAndSettle();

      await reopenDatabase(tester);
      final saved = (await tracedReal(
        tester,
        'multi-segment/read-after-reopen',
        () => database.all(),
      )).single;
      expect(saved.pages, hasLength(3));
      final allQuestionElements = saved.pages
          .expand((page) => page.elements)
          .where((element) => element.type == 'question')
          .toList();
      final logicalParts = allQuestionElements
          .where((element) => element.questionGroupId == logicalId)
          .toList();

      // Reflow must not leave a continuation on another page. The current
      // editor normalizes the edited logical question to one complete segment.
      expect(logicalParts, hasLength(1));
      expect(logicalParts.single.segmentIndex, 0);
      expect(logicalParts.single.segmentCount, 1);
      expect(logicalParts.single.content, expandedText);
      expect(logicalParts.single.sideLabelLeft, '8');
      expect(saved.pages[1].elements, contains(logicalParts.single));
      expect(saved.pages[0].elements
          .where((element) => element.questionGroupId == logicalId), isEmpty);
      expect(saved.pages[2].elements
          .where((element) => element.questionGroupId == logicalId), isEmpty);

      // The question is represented once in the logical question/grade grid.
      await tester.tap(find.text('الورقة 2'));
      await tester.pumpAndSettle();
      final pageTwoTemplate = tester.widget<ExamPaperTemplate>(
        find.byType(ExamPaperTemplate),
      );
      expect(pageTwoTemplate.questionIds, [logicalId]);
      expect(pageTwoTemplate.allQuestionIds, ['before', logicalId, 'after']);
      expect(pageTwoTemplate.questionGradesById[logicalId], 8);

      await closeEditor(tester, 'multi-segment/cleanup');
    },
  );

}
