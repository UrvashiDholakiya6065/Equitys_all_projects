import 'package:equity_tasks/const/const.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'Home.dart';
import '../DataBase/db_helper.dart';
import '../DataBase_Model/db_model.dart';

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
  TextEditingController dateController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  List<NoteModel> todoList = [];
  DateTime? selectedDate;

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
    super.initState();
    print("Notes model::: ${widget.data.toMap()}");
    if (widget.data.id != 0) {
      titleController.text = widget.data.title;
      disController.text = widget.data.dis;
      dateController.text = widget.data.date.split(" ")[0];
    }
  }

  void addTodo() async {
    final title = titleController.text;
    final dis = disController.text;

    final todo = NoteModel(
      title: title,
      dis: dis,
      date: dateController.text.toString(),
      isDone: false,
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
      selectedDate = dateTime ?? DateTime.now();
    });
  }

  void updateData() async {
    final upData = NoteModel(
      title: titleController.text,
      dis: disController.text,
      date: dateController.text.toString(),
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
        leading: IconButton(
          onPressed: () {
            Repo().navigation(Home(), context);
          },
          icon: Icon(CupertinoIcons.back),
        ),
        actions: [
          IconButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                if (widget.data.id != 0 && widget.data.id != null) {
                  updateData();
                } else {
                  addTodo();
                }

                Repo().navigation(Home(), context);
              }
            },
            icon: Icon(Icons.done),
          ),
        ],
      ),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              TextFormField(
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Enter Title";
                  }
                },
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
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Enter Title";
                  }
                },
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
              TextFormField(
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Enter Title";
                  }
                },
                controller: dateController,
                readOnly: true,
                decoration: InputDecoration(
                  hintText: "Select Date",
                  contentPadding: EdgeInsets.all(15),
                  prefixIcon: GestureDetector(
                    onTap: () {
                      showDate().then((value) {
                        dateController.text =
                            selectedDate.toString().split(" ")[0];
                      });
                    },
                    child: Icon(Icons.date_range),
                  ),
                  border: InputBorder.none,
                  hintStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
