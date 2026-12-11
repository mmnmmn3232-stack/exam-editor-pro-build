import 'package:flutter/widgets.dart';
import 'app/app_theme.dart';
import 'data/exam_database.dart';
import 'app/exam_editor_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppTheme.load();
  // Initialize SQLite before the user opens the exam or test sections.
  await ExamDatabase.instance.preloadAll();
  runApp(const ExamEditorApp());
}
