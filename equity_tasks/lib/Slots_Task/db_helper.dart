import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper2 {
  static final DbHelper2 instance = DbHelper2._internal();

  factory DbHelper2() => instance;

  DbHelper2._internal();

  static Database? _database;

  Future<Database> get dataBase async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), 'slots.db');
    return openDatabase(path, version: 1, onCreate: _createDatabase);
  }

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute(
      'CREATE TABLE IF NOT EXISTS slots (id INTEGER PRIMARY KEY, date TEXT, time TEXT , notes TEXT)',
    );
  }

  Future<void> insertDb({required String date, required String time,required String notes}) async {
    Database db = await dataBase;
    await db.insert('slots', {'date': date, 'time': time,'notes':notes});
  }

  Future<List<Map<String, dynamic>>> readDb({required String dateFor}) async {
    Database db = await dataBase;
    return await db.query('slots', where: 'date = ?', whereArgs: [dateFor]);
  }
}
