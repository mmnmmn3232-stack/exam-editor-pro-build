import 'dart:io';

import 'package:material_ui/material_ui.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy_material show ScaffoldMessenger;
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
      var closeCompleted = false;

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

        trace('STAGE 08: BLOCKER CONNECTION OPEN START');
        blocker = await tester.runAsync(
          () => databaseFactoryFfi.openDatabase(path),
        );
        trace('STAGE 09: BLOCKER CONNECTION OPEN END');
        await tester.runAsync(() async {
          await blocker!.execute('BEGIN EXCLUSIVE');
        });
        trace('STAGE 10: SQLITE EXCLUSIVE LOCK ACQUIRED');

        trace('EDITOR SAVE ACTION START (UI REQUEST)');
        await tester.tap(find.byTooltip('حفظ'));
        await tester.pump();
        trace('EDITOR SAVE ACTION END (UI REQUEST)');

        trace('ExamDatabase.close() START');
        await tester.runAsync(() async {
          final closeTask = database.close().then((_) {
            closeCompleted = true;
            trace('ExamDatabase.close() END');
          });

          await Future<void>.delayed(const Duration(milliseconds: 300));
          trace('CLOSE STATUS WHILE EXCLUSIVE LOCK HELD: ${closeCompleted ? "COMPLETED" : "PENDING"}');

          trace('SQLITE EXCLUSIVE LOCK RELEASE START');
          await blocker!.execute('ROLLBACK');
          await blocker!.close();
          blocker = null;
          trace('SQLITE EXCLUSIVE LOCK RELEASE END');

          await closeTask;
        });
        expect(closeCompleted, isTrue);

        trace('REOPEN DATABASE START');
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
        await tester.runAsync(() => directory.delete(recursive: true));
      }
    },
    timeout: const Timeout(Duration(seconds: 90)),
  );
}
