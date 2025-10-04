import 'package:equity_tasks/Getx_Project/getx_project.dart';
import 'package:equity_tasks/Slots_Task/booked_slots.dart';
import 'package:equity_tasks/Slots_Task/booking_slots.dart';
import 'package:equity_tasks/Task_Manager/Screens/Home.dart';
import 'package:equity_tasks/calendar_task/calendar.table.dart';
import 'package:equity_tasks/const/const.dart';
import 'package:equity_tasks/login_task/login_page.dart';
import 'package:equity_tasks/mystore_task/ApiServices/api_service.dart';
import 'package:equity_tasks/mystore_task/Auth/login.dart';
import 'package:equity_tasks/mystore_task/Auth/sign_up.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../StopWatch_Task/stop_watch.dart';
import '../mystore_task/presntation/home_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    // TODO: implement initState
   setState(() {
     getShared();
   });
    super.initState();
  }
  Future<void> getShared() async {
    setState(() async {
      final SharedPreferences pref=await SharedPreferences.getInstance();

      email= pref.getString('email');
      logger.i("email pref ${pref.getString('email')}");
    });
  }

  bool isCheck=false;
  String? email;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
                onTap: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>LoginPage()));
                },
                child: Text('1 - Login Task')),
            SizedBox(height: 15,),
            GestureDetector(
                onTap: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>CalendarTable()));
                },
                child: Text('2 - Calendar')),
            SizedBox(height: 15,),

            GestureDetector(
                onTap: (){
                 Repo().navigation(Home(), context);
                },
                child: Text('3 - Task Manager')),
            SizedBox(height: 15,),

            GestureDetector(
                onTap: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>StopWatchScreen()));
                },
                child: Text('4 -Stop Watch')),
            SizedBox(height: 15,),

            GestureDetector(
                onTap: (){
                  // ApiServices().checkEmailAndNavigate("rahi@gmail.com", context);
                  if(email!=null){
                   Navigator.of(context).push(MaterialPageRoute(builder: (context)=>HomeScreen2()));
                  }else{
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>LoginScreen()));
                  }

                },
                child: Text('5 -My Store')),
            SizedBox(height: 15,),

            GestureDetector(
                onTap: (){
                  // ApiServices().checkEmailAndNavigate("rahi@gmail.com", context);
                  Get.to(BookingSlots());

                },
                child: Text('6 -Slots')),
            SizedBox(height: 15,),
            Text('6 -Slots2 this is in another file'),
            SizedBox(height: 15,),
            Text('7 -chat app this is in another file'),
            SizedBox(height: 15,),
            InkWell(
                onTap: (){
                  Get.to(GetxProject());
                },
                child: Text('8 -GetxProject')),

          ],
        ),
      ),
    );
  }
}

