import 'dart:async';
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
  Future<void>? _closingDatabase;
  int _activeWrites = 0;
  Completer<void>? _writesDrained;

  // Share one in-flight open operation across concurrent readers and writers.
  // This prevents two callers from opening the same SQLite file before the
  // first open has completed and populated _database.
  Future<Database> get database {
    final closing = _closingDatabase;
    if (closing != null) {
      return closing.then((_) => _databaseAfterClosing());
    }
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

  Future<Database> _databaseAfterClosing() => database;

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

  Future<void> save(ExamDocument document) {
    return _runWrite((db) async {
      await db.insert('exams', document.toMap(),
          conflictAlgorithm: ConflictAlgorithm.replace);
    });
  }

  // Register writes synchronously, before the first await, so close() cannot
  // slip between obtaining the connection and the actual SQLite operation.
  Future<void> _runWrite(Future<void> Function(Database db) operation) {
    if (_closingDatabase != null) {
      return Future<void>.error(
        StateError('Cannot write while the database is closing.'),
      );
    }
    if (_activeWrites == 0) _writesDrained = Completer<void>();
    _activeWrites++;
    return () async {
      try {
        final db = await database;
        await operation(db);
      } finally {
        _activeWrites--;
        if (_activeWrites == 0) {
          final drained = _writesDrained;
          _writesDrained = null;
          if (drained != null && !drained.isCompleted) drained.complete();
        }
      }
    }();
  }

  Future<List<ExamDocument>> all() async {
    final db = await database;
    final rows = await db.query('exams', orderBy: 'created_at DESC');
    return rows.map(ExamDocument.fromMap).toList();
  }

  Future<void> close() {
    final existingClose = _closingDatabase;
    if (existingClose != null) return existingClose;

    final closing = _closeAfterWrites();
    _closingDatabase = closing;
    return closing;
  }

  Future<void> _closeAfterWrites() async {
    // Yield once so close() can publish the shared in-flight future before
    // this method reaches its finally block, including when never opened.
    await Future<void>.value();
    try {
      // A write may already be opening the connection. Wait for that open,
      // then wait for every registered write before closing the handle.
      final pendingOpen = _openingDatabase;
      if (pendingOpen != null) await pendingOpen;

      final pendingWrites = _writesDrained;
      if (_activeWrites > 0 && pendingWrites != null) {
        await pendingWrites.future;
      }

      final current = _database;
      _database = null;
      await current?.close();
    } finally {
      _closingDatabase = null;
    }
  }

  Future<void> delete(String id) {
    return _runWrite((db) async {
      await db.delete('exams', where: 'id = ?', whereArgs: [id]);
    });
  }
}
