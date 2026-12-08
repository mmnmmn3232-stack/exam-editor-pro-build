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
          colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark),
          fontFamily: 'Arial',
        ),
        home: const MainNavigationShell(),
      ),
    );
  }
}

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _selectedIndex = 0;
  final GlobalKey<ExamHomePageState> _creationFlowKey = GlobalKey<ExamHomePageState>();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppTheme.mode,
      builder: (context, _, __) => PopScope<Object?>(
        canPop: _selectedIndex == 0,
        onPopInvokedWithResult: (didPop, result) {
          if (!didPop && _selectedIndex != 0) {
            setState(() => _selectedIndex = 0);
          }
        },
        child: Scaffold(
          body: IndexedStack(
            index: _selectedIndex,
            children: [
              Stack(
                children: [
                  Positioned.fill(
                    child: NoonHomePage(
                      showBottomNavigation: false,
                      onExams: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const ExamHomePage(documentTypeFilter: 'exam')),
                      ),
                      onTests: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const ExamHomePage(documentTypeFilter: 'test')),
                      ),
                      onSettings: () => setState(() => _selectedIndex = 1),
                      onAddNew: () => _creationFlowKey.currentState?.startCreate(),
                      onUploadPdf: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const ExamHomePage(autoStartUpload: true)),
                      ),
                    ),
                  ),
                  Offstage(
                    offstage: true,
                    child: ExamHomePage(key: _creationFlowKey, flowOnly: true),
                  ),
                ],
              ),
              const SettingsPage(),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            key: const ValueKey('main-navigation-bar'),
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) => setState(() => _selectedIndex = index),
            height: 68,
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            destinations: const [
              NavigationDestination(
                key: ValueKey('main-navigation-home'),
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'الرئيسية',
              ),
              NavigationDestination(
                key: ValueKey('main-navigation-settings'),
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings_rounded),
                label: 'الإعدادات',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
