import 'package:flutter/widgets.dart';
import 'app/app_theme.dart';
import 'data/exam_database.dart';
import 'app/exam_editor_app.dart';
import 'diagnostics/purple_template_diagnostics.dart';

Future<void> main() async {
  final startupClock = Stopwatch()..start();
  WidgetsFlutterBinding.ensureInitialized();
  PurpleTemplateDiagnostics.installLifecycleObserver();
  final themeClock = Stopwatch()..start();
  await AppTheme.load();
  PurpleTemplateDiagnostics.log(
    'startup.theme.loaded',
    details: 'ms=${themeClock.elapsedMilliseconds}',
  );
  // Initialize SQLite before the user opens the exam or test sections.
  final databaseClock = Stopwatch()..start();
  await ExamDatabase.instance.preloadAll();
  PurpleTemplateDiagnostics.log(
    'startup.database.preloaded',
    details: 'ms=${databaseClock.elapsedMilliseconds}',
  );
  PurpleTemplateDiagnostics.log(
    'startup.run_app',
    details: 'total_ms=${startupClock.elapsedMilliseconds}',
  );
  runApp(const ExamEditorApp());
}
