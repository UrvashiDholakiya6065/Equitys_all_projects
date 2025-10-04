import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/db_helper.dart';

import 'add_note.dart';
import 'db_model.dart';

class HomeScreen extends StatefulWidget {
  List<NoteModel>? noteList;

  HomeScreen({this.noteList});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // List<ModelClass> listData=[];
  //
  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  //   dbHelper=DbHelper();
  //   loadData();
  // }
  // loadData()async{
  //   noteList=dbHelper!.getDataList();
  // }
  //
  // DbHelper? dbHelper;
  // late Future<List<NoteModel>> noteList;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Note'),
        actions: [TextButton(onPressed: () {}, child: Text('Edit'))],
      ),
      body:(widget.noteList == null)?
            Text('No Data Found'): ListView.builder(
            itemCount: widget.noteList?.length,
            itemBuilder: (context, index) {
              return  ListTile(
                    title: Text(widget.noteList![index].title),
                  );
            },
          ),

      // body: ListView.builder(
      //
      //     itemCount: listData.length,
      //     itemBuilder: (context,index){
      //       return ListTile(
      //         title: Text(listData[index].titleController),
      //         subtitle: Text(listData[index].disController),
      //       );
      //     }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => AddNote()));
        },
        child: Icon(CupertinoIcons.add),
      ),
    );
  }
}
