import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:memo_app/models/memo.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'memo_database.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute(
      '''
      CREATE TABLE memos(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        content TEXT,
        createdAt TEXT
      )
      ''',
    );
  }

  // --- CRUD Operations ---

  // Insert a Memo
  Future<int> insertMemo(Memo memo) async {
    final db = await database;
    return await db.insert(
      'memos',
      memo.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Retrieve all Memos
  Future<List<Memo>> getMemos() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'memos',
      orderBy: 'createdAt DESC', // Order by newest first
    );

    return List.generate(maps.length, (i) {
      return Memo.fromMap(maps[i]);
    });
  }

  // Update a Memo
  Future<int> updateMemo(Memo memo) async {
    final db = await database;
    return await db.update(
      'memos',
      memo.toMap(),
      where: 'id = ?',
      whereArgs: [memo.id],
    );
  }

  // Delete a Memo
  Future<int> deleteMemo(int id) async {
    final db = await database;
    return await db.delete(
      'memos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}


