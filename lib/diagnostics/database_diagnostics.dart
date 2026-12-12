import 'package:flutter/foundation.dart';

import 'purple_template_diagnostics.dart';

/// Temporary measurements for database startup and exam-list visibility.
abstract final class DatabaseDiagnostics {
  static final ValueNotifier<int> revision = ValueNotifier<int>(0);

  static int databaseOpenMs = 0;
  static int queryMs = 0;
  static int conversionMs = 0;
  static int totalMs = 0;
  static int recordCount = 0;
  static int contentVisibleMs = 0;
  static bool databaseWasCached = false;

  static void recordDatabaseOpen(Duration elapsed, {required bool cached}) {
    databaseOpenMs = elapsed.inMilliseconds;
    databaseWasCached = cached;
    revision.value++;
    PurpleTemplateDiagnostics.log(
      'database.open',
      details: 'ms=$databaseOpenMs cached=$cached',
    );
  }

  static void recordQuery(Duration elapsed) {
    queryMs = elapsed.inMilliseconds;
    revision.value++;
    PurpleTemplateDiagnostics.log('database.query', details: 'ms=$queryMs');
  }

  static void recordConversion(Duration elapsed) {
    conversionMs = elapsed.inMilliseconds;
    revision.value++;
    PurpleTemplateDiagnostics.log(
      'database.deserialize',
      details: 'ms=$conversionMs',
    );
  }

  static void recordAll({
    required Duration elapsed,
    required int count,
  }) {
    totalMs = elapsed.inMilliseconds;
    recordCount = count;
    revision.value++;
    PurpleTemplateDiagnostics.log(
      'database.all.complete',
      details: 'totalMs=$totalMs records=$recordCount',
    );
  }

  static void recordContentVisible(Duration elapsed) {
    contentVisibleMs = elapsed.inMilliseconds;
    revision.value++;
    PurpleTemplateDiagnostics.log(
      'home.content.visible',
      details: 'ms=$contentVisibleMs records=$recordCount',
    );
  }
}
