// import 'package:todo_app2/db_helper.dart';
// import 'package:todo_app2/db_model.dart';
//
// class TodoRepository {
//   final dbHelper=DbHelper.dbHero;
//
//   Future<int> insert(NoteModel noteModel) async {
//     return await dbHelper.insertDb(noteModel.toMap());
//   }
//   Future<List<NoteModel>> getAllTodos() async {
//     final List<Map<String, dynamic>> maps = await dbHelper.readDb();
//     return List.generate(maps.length, (i) {
//       return NoteModel(
//         id: maps[i]['id'],
//         title: maps[i]['title'],
//         dis: maps[i]['dis'],
//       );
//     });
//   }
//
// }