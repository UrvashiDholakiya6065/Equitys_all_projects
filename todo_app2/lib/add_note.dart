import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todo_app2/db_helper.dart';
import 'package:todo_app2/db_model.dart';
import 'package:todo_app2/home.dart';
import 'package:todo_app2/todo_repository.dart';

class AddNote extends StatefulWidget {
  // late Future<List<NoteModel>> listData;
  NoteModel data = NoteModel();

  AddNote({super.key, required this.data});

  @override
  State<AddNote> createState() => _AddNoteState();
}

class _AddNoteState extends State<AddNote> {
  TextEditingController titleController = TextEditingController();
  TextEditingController disController = TextEditingController();
  List<NoteModel> todoList = [];
  DateTime? selectedDate;

  // void loadTodos() async {
  //   // final todos = await TodoRepository().getAllTodos();
  //   setState(() {
  //     todoList = todos;
  //   });
  // }
  Future<void> getData() async {
    var l = await DbHelper().readDb();
    todoList = l.map((e) => NoteModel.fromJson(e)).toList();

    setState(() {
      // notes = widget.noteList ?? [];
    });

    print(
      "Data list::::${l.length}--${todoList.length}${todoList.map((e) => e.toMap())}",
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("Notes model::: ${widget.data.toMap()}");
    if (widget.data.id != 0) {
      titleController.text = widget.data.title;
      disController.text = widget.data.dis;
      selectedDate = DateTime.tryParse(widget.data.date);
    }
  }

  void addTodo() async {
    final title = titleController.text;
    final dis = disController.text;
    // final cheak=isCheak;

    final todo = NoteModel(
      title: title,
      dis: dis,
      date: selectedDate.toString(),
      isDone: 0,
    );
    print("@@@@@@@@@@@@@$todo");
    await DbHelper().insertDb(todo.toMap());
    await getData();
  }

  Future<void> showDate() async {
    final DateTime? dateTime = await showDatePicker(
      initialDate: DateTime.now(),
      context: context,
      firstDate: DateTime(2005),
      lastDate: DateTime(2029),
    );
    setState(() {
      selectedDate = dateTime;
    });
  }

  void updateData() async {
    final upData = NoteModel(
      title: titleController.text,
      dis: disController.text,
      date: selectedDate.toString(),
      id: widget.data.id,
    );
    DbHelper().updateDb(upData.toMap());
    print("@@@@@@@@@@@@@${upData.toMap()}");
    getData();
  }

  bool isDone = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              if (widget.data.id != 0) {
                updateData();
              } else {
                addTodo();
              }
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => Home(noteList: todoList),
                ),
                (route) => false,
              );
              // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Home(noteList: todoList,)));
            },
            icon: Icon(Icons.done),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.start,
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              controller: titleController,
              decoration: InputDecoration(
                hintText: "Input Title",
                border: InputBorder.none,
                hintStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.grey,
                ),
              ),
            ),
            TextFormField(
              controller: disController,
              decoration: InputDecoration(
                hintText: "Input Dis",
                border: InputBorder.none,
                hintStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    showDate();
                  },
                  icon: Icon(Icons.date_range),
                ),
                (selectedDate == null)
                    ? Text('Select Date')
                    : Text(selectedDate.toString()),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
