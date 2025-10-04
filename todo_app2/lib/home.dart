import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'add_note.dart';
import 'db_helper.dart';
import 'db_model.dart';

class Home extends StatefulWidget {
  List<NoteModel>? noteList;

  Home({super.key, this.noteList});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {


  // List<Map<String, dynamic>> notes = [];
  List<NoteModel> notes = [];

  @override
  void initState() {
    // TODO: implement initState
    getData();
    super.initState();
  }

  Future<void> getData() async {
    var l = await DbHelper().readDb();
    notes = l.map((e) => NoteModel.fromJson(e)).toList();

    setState(() {
      // notes = widget.noteList ?? [];
    });

    print("Data list::::${l.length}--${notes.length}");
  }

  Future<void> deleteData(int id) async {
    await DbHelper().delateDb(id);
    getData();
  }

  // void addTodo() async {
  //   final title = titleController.text;
  //   final dis = disController.text;
  //   // final cheak=isCheak;
  //
  //   final todo = NoteModel(title: title, dis: dis,date: selectedDate.toString(),isDone: isDone?1:0);
  //   print("@@@@@@@@@@@@@$todo");
  //   await DbHelper().insertDb(todo.toMap());
  //   await getData();
  // }




  bool isDone = false;


  @override
  Widget build(BuildContext context) {
    print(notes.length);
    return Scaffold(
      appBar: AppBar(title: Text('Task Manager')),
      body:
      (notes.isEmpty)
          ? Center(child: Text('No Data'))
          : ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index) {
          return Card(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Checkbox(
                      value: notes[index].isDone == 0 ? false : true,
                      onChanged: (value) {
                        setState(() {
                          notes[index].isDone == 1 ? false : true;
                          isDone = value!;
                          print("isDone@@@@@@@$isDone");
                        });
                      },
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          notes[index].title ?? "",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          notes[index].dis ?? "",
                          style: TextStyle(fontSize: 14),
                        ),
                        SizedBox(height: 5),
                        Text(
                          notes[index].date.split(" ")[0] ?? "",
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () {

                        Navigator.of(context).push(MaterialPageRoute(builder: (context)=>AddNote(data: notes[index],)));
                      },
                      icon: Icon(Icons.edit, size: 18),
                    ),
                    IconButton(
                      onPressed: () async {
                        await deleteData(notes[index].id ?? 0);
                      },
                      icon: Icon(CupertinoIcons.delete, size: 18),
                    ),
                  ],
                ),
              ],
            ),
          );
          // return ListTile(
          //   leading: Checkbox(value: isChecked, onChanged: (value){
          //     setState(() {
          //       isChecked=value!;
          //     });
          //   }),
          //   title: Text(notes[index].date.split(" ")[0] ??""),
          //   subtitle: Text(notes[index].dis??""),
          //   trailing: ,
          // );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => AddNote(data: NoteModel(),)));
        },
        child: Icon(CupertinoIcons.add),
      ),
    );
  }
}
