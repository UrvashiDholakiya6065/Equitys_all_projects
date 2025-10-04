

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PracticeController extends GetxController{
  RxBool isTap=false.obs;
  RxList textList=[].obs;

  void clear(){
    textList.clear();
    update();
  }
  void addAll(){
    textList.add(TextFormField(decoration: InputDecoration(border: OutlineInputBorder()),));
    update();
  }
}