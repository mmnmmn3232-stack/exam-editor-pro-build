import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:professional_exam_editor/data/exam_database.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
  late Directory databaseDirectory;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() async {
    await ExamDatabase.instance.close();
    databaseDirectory = await Directory.systemTemp.createTemp('exam-db-test-');
    await databaseFactory.setDatabasesPath(databaseDirectory.path);
  });

  tearDown(() async {
    await ExamDatabase.instance.close();
    if (await databaseDirectory.exists()) {
      await databaseDirectory.delete(recursive: true);
    }
  });

  test('SQLite creates, saves, reopens, updates, and deletes exam records', () async {
    final database = ExamDatabase.instance;
    final original = ExamDocument(
      id: 'sqlite-integration-1',
      title: 'اختبار قاعدة البيانات',
      subject: 'الرياضيات',
      grade: 'الصف التاسع',
      createdAt: DateTime.utc(2026, 11, 19),
      pages: const [
        ExamPage(elements: [
          ExamElement(
            id: 'question-1',
            type: 'question',
            x: 40,
            y: 120,
            width: 420,
            height: 50,
            content: 'احسب ناتج الجمع',
          ),
        ]),
      ],
    );

    await database.save(original);
    var records = await database.all();
    expect(records, hasLength(1));
    expect(records.single.id, original.id);
    expect(records.single.title, original.title);
    expect(records.single.grade, 'الصف التاسع');
    expect(records.single.pages.single.elements.single.content, 'احسب ناتج الجمع');

    // Prove this is persisted SQLite data, not an in-memory object cache.
    await database.close();
    records = await database.all();
    expect(records, hasLength(1));
    expect(records.single.pages.single.elements.single.content, 'احسب ناتج الجمع');

    final updated = ExamDocument(
      id: original.id,
      title: 'عنوان بعد التحديث',
      subject: original.subject,
      grade: original.grade,
      createdAt: original.createdAt,
      pages: original.pages,
    );
    await database.save(updated);
    records = await database.all();
    expect(records, hasLength(1), reason: 'Saving the same ID must replace its row.');
    expect(records.single.title, 'عنوان بعد التحديث');

    await database.delete(original.id);
    expect(await database.all(), isEmpty);
  });
}
