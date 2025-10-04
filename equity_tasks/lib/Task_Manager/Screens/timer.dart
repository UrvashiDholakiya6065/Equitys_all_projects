import 'dart:async';
import 'dart:convert';

import 'package:equity_tasks/Task_Manager/Screens/Home.dart';
import 'package:equity_tasks/const/const.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../DataBase/db_helper.dart';
import '../DataBase_Model/db_model.dart';

class TaskTimer extends StatefulWidget {
  final NoteModel model;

  TaskTimer({super.key, required this.model});

  @override
  State<TaskTimer> createState() => _TaskTimerState();
}

class _TaskTimerState extends State<TaskTimer> {
  Timer? timer;
  bool isStart = false;
  Duration seconds = Duration.zero;
  List lapsList = [];
  Duration? date;
  DateTime? startTime;

  String timeFormate(Duration duration) {
    String twoDigit(int n) => n.toString().padLeft(2, '0');
    String hour = twoDigit(duration.inHours);
    String min = twoDigit(duration.inMinutes.remainder(60));
    String sec = twoDigit(duration.inSeconds.remainder(60));
    return "$hour:$min:$sec";
  }

  void startWatch() {
    setState(() {
      isStart = true;
      startTime = DateTime.now();
      logger.f("startTime${startTime}");
    });

    timer = Timer.periodic(Duration(seconds: 1), (time) {
      setState(() {
        seconds += Duration(seconds: 1);
      });
    });
  }

  void updateDone(bool done, NoteModel model) {
    Map<String, dynamic> data = {'isDone': done, 'id': model.id};
    print(
      "ID :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::${model.id}",
    );
    logger.f("Print data:::${data}");

    DbHelper().updateIsDone(data);
    getData();
    Repo().navigation(Home(), context);
  }

  Future<void> getData() async {
    try {
      setState(() {});
      var l = await DbHelper().readDb();
      lapsList = l.map((e) => NoteModel.fromJson(e)).toList();
    } catch (e) {
      print(e);
    } finally {
      setState(() {});
    }
  }

  void pauseWatch() {
    timer?.cancel();
    setState(() {
      isStart = false;
    });

    if (startTime != null) {
      Duration diff = DateTime.now().difference(startTime!);

      logger.f("diff${diff}");

      String formatted = timeFormate(diff);

      logger.f("Formated Timemememm${formatted}");

      lapsList.add(formatted);
      updateLaps(jsonEncode(lapsList), widget.model.id);
      updateTime(timeFormate(seconds), widget.model.id ?? 0);
    }
  }

  void reSet() {
    timer?.cancel();
    seconds = Duration.zero;
    lapsList.clear();
    isStart = false;
  }

  void updateTime(String time, int id) {
    Map<String, dynamic> data = {'startTime': time, 'id': id};
    logger.i(
      "ID Timer:::::::::::::::::::::::::::::::::::::::::::::::::::::::::::${data}",
    );
    DbHelper().updateIsDone(data);
  }

  void updateLaps(laps, id) {
    Map<String, dynamic> data = {'laps': laps, 'id': id};
    logger.i(
      "Dta Timer:::::::::::::::::::::::::::::::::::::::::::::::::::::::::::${id}",
    );
    DbHelper().updateIsLaps(data);
  }

  @override
  void initState() {
    // TODO: implement initState

    super.initState();

    if (widget.model.startTime != null && widget.model.laps!.isNotEmpty) {
      date = parseDuration(widget.model.startTime!);
      setState(() {
        seconds = date!;
      });
      logger.i(seconds);

      lapsList = jsonDecode(widget.model.laps!);
      logger.i(lapsList);
    }
  }

  Duration parseDuration(String s) {
    int hours = 0;
    int minutes = 0;
    int sec;
    List<String> parts = s.split(':');
    if (parts.length > 2) {
      hours = int.parse(parts[parts.length - 3]);
    }
    if (parts.length > 1) {
      minutes = int.parse(parts[parts.length - 2]);
    }
    sec = (int.parse(parts[parts.length - 1]));
    var d = Duration(hours: hours, minutes: minutes, seconds: sec);
    logger.i("sec ::::::::${d}");
    return d;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Timer'),
        leading: IconButton(
          onPressed: () {
            Repo().navigation(Home(), context);
          },
          icon: Icon(CupertinoIcons.back),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Center(
          child: Column(
            children: [
              Text(widget.model.title),
              Text(widget.model.dis),
              Text(widget.model.date),
              SizedBox(height: 60),
              Text(
                timeFormate(seconds),
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 70),
              Container(
                width: double.infinity,
                height: 120,
                // color: Colors.black,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: lapsList.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        width: 120,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        // deleteLaps(widget.model.id ?? 0);
                                      });
                                    },
                                    child: Icon(Icons.delete, size: 20),
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 10, left: 15),
                              child: Text(
                                '${index + 1}',
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 10, left: 15),
                              child: Text(
                                lapsList[index],
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 30),
              (widget.model.isDone == true)
                  ? Text('Total Time : ${timeFormate(seconds)}')
                  : Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          startWatch();
                        },
                        child: Container(
                          height: 50,
                          width: 140,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(80),
                          ),
                          child: Center(
                            child: Text(
                              'START',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 5),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            pauseWatch();
                            logger.i(widget.model.id);
                            // updateLaps(jsonEncode(lapsList), widget.model.id);
                            // var cur=seconds-lapsList[0];
                            // logger.i("cur$cur");
                          });
                          // if (isStart) {
                          //   setState(() {
                          //     pauseWatch();
                          //
                          //     // updateData();
                          //   });
                          // } else {
                          //   setState(() {
                          //     startWatch();
                          //   });
                          // }
                        },
                        child: Container(
                          height: 50,
                          width: 140,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(80),
                          ),
                          child: Center(
                            child: Text(
                              'PAUSE',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ),

                    ],
                  ),
              SizedBox(height: 15),
              widget.model.isDone == true
                  ? Container()
                  : GestureDetector(
                    onTap: () {
                      setState(() {
                        updateDone(true, widget.model);
                      });
                    },
                    child: Container(
                      height: 50,
                      width: 140,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(80),
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.restart_alt, color: Colors.white),
                            SizedBox(width: 10),
                            Text('Done', style: TextStyle(color: Colors.white)),
                          ],
                        ),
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
