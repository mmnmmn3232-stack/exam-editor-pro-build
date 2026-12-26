import 'package:sqflite/sqflite.dart' as sqflite;

/// SQLite database manager for accepted document states and operations.
///
/// Configures WAL mode, synchronous=FULL, busy timeout, and foreign keys
/// to establish durable, transactional persistence for P-L1-01b.
class AcceptedStateDatabase {
  AcceptedStateDatabase({
    this.path,
    this.customDatabaseFactory,
  });

  AcceptedStateDatabase.fromDatabase(sqflite.Database db)
      : path = db.path,
        customDatabaseFactory = null,
        _db = db;

  final String? path;
  final sqflite.DatabaseFactory? customDatabaseFactory;
  sqflite.Database? _db;

  Future<sqflite.Database> get database async {
    if (_db != null && _db!.isOpen) {
      return _db!;
    }
    _db = await open();
    return _db!;
  }

  Future<sqflite.Database>? _opening;

  Future<sqflite.Database> open() {
    if (_db != null && _db!.isOpen) {
      return Future.value(_db!);
    }

    final inFlight = _opening;
    if (inFlight != null) {
      return inFlight;
    }

    late final Future<sqflite.Database> opening;
    opening = _openDatabase().whenComplete(() {
      if (identical(_opening, opening)) {
        _opening = null;
      }
    });
    _opening = opening;
    return opening;
  }

  Future<sqflite.Database> _openDatabase() async {
    final dbFactory = customDatabaseFactory ?? sqflite.databaseFactory;
    final dbPath = path ?? sqflite.inMemoryDatabasePath;

    final db = await dbFactory.openDatabase(
      dbPath,
      options: sqflite.OpenDatabaseOptions(
        version: 1,
        onConfigure: (db) async {
          await db.execute('PRAGMA foreign_keys = ON');
        },
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE documents (
              document_id TEXT PRIMARY KEY NOT NULL,
              revision INTEGER NOT NULL,
              accepted_state_bytes BLOB NOT NULL
            )
          ''');
          await db.execute('''
            CREATE TABLE operations (
              operation_id TEXT PRIMARY KEY NOT NULL,
              document_id TEXT NOT NULL,
              revision INTEGER NOT NULL,
              candidate_digest TEXT NOT NULL,
              accepted_state_bytes BLOB NOT NULL,
              UNIQUE (document_id, revision),
              FOREIGN KEY (document_id) REFERENCES documents (document_id) ON DELETE RESTRICT
            )
          ''');
        },
        onOpen: (db) async {
          // Use rawQuery for PRAGMAs that return a result row (especially on Android sqflite).
          await db.rawQuery('PRAGMA journal_mode = WAL');
          await db.rawQuery('PRAGMA synchronous = FULL');
          await db.rawQuery('PRAGMA busy_timeout = 5000');
        },
      ),
    );

    _db = db;
    return db;
  }

  Future<void> close() async {
    if (_db != null && _db!.isOpen) {
      await _db!.close();
      _db = null;
    }
  }
}
