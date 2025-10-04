import 'package:sqflite/sqflite.dart';

import 'package:path/path.dart';

class DbHelper {
  static final DbHelper dbHero = DbHelper();
  static Database? _database;

  Future<Database> get dataBase async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), 'my_table.db');
    return openDatabase(path, version: 1, onCreate: _createDatabase);
  }

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute(''' CREATE TABLE my_table (
        id INTEGER PRIMARY KEY AUTOINCREMENT, 
        title TEXT,
        dis TEXT,date TEXT,isDone INTEGER,startTime TEXT, laps TEXT)''');
  }

  Future<int> insertDb(Map<String, dynamic> row) async {
    Database db = await dbHero.dataBase;
    return await db.insert('my_table', row);
  }

  Future<List<Map<String, dynamic>>> readDb() async {
    Database db = await dbHero.dataBase;
    return await db.query('my_table');
  }
  

  Future<int> delateDb(int id) async {
    Database db= await dbHero.dataBase;
    return db.delete('my_table',where: 'id = ?',whereArgs: [id]);
  }

  Future<int> updateDb(Map<String,dynamic> row) async {
    Database db= await dbHero.dataBase;
    var id=row['id'];
    return db.update('my_table', row,where: 'id = ?',whereArgs: [id]);
  }
  Future<int> updateIsDone(Map<String,dynamic> row) async {
    Database db= await dbHero.dataBase;
    var id=row['id'];
    return db.update('my_table', row,where: 'id = ?',whereArgs: [id]);
  }
  Future<int> updateIsLaps(Map<String,dynamic> row) async {
    Database db= await dbHero.dataBase;
    var id=row['id'];
    return db.update('my_table', row,where: 'id = ?',whereArgs: [id]);
  }
  Future<int> deleteLaps(int id) async {
    Database db= await dbHero.dataBase;
    return db.delete('my_table',where: 'id = ?',whereArgs: [id]);
  }
}





