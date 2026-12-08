// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppTheme {
  AppTheme._();

  static final ValueNotifier<ThemeMode> mode =
      ValueNotifier<ThemeMode>(ThemeMode.system);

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
