import 'package:flutter/foundation.dart' show debugPrint, visibleForTesting;
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart' show databaseFactory, getDatabasesPath, ConflictAlgorithm, Database, DatabaseFactory, OpenDatabaseOptions;
import '../models/exam_document.dart';

class ExamDatabase {
  ExamDatabase._({DatabaseFactory? factory, String? databasePath})
      : _factory = factory,
        _databasePath = databasePath;

  static final ExamDatabase instance = ExamDatabase._();

  @visibleForTesting
  factory ExamDatabase.forTesting({
    required DatabaseFactory factory,
    required String databasePath,
  }) => ExamDatabase._(factory: factory, databasePath: databasePath);

  final DatabaseFactory? _factory;
  final String? _databasePath;
  Database? _database;
  Future<Database>? _openingDatabase;

  // Share one in-flight open operation across concurrent readers and writers.
  // This prevents two callers from opening the same SQLite file before the
  // first open has completed and populated _database.
  Future<Database> get database {
    final current = _database;
    if (current != null) {
      debugPrint('[DB-TRACE] database getter: cached connection');
      return Future<Database>.value(current);
    }
    final pending = _openingDatabase;
    if (pending != null) {
      debugPrint('[DB-TRACE] database getter: reusing in-flight open');
      return pending;
    }
    debugPrint('[DB-TRACE] database getter: starting open');
    final opening = _openDatabase();
    _openingDatabase = opening;
    return opening;
  }

  Future<Database> _openDatabase() async {
    try {
      final root = _databasePath ??
          p.join(await getDatabasesPath(), 'professional_exam_editor_v1.db');
      debugPrint('[DB-TRACE] openDatabase START path=$root');
      final opened = await (_factory ?? databaseFactory).openDatabase(
        root,
        options: OpenDatabaseOptions(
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
        ),
      );
      _database = opened;
      debugPrint('[DB-TRACE] openDatabase END');
      return opened;
    } catch (error) {
      debugPrint('[DB-TRACE] openDatabase FAIL: $error');
      rethrow;
    } finally {
      _openingDatabase = null;
    }
  }

  Future<void> save(ExamDocument document) async {
    final db = await database;
    await db.insert('exams', document.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<ExamDocument>> all() async {
    final db = await database;
    final rows = await db.query('exams', orderBy: 'created_at DESC');
    return rows.map(ExamDocument.fromMap).toList();
  }

  Future<void> close() async {
    // Do not race a close against an open that has not populated _database.
    final pending = _openingDatabase;
    if (pending != null) await pending;
    final current = _database;
    _database = null;
    await current?.close();
  }

  Future<void> delete(String id) async {
    final db = await database;
    await db.delete('exams', where: 'id = ?', whereArgs: [id]);
  }
}
