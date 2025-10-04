import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'model.dart';

class DbService {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'markers.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE markers (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            description TEXT,
            markerId TEXT,
            lat REAL,
            lng REAL
          )
        ''');
      },
    );
  }

  Future<void> insertMarker(MarkerModel model) async {
    final db = await database;
    await db.insert('markers', model.toMap());
  }

  // Future<void> updateMarker(MarkerModel model) async {
  //   final db = await database;
  //   await db.update(
  //     'markers',
  //     model.toMap(),
  //     where: 'id = ?',
  //     whereArgs: [model.id],
  //   );
  // }
  //
  // Future<void> deleteMarker(String id) async {
  //   final db = await database;
  //   await db.delete(
  //     'markers',
  //     where: 'id = ?',
  //     whereArgs: [id],
  //   );
  // }
  Future<void> updateMarker(MarkerModel model) async {
    final db = await database;
    await db.update(
      'markers',
      model.toMap(),
      where: 'markerId = ?',
      whereArgs: [model.markerId],
    );
  }

  Future<void> deleteMarker(String markerId) async {
    final db = await database;
    await db.delete(
      'markers',
      where: 'markerId = ?',
      whereArgs: [markerId],
    );
  }


  Future<List<MarkerModel>> getMarkers() async {
    final db = await database;
      final maps = await db.query('markers');
    return maps.map((e) => MarkerModel.fromMap(e)).toList();
  }
  //   Future<List<Map<String, dynamic>>>getMarkers() async {
  //   final db = await database;
  //   return await db.query('markers');
  // }
}
