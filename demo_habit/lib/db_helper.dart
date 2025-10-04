import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'model.dart';

class HabitDbHelper {
  static Database? _db;

  static Future<Database> get db async {
    _db ??= await initDb();
    return _db!;
  }

  static Future<Database> initDb() async {
    final path = join(await getDatabasesPath(), 'habit_tracker.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  static Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE habits(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        frequency TEXT,
        icon TEXT,
        color TEXT,
        startDate TEXT,
        completedDates TEXT
      )
    ''');
  }

  static Future<int> insertHabit(HabitModel habit) async {
    final dbClient = await db;
    return await dbClient.insert('habits', habit.toMap());
  }

  static Future<List<HabitModel>> getHabits() async {
    final dbClient = await db;
    final result = await dbClient.query('habits');
    return result.map((e) => HabitModel.fromMap(e)).toList();
  }

  static Future<int> updateHabit(HabitModel habit) async {
    final dbClient = await db;
    return await dbClient.update('habits', habit.toMap(), where: 'id=?', whereArgs: [habit.id]);
  }

  static Future<int> deleteHabit(int id) async {
    final dbClient = await db;
    return await dbClient.delete('habits', where: 'id=?', whereArgs: [id]);
  }
}