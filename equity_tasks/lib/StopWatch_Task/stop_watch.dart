import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class StopWatchScreen extends StatefulWidget {
  const StopWatchScreen({super.key});

  @override
  State<StopWatchScreen> createState() => _StopWatchScreenState();
}

class _StopWatchScreenState extends State<StopWatchScreen> {

  List<dynamic> lapsList=[];

  String timeFormate(Duration duration){
    String twoDigit(int n)=>n.toString().padLeft(2,'0');
    String hour=twoDigit(duration.inHours);
    String min=twoDigit(duration.inMinutes.remainder(60));
    String sec=twoDigit(duration.inSeconds.remainder(60));
    return "$hour:$min:$sec";
  }

  void startWatch() {
    setState(() {
      isStart=true;
    });
    if (isStart) {
      timer = Timer.periodic(Duration(seconds: 1), (time) {
        setState(() {
          seconds += Duration(seconds: 1);
        });
      });
    }
  }
  void pauseWatch(){

    timer?.cancel();
    setState(() {
      isStart=false;
    });

  }
  void addLaps(){
    lapsList.add({'laps': 'LAP ${lapsList.length+1}','time':timeFormate(seconds)});
  }
  void deleteLaps(int index){
    lapsList.removeAt(index);
  }
  void reSet(){
    timer?.cancel();
     seconds=Duration.zero;
     lapsList.clear();
     isStart=false;
  }

  Timer? timer;
  bool isStart=false;
  Duration seconds=Duration.zero;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F8FE),
      appBar: AppBar(
        backgroundColor: Color(0xFFF6F8FE),
        title: Text('Stop Watch'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0).copyWith(top: 60),
        child: Column(

          children: [
            Center(
              child: Container(
                height: 200,
                width: 250,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: List.filled(10, BoxShadow(color: Color(0xFFE7EBF7),blurRadius: 20))
                ),
                child: Center(
                  child: Text(timeFormate(seconds),style: TextStyle(fontSize: 30),),
                ),
              ),
            ),
           SizedBox(height: 50,),
           Container(width: double.infinity,height: 150,
           // color: Colors.black,
           child:  ListView.builder(
             scrollDirection: Axis.horizontal,
               itemCount: lapsList.length,
               itemBuilder: (context,index){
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
                                   onTap: (){
                                     setState(() {
                                       deleteLaps(index);
                                     });
                                   },
                                   child: Icon(Icons.delete,size: 20,)),
                             ),

                           ],
                         ),
                         Padding(
                           padding: const EdgeInsets.only(top: 10,left: 15),
                           child: Text(lapsList[index]['laps'],style: TextStyle(fontWeight: FontWeight.w600),),
                         ),
                         Padding(
                           padding: const EdgeInsets.only(top: 10,left: 15),
                           child: Text(lapsList[index]['time'],style: TextStyle(fontWeight: FontWeight.w600),),
                         ),
                       ],
                     ),
                   ),
                 );
               }),),
            SizedBox(height: 50,),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: (){
                    if(isStart){
                      setState(() {
                        pauseWatch();
                      });
                    }else {
                      setState(() {
                        startWatch();
                      });
                    }
                  },
                  child: Container(
                    height: 50,
                    width: 140,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(80)
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(isStart?Icons.pause_rounded:CupertinoIcons.play,color: Colors.white,),
                          SizedBox(width: 10,),
                          Text(isStart?'PAUSE':'START',style: TextStyle(color: Colors.white),)
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 5,),
                GestureDetector(
                  onTap: (){
                    setState(() {
                      reSet();
                    });
                  },
                  child: Container(
                    height: 50,
                    width: 140,
                    decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(80)
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.restart_alt,color: Colors.white,),
                          SizedBox(width: 10,),
                          Text('RESET',style: TextStyle(color: Colors.white),)
                        ],
                      ),
                    ),

                  ),
                ),
              ],
            ),
            SizedBox(height: 20,),
            (isStart)? GestureDetector(
              onTap: (){
                setState(() {
                  addLaps();
                });
              },
              child: Container(
                height: 50,
                width: 140,
                decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(80)
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add,color: Colors.white,),
                      SizedBox(width: 10,),
                      Text('LAPS',style: TextStyle(color: Colors.white),)
                    ],
                  ),
                ),
              ),
            ):Container(),
          ],
        ),
      ),
    );
  }
}
