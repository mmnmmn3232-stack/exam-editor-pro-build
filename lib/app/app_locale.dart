import 'package:flutter/foundation.dart';

/// The application shell is Arabic-only in the initial release.
/// Exam content language is stored on each ExamDocument and is independent.
class AppLocale {
  AppLocale._();

  static final ValueNotifier<String> languageCode =
      ValueNotifier<String>('ar');

  static Future<void> load() async {
    languageCode.value = 'ar';
  }

  /// Kept as a compatibility no-op for any older call sites.
  static Future<void> setLanguage(String code) async {
    languageCode.value = 'ar';
  }

  static String text(String arabic, String english) => arabic;
}
