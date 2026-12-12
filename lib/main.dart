import 'package:flutter/widgets.dart';
import 'app/app_theme.dart';
import 'data/exam_database.dart';
import 'app/exam_editor_app.dart';
import 'diagnostics/purple_template_diagnostics.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  PurpleTemplateDiagnostics.installLifecycleObserver();
  await AppTheme.load();
  // Initialize SQLite before the user opens the exam or test sections.
  await ExamDatabase.instance.preloadAll();
  runApp(const ExamEditorApp());
}
