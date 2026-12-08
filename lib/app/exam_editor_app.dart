// This file intentionally keeps the legacy Flutter Material app shell while
// Settings is migrated to material_ui. The shared AppTheme and home navigation
// still use Flutter Material types; suppress only the migration deprecation
// until that broader compatibility boundary is addressed deliberately.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart' as legacy;
import 'package:material_ui/material_ui.dart' as material_ui;

import 'app_theme.dart';
import '../features/home/noon_home_page.dart';
import '../features/exams/exam_home_page.dart';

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
        supportedLocales: const [Locale('ar'), Locale('en', 'US')],
        localizationsDelegates: [
          ...material_ui.GlobalMaterialLocalizations.delegates,
          legacy.GlobalMaterialLocalizations.delegate,
          legacy.GlobalCupertinoLocalizations.delegate,
        ],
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
        home: const HomeNavigationShell(),
      ),
    );
  }
}

/// Keeps the original NoonHomePage Scaffold and its original bottom bar as
/// the single navigation surface. Only the body content changes when Settings
/// is selected; the existing bar is never hidden or replaced.
class HomeNavigationShell extends StatefulWidget {
  const HomeNavigationShell({super.key});

  @override
  State<HomeNavigationShell> createState() => _HomeNavigationShellState();
}

class _HomeNavigationShellState extends State<HomeNavigationShell> {
  bool _showSettings = false;
  final GlobalKey<ExamHomePageState> _creationFlowKey =
      GlobalKey<ExamHomePageState>();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppTheme.mode,
      builder: (context, _, __) => PopScope<Object?>(
        canPop: !_showSettings,
        onPopInvokedWithResult: (didPop, result) {
          if (!didPop && _showSettings) {
            setState(() => _showSettings = false);
          }
        },
        child: Builder(
          builder: (homeContext) => Stack(
            children: [
              Positioned.fill(
                child: NoonHomePage(
                  showSettings: _showSettings,
                  onHome: () => setState(() => _showSettings = false),
                  onSettings: () => setState(() => _showSettings = true),
                  onExams: () {
                    Navigator.of(homeContext).push(
                      MaterialPageRoute(
                        builder: (_) => const ExamHomePage(
                          documentTypeFilter: 'exam',
                        ),
                      ),
                    );
                  },
                  onTests: () {
                    Navigator.of(homeContext).push(
                      MaterialPageRoute(
                        builder: (_) => const ExamHomePage(
                          documentTypeFilter: 'test',
                        ),
                      ),
                    );
                  },
                  onAddNew: () {
                    _creationFlowKey.currentState?.startCreate();
                  },
                  onUploadPdf: () {
                    Navigator.of(homeContext).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            const ExamHomePage(autoStartUpload: true),
                      ),
                    );
                  },
                ),
              ),
              Offstage(
                offstage: true,
                child: ExamHomePage(
                  key: _creationFlowKey,
                  flowOnly: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
