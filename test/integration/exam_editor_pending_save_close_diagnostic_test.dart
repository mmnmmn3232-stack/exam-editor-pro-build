import 'dart:async';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy_material show ScaffoldMessenger, IconButton, Text;
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:professional_exam_editor/data/exam_database.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class _DelayedInsertDatabaseFactory implements DatabaseFactory {
  _DelayedInsertDatabaseFactory({
    required this.delegate,
    required this.insertStarted,
    required this.releaseInsert,
    required this.insertFinished,
  });

  final DatabaseFactory delegate;
  final Completer<void> insertStarted;
  final Completer<void> releaseInsert;
  final Completer<void> insertFinished;

  @override
  Future<Database> openDatabase(String path, {OpenDatabaseOptions? options}) async {
    final opened = await delegate.openDatabase(path, options: options);
    return _DelayedInsertDatabase(
      delegate: opened,
      insertStarted: insertStarted,
      releaseInsert: releaseInsert,
      insertFinished: insertFinished,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _DelayedInsertDatabase extends Database {
  _DelayedInsertDatabase({
    required this.delegate,
    required this.insertStarted,
    required this.releaseInsert,
    required this.insertFinished,
  });

  final Database delegate;
  final Completer<void> insertStarted;
  final Completer<void> releaseInsert;
  final Completer<void> insertFinished;

  @override
  String get path => delegate.path;

  @override
  bool get isOpen => delegate.isOpen;

  @override
  Database get database => this;

  @override
  Future<void> close() => delegate.close();

  @override
  Future<int> insert(
    String table,
    Map<String, Object?> values, {
    String? nullColumnHack,
    ConflictAlgorithm? conflictAlgorithm,
  }) async {
    if (!insertStarted.isCompleted) insertStarted.complete();
    try {
      await releaseInsert.future;
      return await delegate.insert(
        table,
        values,
        nullColumnHack: nullColumnHack,
        conflictAlgorithm: conflictAlgorithm,
      );
    } finally {
      if (!insertFinished.isCompleted) insertFinished.complete();
    }
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  setUpAll(sqfliteFfiInit);

  testWidgets(
    'close waits for a pending save and preserves the document',
    (tester) async {
      void trace(String event) {
        // print() is intentional: flutter test retains stdout even when a
        // widget test times out, allowing the exact stalled stage to be seen.
        // ignore: avoid_print
        print('[SAVE-CLOSE-DIAG] ${DateTime.now().toIso8601String()} $event');
      }

      trace('STAGE 01: TEST START');
      final directory = (await tester.runAsync(
        () => Directory.systemTemp.createTemp('pending-save-close-'),
      ))!;
      trace('STAGE 02: TEMP DIRECTORY CREATED');
      final path = p.join(directory.path, 'editor.db');
      final insertStarted = Completer<void>();
      final releaseInsert = Completer<void>();
      final insertFinished = Completer<void>();
      final delayedFactory = _DelayedInsertDatabaseFactory(
        delegate: databaseFactoryFfi,
        insertStarted: insertStarted,
        releaseInsert: releaseInsert,
        insertFinished: insertFinished,
      );
      final database = ExamDatabase.forTesting(
        factory: delayedFactory,
        databasePath: path,
      );
      var closeCompleted = false;
      Object? closeError;
      late Future<void> closeTask;

      try {
        trace('STAGE 03: EDITOR DATABASE OPEN START');
        await tester.runAsync(() => database.database);
        trace('STAGE 04: EDITOR DATABASE OPEN END');

        await tester.pumpWidget(MaterialApp(
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          supportedLocales: const [Locale('ar'), Locale('en')],
          locale: const Locale('ar'),
          // ignore: deprecated_member_use
          builder: (context, child) => MaterialUiCompatibilityBridge(
            child: legacy_material.ScaffoldMessenger(child: child!),
          ),
          home: Builder(
            builder: (context) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                Navigator.of(context).push<void>(
                  MaterialPageRoute<void>(
                    builder: (_) => ExamEditorPage(
                      document: ExamDocument(
                        id: 'pending-save-close-diagnostic',
                        title: 'تشخيص تداخل الحفظ والإغلاق',
                        subject: 'اختبار تشخيصي',
                        createdAt: DateTime.utc(2026, 11, 26),
                      ),
                      database: database,
                    ),
                  ),
                );
              });
              return const Scaffold();
            },
          ),
        ));
        trace('STAGE 05: ROOT WIDGET PUMPED');
        await tester.pump();
        trace('STAGE 06: NAVIGATION FRAME PUMPED');
        await tester.pump(const Duration(milliseconds: 350));
        await tester.pump();
        trace('STAGE 07: EDITOR PAGE SETTLED');

        trace('STAGE 08: TEST DATABASE WRITE GATE READY');
        trace('EDITOR SAVE ACTION START (UI REQUEST)');
        await tester.tap(find.byTooltip('حفظ'));
        await tester.pump();
        trace('EDITOR SAVE ACTION END (UI REQUEST)');

        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 150)),
        );
        trace('TEST DATABASE INSERT STARTED: ${insertStarted.isCompleted ? "YES" : "NO"}');
        expect(insertStarted.isCompleted, isTrue);
        trace('TEST DATABASE INSERT ENTERED AND IS HELD BY TEST GATE');
        await tester.pump();
        final saveButton = tester.widget<legacy_material.IconButton>(
          find.ancestor(
            of: find.byTooltip('حفظ'),
            matching: find.byType(legacy_material.IconButton),
          ),
        );
        final saveStillPending = saveButton.onPressed == null;
        trace('SAVE STILL PENDING BEFORE CLOSE: ${saveStillPending ? "YES" : "NO"}');
        expect(saveStillPending, isTrue);

        var closeWasPending = false;
        trace('ExamDatabase.close() START');
        await tester.runAsync(() async {
          closeTask = database.close().then((_) {
            closeCompleted = true;
            trace('ExamDatabase.close() END');
          }, onError: (Object error, StackTrace stackTrace) {
            closeError = error;
            trace('ExamDatabase.close() ERROR: $error');
          });

          await Future<void>.delayed(const Duration(milliseconds: 300));
          closeWasPending = !closeCompleted;
          trace('CLOSE STATUS WHILE TEST DATABASE INSERT IS HELD: ${closeWasPending ? "PENDING" : "COMPLETED"}');

          trace('TEST DATABASE WRITE GATE RELEASE START');
          releaseInsert.complete();
          trace('TEST DATABASE WRITE GATE RELEASED');
        });
        // Leave runAsync before awaiting close: the held SQLite Future resumes
        // through the widget test's fake-async zone after the gate is released.
        for (var attempt = 0; attempt < 10 && !closeCompleted && closeError == null; attempt++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 100)),
          );
          await tester.pump();
        }
        trace('TEST DATABASE WRITE GATE RELEASE END');
        expect(closeError, isNull);
        expect(closeCompleted, isTrue);
        await closeTask;
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 200)),
        );
        await tester.pump();
        trace('TEST DATABASE INSERT FUTURE FINISHED: ${insertFinished.isCompleted ? "YES" : "NO"}');
        final saveErrorFinder = find.textContaining('تعذر الحفظ');
        final saveSuccessFinder = find.text('تم حفظ الامتحان على الجهاز');
        final saveErrorVisible = tester.any(saveErrorFinder);
        final saveSuccessVisible = tester.any(saveSuccessFinder);
        final saveErrorText = saveErrorVisible
            ? tester.widget<legacy_material.Text>(saveErrorFinder).data
            : null;
        trace('SAVE FEEDBACK AFTER RELEASE: ${saveErrorVisible ? "ERROR" : saveSuccessVisible ? "SUCCESS" : "NONE"}');
        if (saveErrorText != null) trace('SAVE ERROR DETAIL: $saveErrorText');
        trace('REOPEN DATABASE START');
        final reopened = ExamDatabase.forTesting(
          factory: databaseFactoryFfi,
          databasePath: path,
        );
        try {
          final restored = await tester.runAsync(() => reopened.all());
          expect(restored, isNotNull);
          final restoredRows = restored!;
          trace('REOPENED DOCUMENT COUNT: ${restoredRows.length}');
          final documentFound = restoredRows.any(
            (row) => row.id == 'pending-save-close-diagnostic',
          );
          trace('REOPEN VERIFICATION: ${documentFound ? "SAVED DOCUMENT FOUND" : "SAVED DOCUMENT MISSING"}');
          // close must remain pending until the held insert completes; the
          // saved document must then survive closing and reopening SQLite.
          expect(closeWasPending, isTrue);
          expect(closeCompleted, isTrue);
          expect(saveStillPending, isTrue);
          expect(insertFinished.isCompleted, isTrue);
          expect(saveErrorVisible, isFalse);
          expect(saveSuccessVisible, isTrue);
          expect(documentFound, isTrue);
        } finally {
          await tester.runAsync(() => reopened.close());
        }
      } finally {
        if (!releaseInsert.isCompleted) releaseInsert.complete();
        if (!closeCompleted) {
          await tester.runAsync(() => database.close());
        }
        await tester.runAsync(() => directory.delete(recursive: true));
      }
    },
    timeout: const Timeout(Duration(seconds: 90)),
  );
}
