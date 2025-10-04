import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/db_helper.dart';
import 'package:todo_app/db_model.dart';
import 'package:todo_app/home_screen.dart';

class AddNote extends StatefulWidget {

  // late Future<List<NoteModel>> listData;

  AddNote({super.key,});

  @override
  State<AddNote> createState() => _AddNoteState();
}

class _AddNoteState extends State<AddNote> {
  TextEditingController titleController = TextEditingController();
  TextEditingController disController = TextEditingController();

  // List<ModelClass> dataList=[];
  DbHelper? dbHelper;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    noteList= DbHelper().getDataList();
  }




 late List<NoteModel> noteList;




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              // if (titleController.text.isNotEmpty &&
              //     disController.text.isNotEmpty) {
                dbHelper!
                    .insert(
                      NoteModel(
                        title:titleController.text,
                        dis: disController.text
                      ),
                    )
                    .then((value) {
                  setState(() {
                    noteList=dbHelper!.getDataList();
                  });
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder:
                          (context) => HomeScreen(
                          noteList: noteList,
                          ),
                    ),
                  );
                      print('data add');
                }).onError((error,stackTrace){
                  print(error.toString());
                });
                // setState(() {
                //   // widget.listData.add(
                //   //   NoteModel(
                //   //     titleController: titleController.text,
                //   //     disController: disController.text,
                //   //   ),
                //   // );
                //   setState(() {
                //   });
                // });

                Navigator.pop(context);
                setState(() {});
                // Navigator.of(context).pu(MaterialPageRoute(
                //     builder: (context) =>
                //         HomeScreen(listData: dataList,)), (route)=>false);
                // print(widget.listData.length);

              // Navigator.of(context).push(
              //   MaterialPageRoute(
              //     builder:
              //         (context) => HomeScreen(
              //           titlecontroller: titleController.text,
              //           discontroller: disController.text,
              //         ),
              //   ),
              // );
            },
            icon: Icon(Icons.done),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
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
          ],
        ),
      ),
    );
  }
}
