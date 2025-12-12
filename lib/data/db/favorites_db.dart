import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class FavoritesDb {
  static const _dbName = 'favorites.db';
  static const _dbVersion = 1;
  static const table = 'favorites';

  static final FavoritesDb instance = FavoritesDb._();
  FavoritesDb._();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);
    _db = await openDatabase(
      path,
      version: _dbVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $table (
            imdbId TEXT PRIMARY KEY,
            title TEXT,
            year TEXT,
            posterUrl TEXT,
            plot TEXT,
            imdbRating TEXT
          );
        ''');
      },
    );
    return _db!;
  }

  Future<void> upsert({
    required String imdbId,
    required String title,
    required String year,
    required String posterUrl,
    required String plot,
    required String imdbRating,
  }) async {
    final db = await database;
    await db.insert(
      table,
      {
        'imdbId': imdbId,
        'title': title,
        'year': year,
        'posterUrl': posterUrl,
        'plot': plot,
        'imdbRating': imdbRating,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> deleteById(String imdbId) async {
    final db = await database;
    await db.delete(table, where: 'imdbId = ?', whereArgs: [imdbId]);
  }

  Future<List<Map<String, dynamic>>> getAll() async {
    final db = await database;
    return db.query(table, orderBy: 'title ASC');
  }

  Future<Map<String, dynamic>?> getById(String imdbId) async {
    final db = await database;
    final res = await db.query(table, where: 'imdbId = ?', whereArgs: [imdbId], limit: 1);
    if (res.isEmpty) return null;
    return res.first;
  }
}