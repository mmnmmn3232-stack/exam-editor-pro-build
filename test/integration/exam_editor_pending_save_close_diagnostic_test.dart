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

void main() {
  setUpAll(sqfliteFfiInit);

  testWidgets(
    'diagnostic: editor save is requested while SQLite is locked, then close is requested',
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
      final database = ExamDatabase.forTesting(
        factory: databaseFactoryFfi,
        databasePath: path,
      );
      Database? blocker;
      Database? editorConnection;
      var closeCompleted = false;

      try {
        trace('STAGE 03: EDITOR DATABASE OPEN START');
        editorConnection = (await tester.runAsync(() => database.database))!;
        final busyTimeout = await tester.runAsync(() async {
          await editorConnection!.execute('PRAGMA busy_timeout = 5000');
          final rows = await editorConnection!.rawQuery('PRAGMA busy_timeout');
          return rows.single.values.first;
        });
        trace('EDITOR SQLITE BUSY TIMEOUT: $busyTimeout ms');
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

        trace('STAGE 08: BLOCKER CONNECTION OPEN START');
        blocker = await tester.runAsync(
          () => databaseFactoryFfi.openDatabase(
            path,
            options: OpenDatabaseOptions(singleInstance: false),
          ),
        );
        trace('STAGE 09: BLOCKER CONNECTION OPEN END');
        final blockerIsIndependent = !identical(editorConnection, blocker);
        trace('BLOCKER CONNECTION IS INDEPENDENT: ${blockerIsIndependent ? "YES" : "NO"}');
        expect(blockerIsIndependent, isTrue);
        await tester.runAsync(() async {
          await blocker!.execute('BEGIN EXCLUSIVE');
        });
        trace('STAGE 10: SQLITE EXCLUSIVE LOCK ACQUIRED');

        trace('EDITOR SAVE ACTION START (UI REQUEST)');
        await tester.tap(find.byTooltip('حفظ'));
        await tester.pump();
        trace('EDITOR SAVE ACTION END (UI REQUEST)');

        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 300)),
        );
        await tester.pump();
        final saveButton = tester.widget<legacy_material.IconButton>(
          find.ancestor(
            of: find.byTooltip('حفظ'),
            matching: find.byType(legacy_material.IconButton),
          ),
        );
        final saveStillPending = saveButton.onPressed == null;
        final saveErrorFinder = find.textContaining('تعذر الحفظ');
        final saveSuccessFinder = find.text('تم حفظ الامتحان على الجهاز');
        final saveErrorVisible = tester.any(saveErrorFinder);
        final saveSuccessVisible = tester.any(saveSuccessFinder);
        final saveErrorText = saveErrorVisible
            ? tester.widget<legacy_material.Text>(saveErrorFinder).data
            : null;
        trace('SAVE STILL PENDING BEFORE CLOSE: ${saveStillPending ? "YES" : "NO"}');
        trace('SAVE FEEDBACK: ${saveErrorVisible ? "ERROR" : saveSuccessVisible ? "SUCCESS" : "NONE"}');
        if (saveErrorText != null) trace('SAVE ERROR DETAIL: $saveErrorText');

        var closeWasPending = false;
        trace('ExamDatabase.close() START');
        await tester.runAsync(() async {
          final closeTask = database.close().then((_) {
            closeCompleted = true;
            trace('ExamDatabase.close() END');
          });

          await Future<void>.delayed(const Duration(milliseconds: 300));
          closeWasPending = !closeCompleted;
          trace('CLOSE STATUS WHILE EXCLUSIVE LOCK HELD: ${closeWasPending ? "PENDING" : "COMPLETED"}');

          trace('SQLITE EXCLUSIVE LOCK RELEASE START');
          await blocker!.execute('ROLLBACK');
          await blocker!.close();
          blocker = null;
          trace('SQLITE EXCLUSIVE LOCK RELEASE END');

          await closeTask;
        });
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
          expect(closeWasPending, isTrue);
          expect(closeCompleted, isTrue);
          expect(saveStillPending, isTrue);
          expect(documentFound, isTrue);
        } finally {
          await tester.runAsync(() => reopened.close());
        }
      } finally {
        if (blocker != null) {
          await tester.runAsync(() async {
            try {
              await blocker!.execute('ROLLBACK');
            } catch (_) {}
            await blocker!.close();
          });
        }
        if (!closeCompleted) {
          await tester.runAsync(() => database.close());
        }
        await tester.runAsync(() => directory.delete(recursive: true));
      }
    },
    timeout: const Timeout(Duration(seconds: 90)),
  );
}
