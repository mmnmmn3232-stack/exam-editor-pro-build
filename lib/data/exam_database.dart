import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import '../models/exam_document.dart';
import '../diagnostics/database_diagnostics.dart';
import '../diagnostics/purple_template_diagnostics.dart';

class ExamDatabase {
  ExamDatabase._();

  static final ExamDatabase instance = ExamDatabase._();
  Database? _database;
  List<ExamDocument>? _documentsCache;
  Future<List<ExamDocument>>? _allPending;

  List<ExamDocument>? get cachedDocuments => _documentsCache;

  Future<List<ExamDocument>> preloadAll() => all();

  Future<Database> get database async {
    if (_database != null) {
      DatabaseDiagnostics.recordDatabaseOpen(
        Duration.zero,
        cached: true,
      );
      return _database!;
    }
    final openClock = Stopwatch()..start();
    final root = await getDatabasesPath();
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
    DatabaseDiagnostics.recordDatabaseOpen(
      openClock.elapsed,
      cached: false,
    );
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
    final cached = _documentsCache;
    if (cached != null) {
      cached.removeWhere((item) => item.id == document.id);
      cached.add(document);
      cached.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    }
  }

  Future<List<ExamDocument>> all() async {
    final totalClock = Stopwatch()..start();
    final cached = _documentsCache;
    if (cached != null) {
      DatabaseDiagnostics.recordAll(
        elapsed: totalClock.elapsed,
        count: cached.length,
      );
      return List<ExamDocument>.of(cached);
    }
    final pending = _allPending;
    if (pending != null) {
      final documents = await pending;
      DatabaseDiagnostics.recordAll(
        elapsed: totalClock.elapsed,
        count: documents.length,
      );
      return List<ExamDocument>.of(documents);
    }

    final loading = () async {
      final db = await database;
      final queryClock = Stopwatch()..start();
      final rows = await db.query('exams', orderBy: 'created_at DESC');
      DatabaseDiagnostics.recordQuery(queryClock.elapsed);
      final conversionClock = Stopwatch()..start();
      final documents = rows.map(ExamDocument.fromMap).toList();
      DatabaseDiagnostics.recordConversion(conversionClock.elapsed);
      _documentsCache = documents;
      return documents;
    }();
    _allPending = loading;
    try {
      final documents = await loading;
      DatabaseDiagnostics.recordAll(
        elapsed: totalClock.elapsed,
        count: documents.length,
      );
      return List<ExamDocument>.of(documents);
    } finally {
      if (identical(_allPending, loading)) _allPending = null;
    }
  }

  Future<void> delete(String id) async {
    final db = await database;
    await db.delete('exams', where: 'id = ?', whereArgs: [id]);
    _documentsCache?.removeWhere((item) => item.id == id);
  }
}
