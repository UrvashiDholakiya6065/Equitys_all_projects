import 'package:sqflite/sqflite.dart';

import 'package:path/path.dart';

import 'UserModel.dart';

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
    final path = join(await getDatabasesPath(), 'user_table');
    return openDatabase(path, version: 1, onCreate: _createDatabase);
  }

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute(''' CREATE TABLE user_table (
        id INTEGER PRIMARY KEY AUTOINCREMENT, 
        userEmail TEXT,
        userName TEXT,
        password TEXT,
        mobileNo TEXT)''');
  }

  Future<int> insertDb(Map<String, dynamic> row) async {
    Database db = await dbHero.dataBase;
    return await db.insert('user_table', row);
  }

  Future<List<Map<String, dynamic>>> readDb() async {
    Database db = await dbHero.dataBase;
    return await db.query('user_table');
  }

  Future<UserModel?> loginUser(String email, String password) async {
    final db = await dbHero.dataBase;
    final data = await db.query(
      "user_table",
      where: "userEmail = ? AND password = ?",
      whereArgs: [email, password],
    );
    if (data.isNotEmpty) {
      return UserModel.fromMap(data.first);
    }
    return null;
  }
}
