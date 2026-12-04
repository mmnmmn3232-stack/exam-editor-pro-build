import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLocale {
  AppLocale._();
  static final ValueNotifier<String> languageCode = ValueNotifier<String>('ar');

  static Future<void> load() async {
    final preferences = await SharedPreferences.getInstance();
    languageCode.value = preferences.getString('app_language') ?? 'ar';
  }

  static Future<void> setLanguage(String code) async {
    if (code != 'ar' && code != 'en') return;
    languageCode.value = code;
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString('app_language', code);
  }

  static String text(String arabic, String english) =>
      languageCode.value == 'en' ? english : arabic;
}
