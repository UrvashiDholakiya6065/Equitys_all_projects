import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static final DBHelper instance = DBHelper._init();
  static Database? _database;

  DBHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('split_expense.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTables,
    );
  }

  Future<void> _createTables(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT
      );
    ''');

    await db.execute('''
      CREATE TABLE groups (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL
      );
    ''');

    await db.execute('''
      CREATE TABLE group_members (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        group_id INTEGER,
        user_id INTEGER,
        FOREIGN KEY(group_id) REFERENCES groups(id),
        FOREIGN KEY(user_id) REFERENCES users(id)
      );
    ''');

    await db.execute('''
      CREATE TABLE expenses (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        group_id INTEGER,
        title TEXT,
        amount REAL,
        paid_by INTEGER,
        datetime TEXT,
        FOREIGN KEY(group_id) REFERENCES groups(id),
        FOREIGN KEY(paid_by) REFERENCES users(id)
      );
    ''');

    await db.execute('''
      CREATE TABLE expense_splits (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        expense_id INTEGER,
        user_id INTEGER,
        amount REAL,
        FOREIGN KEY(expense_id) REFERENCES expenses(id),
        FOREIGN KEY(user_id) REFERENCES users(id)
      );
    ''');
  }
}


Future<void> insertUser(String name, String email) async {
  final db = await DBHelper.instance.database;

  await db.insert('users', {
    'name': name,
    'email': email,
  });
}

Future<int> insertGroup(String name) async {
  final db = await DBHelper.instance.database;

  return await db.insert('groups', {
    'name': name,
  });
}


Future<void> addGroupMember(int groupId, int userId) async {
  final db = await DBHelper.instance.database;

  await db.insert('group_members', {
    'group_id': groupId,
    'user_id': userId,
  });
}

Future<void> addExpense({
  required int groupId,
  required String title,
  required double amount,
  required int paidBy,
  required List<int> splitAmongUserIds,
}) async {
  final db = await DBHelper.instance.database;

  // Insert Expense
  final expenseId = await db.insert('expenses', {
    'group_id': groupId,
    'title': title,
    'amount': amount,
    'paid_by': paidBy,
    'datetime': DateTime.now().toIso8601String(),
  });

  // Equal split
  double splitAmount = amount / splitAmongUserIds.length;

  for (var userId in splitAmongUserIds) {
    await db.insert('expense_splits', {
      'expense_id': expenseId,
      'user_id': userId,
      'amount': splitAmount,
    });
  }
}

Future<List<Map<String, dynamic>>> getAllUsers() async {
  final db = await DBHelper.instance.database;
  return await db.query('users');
}

Future<List<Map<String, dynamic>>> getAllGroups() async {
  final db = await DBHelper.instance.database;
  return await db.query('groups');
}

Future<List<Map<String, dynamic>>> getGroupMembers(int groupId) async {
  final db = await DBHelper.instance.database;

  return await db.rawQuery('''
    SELECT users.* FROM users
    INNER JOIN group_members ON users.id = group_members.user_id
    WHERE group_members.group_id = ?
  ''', [groupId]);
}



Future<List<Map<String, dynamic>>> getGroupExpenses(int groupId) async {
  final db = await DBHelper.instance.database;

  return await db.query('expenses', where: 'group_id = ?', whereArgs: [groupId]);
}

void demoInsert() async {
  await insertUser('Rahul', 'rahul@example.com');
  int groupId = await insertGroup('Goa Trip');

  await addGroupMember(groupId, 1); // Add Rahul to group

  await addExpense(
    groupId: groupId,
    title: 'Hotel',
    amount: 3000,
    paidBy: 1,
    splitAmongUserIds: [1], // Just Rahul for now
  );
}



class UserModel {
  final int? id;
  final String name;
  final String? email;

  UserModel({this.id, required this.name, this.email});

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      name: map['name'],
      email: map['email'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
    };
  }
}

class GroupModel {
  final int? id;
  final String name;

  GroupModel({this.id, required this.name});

  factory GroupModel.fromMap(Map<String, dynamic> map) {
    return GroupModel(
      id: map['id'],
      name: map['name'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
    };
  }
}


class GroupMemberModel {
  final int? id;
  final int groupId;
  final int userId;

  GroupMemberModel({
    this.id,
    required this.groupId,
    required this.userId,
  });

  factory GroupMemberModel.fromMap(Map<String, dynamic> map) {
    return GroupMemberModel(
      id: map['id'],
      groupId: map['group_id'],
      userId: map['user_id'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'group_id': groupId,
      'user_id': userId,
    };
  }
}

class ExpenseModel {
  final int? id;
  final int groupId;
  final String title;
  final double amount;
  final int paidBy;
  final String datetime;

  ExpenseModel({
    this.id,
    required this.groupId,
    required this.title,
    required this.amount,
    required this.paidBy,
    required this.datetime,
  });

  factory ExpenseModel.fromMap(Map<String, dynamic> map) {
    return ExpenseModel(
      id: map['id'],
      groupId: map['group_id'],
      title: map['title'],
      amount: map['amount'],
      paidBy: map['paid_by'],
      datetime: map['datetime'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'group_id': groupId,
      'title': title,
      'amount': amount,
      'paid_by': paidBy,
      'datetime': datetime,
    };
  }
}

class ExpenseSplitModel {
  final int? id;
  final int expenseId;
  final int userId;
  final double amount;

  ExpenseSplitModel({
    this.id,
    required this.expenseId,
    required this.userId,
    required this.amount,
  });

  factory ExpenseSplitModel.fromMap(Map<String, dynamic> map) {
    return ExpenseSplitModel(
      id: map['id'],
      expenseId: map['expense_id'],
      userId: map['user_id'],
      amount: map['amount'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'expense_id': expenseId,
      'user_id': userId,
      'amount': amount,
    };
  }
}

