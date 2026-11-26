import 'dart:io';

import 'package:flutter/material.dart';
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
      final directory =
          await Directory.systemTemp.createTemp('pending-save-close-');
      final path = p.join(directory.path, 'editor.db');
      final database = ExamDatabase.forTesting(
        factory: databaseFactoryFfi,
        databasePath: path,
      );
      Database? blocker;
      var closeCompleted = false;

      void trace(String event) {
        debugPrint(
          '[SAVE-CLOSE-DIAG] ${DateTime.now().toIso8601String()} $event',
        );
      }

      try {
        // Open the editor's own connection before taking the external lock.
        await tester.runAsync(() => database.database);
        await tester.pumpWidget(MaterialApp(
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
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 350));
        await tester.pump();

        // A second SQLite connection holds an exclusive write lock. This
        // delays the editor's real INSERT without changing production code.
        blocker = await tester.runAsync(
          () => databaseFactoryFfi.openDatabase(path),
        );
        await tester.runAsync(() async {
          await blocker!.execute('BEGIN EXCLUSIVE');
        });
        trace('SQLITE EXCLUSIVE LOCK ACQUIRED');

        // This is the real Save action in the editor UI. The timestamp marks
        // the UI request; the INSERT's internal start/end are not exposed by
        // ExamDatabase and are therefore not falsely claimed as measured.
        trace('EDITOR SAVE ACTION START (UI REQUEST)');
        await tester.tap(find.byTooltip('حفظ'));
        await tester.pump();
        trace('EDITOR SAVE ACTION END (UI REQUEST)');

        trace('ExamDatabase.close() START');
        final closeTask = tester.runAsync(() async {
          await database.close();
          closeCompleted = true;
          trace('ExamDatabase.close() END');
        });

        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 300)),
        );
        trace('CLOSE STATUS WHILE EXCLUSIVE LOCK HELD: ${closeCompleted ? "COMPLETED" : "PENDING"}');

        // Releasing the lock allows any queued INSERT to finish, after which
        // sqflite can process the close operation on that connection.
        trace('SQLITE EXCLUSIVE LOCK RELEASE START');
        await tester.runAsync(() async {
          await blocker!.execute('ROLLBACK');
          await blocker!.close();
        });
        blocker = null;
        trace('SQLITE EXCLUSIVE LOCK RELEASE END');

        await closeTask;
        expect(closeCompleted, isTrue);

        final reopened = ExamDatabase.forTesting(
          factory: databaseFactoryFfi,
          databasePath: path,
        );
        try {
          final restored = await tester.runAsync(() => reopened.all());
          expect(restored, isNotNull);
          final restoredRows = restored!;
          expect(restoredRows, hasLength(1));
          expect(restoredRows.single.id, 'pending-save-close-diagnostic');
          trace('REOPEN VERIFICATION: SAVED DOCUMENT FOUND');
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
        await directory.delete(recursive: true);
      }
    },
    timeout: const Timeout(Duration(seconds: 60)),
  );
}
