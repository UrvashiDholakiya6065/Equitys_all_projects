import 'package:demo_projects/E_Commerce/Api_Service/api_service.dart';
import 'package:demo_projects/E_Commerce/Model/categories_model.dart';
import 'package:flutter/material.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  @override
 initState()    {
    // TODO: implement initState
    super.initState();
    print('object');
    ApiService.fetchCategories().then((val){
      setState(() {
        categoriesList=val;
      });
    });
   // getData();
  }

 // getData() async {
 //    await fetchCategories();
 //  }
  List<CategoriesModel> categoriesList=[];

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text('Categories'),),
      body: ListView.builder(
          itemCount: categoriesList.length,
          itemBuilder: (context,index){
        return Column(
          children: [
            Text(categoriesList[index].name),
            // Text(categoriesList[index].url)
          ],
       );
      })
    );
  }
}
