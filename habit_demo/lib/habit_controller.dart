import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:habit_demo/model.dart';

class HabitController extends GetxController{

  final habitController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  RxBool isSelected=false.obs;
  RxList<ModelClass> habitList=<ModelClass>[].obs;
   RxList<String> list=<String>[
     'custom',
     'Weekly',
     'Monthly'
   ].obs;
}