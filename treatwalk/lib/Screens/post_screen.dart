
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:treatwalk/Screens/add_post_screen.dart';
import 'package:treatwalk/Screens/profile_screen.dart';
import 'package:treatwalk/treatwalk_controller/treatwalk_controller.dart';

import 'home_screen.dart';

class PostScreen extends StatelessWidget {
  PostScreen({super.key});

  final  controller = Get.put(TreatWalkController());

  final pages = [
    HomeScreen(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    print("Object model ::${controller.object.toMap()}");
    return Scaffold(
      body: Obx(() => pages[controller.currentIndex.value]),
      bottomNavigationBar: Obx(() {
        return BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: (i) => controller.currentIndex.value = i,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(AddPostScreen());
        },
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
