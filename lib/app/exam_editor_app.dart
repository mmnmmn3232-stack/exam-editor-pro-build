// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'app_theme.dart';
import '../features/home/noon_home_page.dart';
import '../features/exams/exam_home_page.dart';
import '../features/settings/settings_page.dart';

class ExamEditorApp extends StatelessWidget {
  const ExamEditorApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF102B46);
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
          scaffoldBackgroundColor: const Color(0xFFFFF7EC),
          appBarTheme: const AppBarTheme(centerTitle: false),
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: seed,
            brightness: Brightness.dark,
          ),
          fontFamily: 'Arial',
        ),
        // Keep the home route subscribed to theme changes. MaterialApp's
        // Navigator may retain the existing home route when its configuration
        // is rebuilt, so listen inside the route as well.
        home: ValueListenableBuilder<ThemeMode>(
          valueListenable: AppTheme.mode,
          builder: (context, _, __) => Builder(
            builder: (homeContext) {
              final creationFlowKey = GlobalKey<ExamHomePageState>();
              return Stack(
                children: [
                  Positioned.fill(
                    child: NoonHomePage(
                      onExams: () {
                        Navigator.of(homeContext).push(
                          MaterialPageRoute(builder: (_) => const ExamHomePage(documentTypeFilter: 'exam')),
                        );
                      },
                      onTests: () {
                        Navigator.of(homeContext).push(
                          MaterialPageRoute(builder: (_) => const ExamHomePage(documentTypeFilter: 'test')),
                        );
                      },
                      onSettings: () {
                        Navigator.of(homeContext).push(
                          MaterialPageRoute(builder: (_) => const SettingsPage()),
                        );
                      },
                      onAddNew: () {
                        creationFlowKey.currentState?.startCreate();
                      },
                      onUploadPdf: () {
                        Navigator.of(homeContext).push(
                          MaterialPageRoute(
                            builder: (_) => const ExamHomePage(autoStartUpload: true),
                          ),
                        );
                      },
                    ),
                  ),
                  Offstage(
                    offstage: true,
                    child: ExamHomePage(
                      key: creationFlowKey,
                      flowOnly: true,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
