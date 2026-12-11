import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import '../models/exam_document.dart';

class ExamDatabase {
  ExamDatabase._();

  static String diagnosticSummary = 'لم تُسجّل قياسات بعد.';
  static final ExamDatabase instance = ExamDatabase._();
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    final openWatch = Stopwatch()..start();
    final root = await getDatabasesPath();
    final pathMs = openWatch.elapsedMilliseconds;
    _database = await openDatabase(
      p.join(root, 'professional_exam_editor_v1.db'),
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE exams (
            id TEXT PRIMARY KEY,
            title TEXT NOT NULL,
            subject TEXT NOT NULL,
            grade TEXT NOT NULL DEFAULT '',
            created_at TEXT NOT NULL,
            schema_version INTEGER NOT NULL,
            document_json TEXT NOT NULL
          )
        ''');
        await db.execute('CREATE INDEX exams_created_at_idx ON exams(created_at)');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute("ALTER TABLE exams ADD COLUMN grade TEXT NOT NULL DEFAULT ''");
        }
      },
    );
    diagnosticSummary = 'فتح قاعدة البيانات: مسار=${pathMs}ms، فتح=${openWatch.elapsedMilliseconds}ms';
    debugPrint('[EXAM_LOAD] database_open:complete path_ms=$pathMs total_ms=${openWatch.elapsedMilliseconds}');
    return _database!;
  }

  Future<bool> titleExists(String title) async {
    final db = await database;
    final rows = await db.rawQuery(
      'SELECT 1 FROM exams WHERE lower(trim(title)) = lower(trim(?)) LIMIT 1',
      [title],
    );
    return rows.isNotEmpty;
  }

  Future<void> save(ExamDocument document) async {
    final db = await database;
    await db.insert('exams', document.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<ExamDocument>> all() async {
    final allWatch = Stopwatch()..start();
    final db = await database;
    final openMs = allWatch.elapsedMilliseconds;
    final queryWatch = Stopwatch()..start();
    final rows = await db.query('exams', orderBy: 'created_at DESC');
    final queryMs = queryWatch.elapsedMilliseconds;
    final parseWatch = Stopwatch()..start();
    final documents = rows.map(ExamDocument.fromMap).toList();
    diagnosticSummary = '[EXAM_LOAD] فتح قاعدة البيانات: $openMs ms\nالاستعلام: $queryMs ms\nتحويل البيانات: ${parseWatch.elapsedMilliseconds} ms\nإجمالي قاعدة البيانات: ${allWatch.elapsedMilliseconds} ms\nعدد السجلات: ${rows.length}';
    debugPrint('[EXAM_LOAD] all_breakdown open_ms=$openMs query_ms=$queryMs parse_ms=${parseWatch.elapsedMilliseconds} total_ms=${allWatch.elapsedMilliseconds} rows=${rows.length}');
    return documents;
  }

  Future<void> delete(String id) async {
    final db = await database;
    await db.delete('exams', where: 'id = ?', whereArgs: [id]);
  }
}
