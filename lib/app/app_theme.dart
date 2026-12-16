import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppTheme {
  AppTheme._();

  // Keep Android route transitions live instead of rendering snapshot widgets.
  // Other platforms retain the material_ui package's default transition builders.
  static const PageTransitionsTheme _pageTransitionsTheme =
      PageTransitionsTheme(
    builders: <TargetPlatform, PageTransitionsBuilder>{
      TargetPlatform.android: PredictiveBackPageTransitionsBuilder(
        allowSnapshotting: false,
      ),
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
    pageTransitionsTheme: _pageTransitionsTheme,
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF102B46),
      brightness: Brightness.dark,
    ),
    fontFamily: 'Arial',
    pageTransitionsTheme: _pageTransitionsTheme,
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
