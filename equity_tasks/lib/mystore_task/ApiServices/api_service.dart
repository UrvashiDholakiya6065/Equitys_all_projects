import 'dart:convert';
import 'dart:io';

import 'package:equity_tasks/const/const.dart';
import 'package:equity_tasks/mystore_task/Auth/login.dart';
import 'package:equity_tasks/mystore_task/Auth/sign_up.dart';
import 'package:equity_tasks/mystore_task/model/auth_model.dart';
import 'package:equity_tasks/mystore_task/model/product_model.dart';
import 'package:equity_tasks/mystore_task/presntation/home_screen.dart';
import 'package:equity_tasks/mystore_task/presntation/product_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  static bool isLoading=false;
  List<CateModel> categoriesList = [];
  List<ProductModel> productsList = [];
  Future<void> userSignup(String name,
      String email,
      String password,
      String avatar,
      BuildContext context) async {
    try {
      isLoading=true;
      final response = await http.post(
        Uri.parse('https://api.escuelajs.co/api/v1/users'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'avatar': avatar,
        }),
      );
      if (response.statusCode == 201) {
        logger.i("succesfully create user");
        Repo().navigation(LoginScreen(), context);
        return;
      } else {
        logger.e("failed");
        // Fluttertoast.showToast(msg: "Alreddy user Sign up Please Enter New email");
      }
    } catch (e) {
      logger.e('Error found, Error ===============>>>>>>>>>>  $e');
    }
    finally{
      isLoading=false;
    }
  }

  Future<void> userLogin(String email,
      String password,
      BuildContext context) async {
    try {
      isLoading=true;
      final response = await http.post(
        Uri.parse('https://api.escuelajs.co/api/v1/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      if (response.statusCode == 201) {
        logger.i("succesfully login user");
       Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context)=>HomeScreen2()), (route)=>false);
        return;
      } else {
        Fluttertoast.showToast(msg: "Sigup After Login this User");
        logger.e("failed");
      }
    } catch (e) {
      logger.e('Error found, Error ===============>>>>>>>>>>  $e');
    }
    finally{
      isLoading=false;
    }
  }

  Future<List<CateModel>> getCategories() async {

    try {
      isLoading=true;
      final response = await http.get(
        Uri.parse('https://api.escuelajs.co/api/v1/categories'),
      );
      print(response.body);

      var data = jsonDecode(response.body) as List<dynamic>;
      print("jsdjojdj===================${data}");


      categoriesList = data.map((e) => CateModel.fromJson(e)).toList();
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
   isLoading=false;
    }
    return categoriesList;
  }

  Future<List<ProductModel>> getProducts(String Catid) async {

    try {
      isLoading=true;
      final response = await http.get(
        Uri.parse('https://api.escuelajs.co/api/v1/categories/$Catid/products'),
      );
      print(response.body);

      var data = jsonDecode(response.body) as List<dynamic>;
      print("jsdjojdj===================${data}");


      productsList = data.map((e) => ProductModel.fromJson(e)).toList();
      print("Task:-------------------------- ${productsList.length}");

      // categoriesList.addAll(task);

      if (response.statusCode == 200) {
        logger.i("succesfully get categories ");

      } else {
        logger.e("failed");
      }
    } catch (e) {
      logger.e('Error found, Error ===============>>>>>>>>>>  $e');
    }finally{
      isLoading=false;
    }
    return productsList;
  }

  Future<void> addCategories(CateModel model,
      BuildContext context) async {

 try{
   isLoading=true;
   final response = await http.post(
     Uri.parse("https://api.escuelajs.co/api/v1/categories/"),
     headers: {'Content-Type': 'application/json'},

     body: jsonEncode({
       "name": model.name,
       "image": model.image
     }),
   );
   final data=jsonDecode(response.body);
   logger.i("Add Categorie Response ${data}");

   if (response.statusCode == 201) {

     Repo().navigation(HomeScreen2(), context);

     logger.f("Add CateGories");
     // Navigator.of(context).pop(true);

     print("Task:-------------------------- ${categoriesList.length}");

   } else {
     logger.e("Failed add Categories");
   }
 }catch(e){
   logger.e('Error found, Error ===============>>>>>>>>>>  $e');
 }finally{
   isLoading=false;
 }

  }

  Future<void> updateCategories(CateModel model,
      BuildContext context) async {
   try{
     isLoading=true;
     final response = await http.put(
       Uri.parse("https://api.escuelajs.co/api/v1/categories/${model.id}"),
       headers: {'Content-Type': 'application/json'},
       body: jsonEncode({
         "name": model.name,
         "image": model.image
       }),
     );
     if (response.statusCode == 200) {
       logger.f("update CateGories");
       Repo().navigation(HomeScreen2(), context);
     } else {
       logger.e("Failed update Categories");
     }
   }catch (e){
     logger.e('Error found, Error ===============>>>>>>>>>>  $e');
   }finally{
     isLoading=false;
   }
  }
  Future<void> deleteCategories(CateModel model,
      BuildContext context) async {
    final response = await http.delete(
      Uri.parse("https://api.escuelajs.co/api/v1/categories/${model.id}"),
      headers: {'Content-Type': 'application/json'},
    );
    if (response.statusCode == 200) {
      logger.f("delete Categories");
      Repo().navigation(HomeScreen2(), context);
    } else {
      logger.e("Failed delete Categories");
    }
  }

  Future<void> addProducts(ProductModel model,BuildContext context,String cateId) async {
    try{
      isLoading=true;
      print(model.id);
      final response = await http.post(
        Uri.parse("https://api.escuelajs.co/api/v1/products/"),
        headers: {'Content-Type': 'application/json'},
        body:  jsonEncode({
          "title": model.title,
          "price": model.price,
          "description": model.description,
          "categoryId": model.id,
          "images": model.images,
        }),
      );

      final data=jsonDecode(response.body);
      logger.i("Add Product response :- ${data}");
      print("Respionese StatusCOde ${response.statusCode}");
      if (response.statusCode == 201) {
        logger.f("Add Products");
        // Navigator.of(context).pop();
        // Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context)=>ProductScreen( )), (route)=>false);
      } else {
        logger.e("Failed add Products");
      }
    }catch (e){
      logger.e('Error found, Error ===============>>>>>>>>>>  $e');
    }finally{
      isLoading=false;
    }
  }

  Future<void> updateProducts(ProductModel model,
      BuildContext context) async {
   try{
     isLoading=true;
     final response = await http.put(
       Uri.parse("https://api.escuelajs.co/api/v1/products/${model.id}"),
       headers: {'Content-Type': 'application/json'},
       body: jsonEncode({
         "title": model.title,
         "price": model.price
       }),
     );
     if (response.statusCode == 200) {
       logger.f("update Products");
       Repo().navigation(ProductScreen(), context);
     } else {
       logger.e("Failed update Products");
     }
   }catch(e){
     logger.e('Error found, Error ===============>>>>>>>>>>  $e');
   }finally{
     isLoading=false;
   }
  }

  Future<void> deleteProducts(ProductModel model,
      BuildContext context) async {
    final response = await http.delete(
      Uri.parse("https://api.escuelajs.co/api/v1/products/${model.id}"),
      headers: {'Content-Type': 'application/json'},
    );
    if (response.statusCode == 200) {
      logger.f("delete Products");
      Repo().navigation(HomeScreen2(), context);
    } else {
      logger.e("Failed delete Products");
    }
  }

  // Future<bool>  checkEmail(String email,BuildContext context) async {
  //   bool isCheck=false;
  //   final response = await http.post(
  //     Uri.parse('https://api.escuelajs.co/api/v1/users/is-available'),
  //     headers: {'Content-Type': 'application/json'},
  //     body: jsonEncode({'email': email}),
  //   );
  //
  //   if (response.statusCode == 200) {
  //     final data = jsonDecode(response.body);
  //     if (data['isAvailable']==false) {
  //     // Repo().navigation(HomeScreen(), context);
  //       isCheck=false;
  //       return isCheck;
  //     } else {
  //       // Repo().navigation(SignUp(), context);
  //       isCheck=true;
  //       return isCheck;
  //     }
  //   } else {
  //     print('Error checking email');
  //   }
  //   return isCheck;
  //
  // }
}
