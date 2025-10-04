import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:habit_demo/habit_controller.dart';
import 'package:habit_demo/model.dart';

class CreateHabit extends StatefulWidget {
   CreateHabit({super.key});

  @override
  State<CreateHabit> createState() => _CreateHabitState();
}

class _CreateHabitState extends State<CreateHabit> {
  final controller =Get.find<HabitController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Create habit'),
        actions: [
          IconButton(onPressed: (){

          }, icon: Icon(Icons.done))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextFormField(
              controller: controller.habitController,
            ),
            Expanded(
              child: ListView.builder(
                  itemCount: controller.list.length,
                  itemBuilder: (context,index){
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    title: InkWell(
                        onTap: (){
                          controller.isSelected.value=!controller.isSelected.value;
                          print("IsSelected:::${controller.isSelected.value}");
                        },
                        child: Text(controller.list[index])),
                    leading: controller.isSelected.value==true?IconButton(onPressed: (){}, icon: Icon(Icons.done)):SizedBox()
                  )
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}
