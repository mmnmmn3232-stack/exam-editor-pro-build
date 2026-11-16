// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'app/app_locale.dart';
import 'app/exam_editor_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppLocale.load();
  runApp(const ExamEditorApp());
}
