
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../Model/categories_model.dart';

class ApiService{

 static Future<List<CategoriesModel>> fetchCategories() async {
    List<CategoriesModel> categoriesList=[];
    final response=await http.get(Uri.parse('https://dummyjson.com/products/categories'));
    print("Status Code::::::------------${response.statusCode}");
    print("Response Body::::::------------${response.body}");
    if(response.statusCode==200){

      var data= jsonDecode(response.body);
      print(data);
      for(var e in data){

        categoriesList.add(CategoriesModel.fromJson(e));
        print(categoriesList.length);
      }

      return categoriesList;
    }else {
      throw Exception('Failed to load categories');
    }
  }
}