// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'app_locale.dart';
import '../features/exams/exam_home_page.dart';

class ExamEditorApp extends StatelessWidget {
  const ExamEditorApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF245B78);
    return ValueListenableBuilder<String>(
      valueListenable: AppLocale.languageCode,
      builder: (context, languageCode, _) => MaterialApp(
        title: 'محرر الامتحانات الاحترافي',
        debugShowCheckedModeBanner: false,
        locale: Locale(languageCode),
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: seed),
          fontFamily: 'Arial',
          scaffoldBackgroundColor: const Color(0xFFF4F6F8),
          appBarTheme: const AppBarTheme(centerTitle: false),
        ),
        home: const ExamHomePage(),
      ),
    );
  }
}
