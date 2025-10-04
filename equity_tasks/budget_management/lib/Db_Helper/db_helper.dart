import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../Budget_Model/budget_model.dart';


class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'budget.db');

    return await openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE budgets (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          month TEXT,
          income INTEGER,
          extraIncome INTEGER,
          expenses INTEGER,
          leaveDay INTEGER,
          leaveDeductAmount INTEGER,
          availableBudget INTEGER,
          savings INTEGER,
          total INTEGER
        )
      ''');
    });
  }

  Future<void> insertBudget(BudgetModel budget) async {
    final db = await database;
    await db.insert('budgets', budget.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<BudgetModel>> getBudgets() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('budgets');
    return maps.map((map) => BudgetModel.fromMap(map)).toList();
  }
}