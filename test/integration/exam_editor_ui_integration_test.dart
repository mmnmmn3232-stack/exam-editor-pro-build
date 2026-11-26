import 'dart:async';
import 'dart:io';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:professional_exam_editor/data/exam_database.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';
import 'package:professional_exam_editor/features/editor/question_layout.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/widgets/exam_grade_grid.dart';
import 'package:professional_exam_editor/widgets/exam_paper_template.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  Future<T> traced<T>(
    String stage,
    Future<T> Function() action, {
    Duration timeout = const Duration(seconds: 25),
  }) async {
    debugPrint('[E1-TRACE] START $stage');
    try {
      final result = await action().timeout(
        timeout,
        onTimeout: () => throw TimeoutException(
          'E1 diagnostic stage timed out: $stage',
          timeout,
        ),
      );
      debugPrint('[E1-TRACE] END $stage');
      return result;
    } catch (error, stackTrace) {
      debugPrint('[E1-TRACE] FAIL $stage: $error');
      debugPrintStack(stackTrace: stackTrace);
      rethrow;
    }
  }

  Future<void> settle(WidgetTester tester, String stage) => traced(
    stage,
    () => tester.pumpAndSettle(),
  );

  late Directory directory;
  late ExamDatabase database;

  setUpAll(() {
    sqfliteFfiInit();
  });

  setUp(() async {
    directory = await traced(
      'setup/create-temp-directory',
      () => Directory.systemTemp.createTemp('exam-editor-ui-'),
    );
    database = ExamDatabase.forTesting(
      factory: databaseFactoryFfi,
      databasePath: p.join(directory.path, 'editor.db'),
    );