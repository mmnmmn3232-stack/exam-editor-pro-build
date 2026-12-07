// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'app_page_route.dart';
import '../features/exams/exam_home_page.dart';

class ExamEditorApp extends StatelessWidget {
  const ExamEditorApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF245B78);
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppTheme.mode,
      builder: (context, themeMode, __) => MaterialApp(
          title: 'نُون',
          debugShowCheckedModeBanner: false,
          locale: const Locale('ar'),
          themeMode: themeMode,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(seedColor: seed),
            fontFamily: 'Arial',
            scaffoldBackgroundColor: const Color(0xFFF4F6F8),
            appBarTheme: const AppBarTheme(centerTitle: false),
            pageTransitionsTheme: const PageTransitionsTheme(
              builders: {
                TargetPlatform.android: AppFadeThroughPageTransitionsBuilder(),
              },
            ),
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: seed,
              brightness: Brightness.dark,
            ),
            fontFamily: 'Arial',
            pageTransitionsTheme: const PageTransitionsTheme(
              builders: {
                TargetPlatform.android: AppFadeThroughPageTransitionsBuilder(),
              },
            ),
          ),
          home: const ExamHomePage(),
        ),
    );
  }
}
