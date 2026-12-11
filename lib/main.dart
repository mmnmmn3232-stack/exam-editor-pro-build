import 'package:flutter/widgets.dart';
import 'app/app_theme.dart';
import 'app/exam_editor_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppTheme.load();
  runApp(const ExamEditorApp());
}
