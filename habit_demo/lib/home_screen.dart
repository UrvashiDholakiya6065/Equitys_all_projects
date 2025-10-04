import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:habit_demo/create_habit.dart';
import 'package:habit_demo/habit_controller.dart';

class HomeScreen extends StatelessWidget {
   HomeScreen({super.key});
  final controller =Get.put(HabitController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Get.to(CreateHabit());
      },child: Icon(CupertinoIcons.add),),
    );
  }
}
