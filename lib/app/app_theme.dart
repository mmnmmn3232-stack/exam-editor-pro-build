import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppTheme {
  AppTheme._();

  // Diagnostic intervention: preserve each platform's existing transition
  // builder, but disable SnapshotWidget-based snapshots on Android.
  static const PageTransitionsTheme _diagnosticPageTransitionsTheme =
      PageTransitionsTheme(
    builders: <TargetPlatform, PageTransitionsBuilder>{
      TargetPlatform.android: PredictiveBackPageTransitionsBuilder(
        allowSnapshotting: false,
      ),
      TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.windows: ZoomPageTransitionsBuilder(),
      TargetPlatform.linux: ZoomPageTransitionsBuilder(),
    },
  );

  static final ValueNotifier<ThemeMode> mode =
      ValueNotifier<ThemeMode>(ThemeMode.system);

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF102B46)),
    fontFamily: 'Arial',
    scaffoldBackgroundColor: const Color(0xFFFFF7EC),
    appBarTheme: const AppBarTheme(centerTitle: false),
    pageTransitionsTheme: _diagnosticPageTransitionsTheme,
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF102B46),
      brightness: Brightness.dark,
    ),
    fontFamily: 'Arial',
    pageTransitionsTheme: _diagnosticPageTransitionsTheme,
  );

  static ThemeMode get systemMode => ThemeMode.system;
  static ThemeMode get lightMode => ThemeMode.light;
  static ThemeMode get darkMode => ThemeMode.dark;

  static Future<void> load() async {
    final preferences = await SharedPreferences.getInstance();
    final value = preferences.getString('theme_mode') ?? 'system';
    mode.value = switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  static Future<void> setMode(ThemeMode value) async {
    mode.value = value;
    final preferences = await SharedPreferences.getInstance();
    final key = switch (value) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await preferences.setString('theme_mode', key);
  }
}
