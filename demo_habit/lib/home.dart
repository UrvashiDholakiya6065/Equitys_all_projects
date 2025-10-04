
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controller.dart';
import 'habit_card.dart';

class DashboardScreen extends StatelessWidget {
  final controller = Get.put(HabitController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Habit Tracker')),
      body: Obx(() {
        return GridView.builder(
          padding: const EdgeInsets.all(8),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, childAspectRatio: 1.1),
          itemCount: controller.habitList.length,
          itemBuilder: (context, index) {
            return AddHabitScreen();
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(AddHabitScreen()),
        child: Icon(Icons.add),
      ),
    );
  }
}

