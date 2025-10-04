import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';

import 'package:path/path.dart';
import 'dart:io' as io;

import 'db_model.dart';


class DbHelper{
  static Database? _db; //Data Base Initilize

get db async {
   if(_db !=null){
     return _db;
   }
     _db = await initDatabase();
     return _db;


 }
  initDatabase()async{ //create a Data Base
    io.Directory documentDirectory=await getApplicationDocumentsDirectory();
    String path=join(documentDirectory.path,'todo.db');
    var db=await openDatabase(path,version: 1,onCreate: _onCreate);
    return db;
  }

  _onCreate(Database db, int version)async{
   await db.execute("CREATE TABLE todo (id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT NOT NULL , dis TEXT NOT NULL)");
  }

  insert(NoteModel noteModel)  {
   var dbClient= db;
    dbClient!.insert('todo', noteModel.toMap());
    return noteModel;
  }

  getDataList(){
    var dbClient= db;
    List<Map<String,Object?>> queryResult= dbClient!.query('todo');
   return queryResult.map((e)=>NoteModel.fromMap(e)).toList();
  }

}