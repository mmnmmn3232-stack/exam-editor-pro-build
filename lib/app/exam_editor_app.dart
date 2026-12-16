import 'package:material_ui/material_ui.dart';

import 'app_theme.dart';
import '../features/home/noon_home_page.dart';
import '../features/exams/exam_home_page.dart';
import '../features/diagnostics/noon_diagnostics_page.dart';

class ExamEditorApp extends StatelessWidget {
  const ExamEditorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppTheme.mode,
      builder: (context, themeMode, __) => MaterialApp(
        title: 'نُون',
        debugShowCheckedModeBanner: false,
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar'), Locale('en', 'US')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        themeMode: themeMode,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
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

class _HomeNavigationShellState extends State<HomeNavigationShell> with WidgetsBindingObserver {
  bool _showSettings = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    NoonDiagnosticConfig.log('LIFECYCLE', state.name, enabled: NoonDiagnosticConfig.logLifecycle);
  }

  @override
  void didHaveMemoryPressure() {
    NoonDiagnosticConfig.log('MEMORY_PRESSURE', 'Flutter received memory-pressure notification', enabled: NoonDiagnosticConfig.logMemoryPressure);
  }
  final GlobalKey<ExamHomePageState> _creationFlowKey =
      GlobalKey<ExamHomePageState>();

  @override
  Widget build(BuildContext context) {
    return PopScope<Object?>(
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
                onDiagnostics: () {
                  Navigator.of(homeContext).push(MaterialPageRoute(builder: (_) => const NoonDiagnosticsPage())).then((_) { if (mounted) setState(() {}); });
                },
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
                    final flow = _creationFlowKey.currentState;
                    if (flow != null) {
                      flow.startCreate();
                    } else {
                      Navigator.of(homeContext).push(
                        MaterialPageRoute(
                          builder: (_) => const ExamHomePage(autoStartCreate: true),
                        ),
                      );
                    }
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
                child: NoonDiagnosticConfig.keepHiddenCreationFlow
                    ? ExamHomePage(key: _creationFlowKey, flowOnly: true)
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
    );
  }
}
