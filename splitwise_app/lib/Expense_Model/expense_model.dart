// class ExpenseModel {
//   int? id;
//   int groupId;
//   String title;
//   double amount;
//   int paidBy;
//   String datetime;
//
//   ExpenseModel({
//     this.id,
//     required this.groupId,
//     required this.title,
//     required this.amount,
//     required this.paidBy,
//     required this.datetime,
//   });
//
//   Map<String, dynamic> toMap() {
//     return {
//       'id': id,
//       'group_id': groupId,
//       'title': title,
//       'amount': amount,
//       'paid_by': paidBy,
//       'datetime': datetime,
//     };
//   }
//
//   factory ExpenseModel.fromMap(Map<String, dynamic> map) {
//     return ExpenseModel(
//       id: map['id'],
//       groupId: map['group_id'],
//       title: map['title'],
//       amount: map['amount'],
//       paidBy: map['paid_by'],
//       datetime: map['datetime'],
//     );
//   }
// }
// Future<void> addExpense({
//   required int groupId,
//   required String title,
//   required double totalAmount,
//   required int paidBy,
//   required List<int> splitAmongUserIds,
// }) async {
//   final db = await DBHelper.instance.database;
//
//   // Insert expense
//   final expenseId = await db.insert('expenses', {
//     'group_id': groupId,
//     'title': title,
//     'amount': totalAmount,
//     'paid_by': paidBy,
//     'datetime': DateTime.now().toIso8601String(),
//   });
//
//   // Equal split
//   double splitAmount = totalAmount / splitAmongUserIds.length;
//
//   // Insert splits
//   for (int userId in splitAmongUserIds) {
//     await db.insert('expense_splits', {
//       'expense_id': expenseId,
//       'user_id': userId,
//       'amount': splitAmount,
//     });
//   }
// }
