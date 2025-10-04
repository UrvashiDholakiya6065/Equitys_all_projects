import 'package:demo_projects/E_Commerce/Categories_Screen/categories.screen.dart';
import 'package:demo_projects/Home/add_textfield.dart';
import 'package:demo_projects/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Task'),),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: (){
              Get.to(HomeScreen());
            }, child: Text('Task 1')) ,
            SizedBox(height: 10,),
            ElevatedButton(onPressed: (){
              Get.to(AddTextfield());
            }, child: Text('Task 2')),
            SizedBox(height: 10,),
            ElevatedButton(onPressed: (){
              Get.to(CategoriesScreen());
            }, child: Text('Task 3'))
          ],
        ),
      ),
    );
  }
}
