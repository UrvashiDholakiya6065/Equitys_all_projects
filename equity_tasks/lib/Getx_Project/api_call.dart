
import 'package:equity_tasks/Getx_Project/get_controller.dart';
import 'package:equity_tasks/mystore_task/ApiServices/api_service.dart';
import 'package:equity_tasks/mystore_task/model/auth_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class ApiCall extends StatelessWidget {
   ApiCall({super.key});

  final controller=Get.find<getController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Api Call')),
      body: Obx((){
        return ListView.builder(
          itemCount: controller.categoriesList.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(children: [Text(controller.categoriesList[index].name)]),
            );
          },
        );
      })
    );
  }
}
