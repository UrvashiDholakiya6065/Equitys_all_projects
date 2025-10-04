import 'dart:convert';

import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;

import '../const/const.dart';
import '../mystore_task/model/auth_model.dart';

class getController extends GetxController{

  RxBool light=false.obs;
  RxInt count=0.obs;
  RxList<CateModel> categoriesList = <CateModel>[].obs;
  RxBool isLoading=false.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    getCategories();
    super.onInit();
  }
  Future<List<CateModel>> getCategories() async {
    try {
      // isLoading=false.obs;

      final response = await http.get(
        Uri.parse('https://api.escuelajs.co/api/v1/categories'),
      );
      print(response.body);

      var data = jsonDecode(response.body) as List<dynamic>;
      print("jsdjojdj===================${data}");


      categoriesList.value = data.map((e) => CateModel.fromJson(e)).toList();
      print("Task:-------------------------- ${categoriesList.length}");

      // categoriesList.addAll(task);

      if (response.statusCode == 200) {

        logger.i("succesfully get categories ");
      } else {
        logger.e("failed");
      }

    } catch (e) {
      logger.e('Error found, Error ===============>>>>>>>>>>  $e');
    }finally{
      // isLoading=true.obs;
    }
    update();
    return categoriesList;
  }
}