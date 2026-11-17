// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'app/app_locale.dart';
import 'app/app_theme.dart';
import 'app/exam_editor_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppLocale.load();
  await AppTheme.load();
  runApp(const ExamEditorApp());
}
