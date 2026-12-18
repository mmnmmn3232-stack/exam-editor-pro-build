import 'dart:async';
import 'dart:io' show pid;

import 'package:flutter/widgets.dart';
import 'app/app_theme.dart';
import 'data/exam_database.dart';
import 'app/exam_editor_app.dart';

Future<void> main() async {
  Future<void> initializeAndRun() async {
    WidgetsFlutterBinding.ensureInitialized();
    await AppTheme.load();
    // Initialize SQLite before the user opens the exam or test sections.
    await ExamDatabase.instance.preloadAll();
    runApp(const ExamEditorApp());
  }

  // The diagnostic-only zone labels framework events with this process,
  // Actions run, and test scenario. Normal builds keep the original startup
  // path and do not create an additional Zone.
  if (const bool.fromEnvironment('FLUTTER_IMAGE_LIFECYCLE_PROBE', defaultValue: false)) {
    await runZoned(
      initializeAndRun,
      zoneValues: <Object?, Object?>{
        'noon.pid': pid,
        'noon.run_id': const String.fromEnvironment('NOON_DIAGNOSTIC_RUN_ID', defaultValue: 'manual'),
        'noon.session_id': DateTime.now().toUtc().microsecondsSinceEpoch.toString(),
        'noon.scenario': const String.fromEnvironment('NOON_DIAGNOSTIC_SCENARIO', defaultValue: 'BACKGROUND_RESUME'),
        'noon.consumer_id': const String.fromEnvironment('NOON_DIAGNOSTIC_CONSUMER', defaultValue: 'NOON_HOME'),
      },
    );
  } else {
    await initializeAndRun();
  }
}
