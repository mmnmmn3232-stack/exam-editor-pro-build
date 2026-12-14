import 'package:material_ui/material_ui.dart';

import '../diagnostics/route_snapshotting_diagnostics.dart';

import 'app_theme.dart';
import '../features/home/noon_home_page.dart';
import '../features/exams/exam_home_page.dart';

/// A/B experiment switch. When true, Snapshotting is enabled only for the
/// initial Home route and the Exams/Tests list routes listed below.
const bool routeSnapshotForceHomeRoutesEnabled = bool.fromEnvironment(
  'ROUTE_SNAPSHOT_FORCE_HOME_ROUTES',
  defaultValue: false,
);

RouteSnapshottingObserver? _routeSnapshottingObserver;

List<NavigatorObserver> get _appNavigatorObservers {
  if (!routeSnapshotDiagnosticsEnabled) return const <NavigatorObserver>[];
  return <NavigatorObserver>[
    _routeSnapshottingObserver ??= RouteSnapshottingObserver(),
  ];
}

class ExamEditorApp extends StatelessWidget {
  const ExamEditorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppTheme.mode,
      builder: (context, themeMode, __) => MaterialApp(
        title: 'نُون',
        debugShowCheckedModeBanner: false,
        navigatorObservers: _appNavigatorObservers,
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar'), Locale('en', 'US')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        themeMode: themeMode,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        home: null,
        onGenerateRoute: (_) => null,
        onGenerateInitialRoutes: (initialRoute) => [
          MaterialPageRoute<void>(
            settings: RouteSettings(name: initialRoute),
            allowSnapshotting: routeSnapshotForceHomeRoutesEnabled,
            builder: (_) => const HomeNavigationShell(),
          ),
        ],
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
                  onExams: () {
                    Navigator.of(homeContext).push(
                      MaterialPageRoute(
                        settings: const RouteSettings(name: '/exams'),
                        allowSnapshotting: routeSnapshotForceHomeRoutesEnabled,
                        builder: (_) => const ExamHomePage(
                          documentTypeFilter: 'exam',
                        ),
                      ),
                    );
                  },
                  onTests: () {
                    Navigator.of(homeContext).push(
                      MaterialPageRoute(
                        settings: const RouteSettings(name: '/tests'),
                        allowSnapshotting: routeSnapshotForceHomeRoutesEnabled,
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
                        settings: const RouteSettings(name: '/upload-pdf'),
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
    );
  }
}
