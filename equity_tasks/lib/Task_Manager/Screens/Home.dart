import 'package:equity_tasks/Task_Manager/Screens/timer.dart';
import 'package:equity_tasks/const/const.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:logger/logger.dart';

import '../../Home/home_screen.dart';
import 'add_note.dart';
import '../DataBase/db_helper.dart';
import '../DataBase_Model/db_model.dart';

class Home extends StatefulWidget {
  Home({super.key});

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

  bool isLoading = false;

  Future<void> getData() async {
    try {
      setState(() {
        isLoading = true;
      });
      var l = await DbHelper().readDb();
      notes = l.map((e) => NoteModel.fromJson(e)).toList();

      print("list::::${l.length}--${notes.length}");
    } catch (e) {
      print(e);
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> deleteData(int id) async {
    await DbHelper().delateDb(id);
    getData();
  }

  void updateDone(bool done, NoteModel model) {
    Map<String, dynamic> data = {'isDone': done, 'id': model.id};
    print(
      "ID :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::${model.id}",
    );

    DbHelper().updateIsDone(data);
    getData();
  }

  @override
  Widget build(BuildContext context) {
    print(notes.length);
    print(notes.map((e) => e.toMap()));

    Map<String, List<NoteModel>> sortingList = {};

    for (var task in notes) {
      sortingList.putIfAbsent(task.date, () => []).add(task);
    }
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Repo().navigation(HomeScreen(), context);
          },
          icon: Icon(CupertinoIcons.back),
        ),
        title: Text('Task Manager'),
        automaticallyImplyLeading: true,
      ),

      body:
          isLoading
              ? Center(child: CircularProgressIndicator())
              : sortingList.isEmpty
              ? Center(child: Text('No Data'))
              : ListView(
                children:
                    sortingList.entries.map((entry) {
                      return Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Padding(
                              padding: const EdgeInsets.all(14.0),
                              child: Text(
                                entry.key.split(" ")[0],
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          ...entry.value.map((note) {
                            return Card(
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Checkbox(
                                            value: note.isDone,
                                            onChanged: (value) {
                                              if (DateUtils.isSameDay(
                                                DateTime.now(),
                                                DateTime.parse(note.date),
                                              )) {
                                                if (note.isDone == false) {
                                                  setState(() {
                                                    updateDone(value!, note);
                                                    // print("isDone@@@@@@@$isDone");
                                                  });
                                                } else {
                                                  Fluttertoast.showToast(
                                                    msg: "Alreday Complated",
                                                  );
                                                }
                                              } else if (DateTime.now().isAfter(
                                                DateTime.parse(note.date),
                                              )) {
                                                Fluttertoast.showToast(
                                                  msg: "Past Date",
                                                );
                                              } else if (DateTime.now()
                                                  .isBefore(
                                                    DateTime.parse(note.date),
                                                  )) {
                                                Fluttertoast.showToast(
                                                  msg: "Future Date",
                                                );
                                              }
                                            },
                                          ),
                                          SizedBox(width: 10),
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                note.title,
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              SizedBox(height: 5),
                                              Text(
                                                note.dis,
                                                style: TextStyle(fontSize: 14),
                                              ),
                                              SizedBox(height: 5),
                                              Text(
                                                note.isDone
                                                    ? 'Complated'
                                                    : 'Pendding',
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  color:
                                                      note.isDone
                                                          ? Colors.green
                                                          : Colors.red,
                                                ),
                                              ),
                                              SizedBox(height: 5),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              logger.d(
                                                "HERE IS START::: ${note.startTime}",
                                              );
                                              if (DateUtils.isSameDay(
                                                DateTime.now(),
                                                DateTime.parse(note.date),
                                              )) {

                                              } else if (DateTime.now()
                                                  .isAfter(
                                                DateTime.parse(note.date),
                                              )) {
                                                Fluttertoast.showToast(
                                                  msg: "Past Date",
                                                );
                                              } else if (DateTime.now()
                                                  .isBefore(
                                                DateTime.parse(note.date),
                                              )) {
                                                Fluttertoast.showToast(
                                                  msg: "Future Date",
                                                );
                                              }
                                              Repo().navigation(
                                                TaskTimer(model: note),
                                                context,
                                              );
                                            },
                                            child: Icon(Icons.timer),
                                          ),
                                          SizedBox(width: 8),
                                          GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                if (DateUtils.isSameDay(
                                                  DateTime.now(),
                                                  DateTime.parse(note.date),
                                                )) {
                                                  if (note.isDone == false) {
                                                    // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>AddNote(data: note)));
                                                    Repo().navigation(
                                                      AddNote(data: note),
                                                      context,
                                                    );
                                                  } else {
                                                    Fluttertoast.showToast(
                                                      msg: "Already Complated",
                                                    );
                                                  }
                                                } else if (DateTime.now()
                                                    .isAfter(
                                                      DateTime.parse(note.date),
                                                    )) {
                                                  Fluttertoast.showToast(
                                                    msg: "Past Date",
                                                  );
                                                } else if (DateTime.now()
                                                    .isBefore(
                                                      DateTime.parse(note.date),
                                                    )) {
                                                  Fluttertoast.showToast(
                                                    msg: "Future Date",
                                                  );
                                                }

                                                // if (DateUtils.isSameDay(
                                                //       DateTime.now(),
                                                //       DateTime.parse(note.date),
                                                //     ) &&
                                                //     note.isDone == false) {
                                                //   Navigator.of(context).push(
                                                //     MaterialPageRoute(
                                                //       builder:
                                                //           (context) => AddNote(
                                                //             data: note,
                                                //           ),
                                                //     ),
                                                //   );
                                                // } else {
                                                //   note.isDone == true
                                                //       ? Fluttertoast.showToast(
                                                //         msg:
                                                //             "Already Passed Complated Task",
                                                //       )
                                                //       : Fluttertoast.showToast(
                                                //         msg:
                                                //             "Already Passed Date",
                                                //       );
                                                // }
                                              });
                                            },
                                            child: Icon(Icons.edit),
                                          ),
                                          SizedBox(width: 8),
                                          GestureDetector(
                                            onTap: () {
                                              deleteData(note.id ?? 0);
                                            },
                                            child: Icon(Icons.delete),
                                          ),
                                          SizedBox(width: 8),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      );
                    }).toList(),
              ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Repo().navigation(AddNote(data: NoteModel()), context);
        },
        child: Icon(CupertinoIcons.add),
      ),
    );
  }
}
