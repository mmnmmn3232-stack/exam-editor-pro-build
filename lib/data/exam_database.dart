import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import '../models/exam_document.dart';

class ExamDatabase {
  ExamDatabase._();

  static final ExamDatabase instance = ExamDatabase._();
  Database? _database;
  List<ExamDocument>? _documentsCache;
  Future<List<ExamDocument>>? _allPending;

  List<ExamDocument>? get cachedDocuments => _documentsCache;

  Future<List<ExamDocument>> preloadAll() => all();

  Future<Database> get database async {
    if (_database != null) return _database!;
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
    final cached = _documentsCache;
    if (cached != null) return List<ExamDocument>.of(cached);
    final pending = _allPending;
    if (pending != null) return List<ExamDocument>.of(await pending);

    final loading = () async {
      final db = await database;
      final rows = await db.query('exams', orderBy: 'created_at DESC');
      final documents = rows.map(ExamDocument.fromMap).toList();
      _documentsCache = documents;
      return documents;
    }();
    _allPending = loading;
    try {
      return List<ExamDocument>.of(await loading);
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
