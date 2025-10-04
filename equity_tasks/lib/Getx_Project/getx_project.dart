import 'package:equity_tasks/Getx_Project/api_call.dart';
import 'package:equity_tasks/Getx_Project/get_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'demo.dart';

class GetxProject extends StatelessWidget {
   GetxProject({super.key});

  // bool light=false;
  final controller = Get.put(getController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Getx')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Obx(() {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Theme'),

                  Switch(
                    value: controller.light.value,
                    onChanged: (val) {
                      controller.light.value = val;
                      controller.light.value
                          ? Get.changeTheme(ThemeData.dark())
                          : Get.changeTheme(ThemeData.light());
                    },
                  ),
                ],
              );
            }),
            SizedBox(height: 20),

            Obx(() {
              return Row(
                // crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      controller.count.value++;
                    },
                    child: Text('+'),
                  ),
                  SizedBox(width: 15),
                  Text(controller.count.value.toString()),
                  SizedBox(width: 15),
                  ElevatedButton(
                    onPressed: () {
                      if (controller.count.value > 0) controller.count.value--;
                    },
                    child: Text('-'),
                  ),
                ],
              );
            }),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.to(Demo5());
              },
              child: Text('Navigation Push'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.back();
              },
              child: Text('Navigation Back'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.defaultDialog(title: 's;djkjsahkjdhsakh');
                // Get.to(ApiCall());
              },
              child: Text('default Dialog Box'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.to(ApiCall());
              },
              child: Text('Api Call'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.snackbar(
                  'snack',
                  'this Is Snack Bar',
                  colorText:
                      controller.light.value ? Colors.white : Colors.black,
                );
              },
              child: Text('SnackBar'),
            ),
          ],
        ),
      ),
    );
  }
}
