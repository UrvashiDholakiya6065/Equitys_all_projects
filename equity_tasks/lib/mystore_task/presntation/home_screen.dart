import 'package:equity_tasks/mystore_task/Auth/login.dart';
import 'package:equity_tasks/mystore_task/presntation/product_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../const/const.dart';
import '../ApiServices/api_service.dart';
import '../model/auth_model.dart';
import 'add_categories.dart';

class HomeScreen2 extends StatefulWidget {
  const HomeScreen2({super.key});

  @override
  State<HomeScreen2> createState() => _HomeScreen2State();
}

class _HomeScreen2State extends State<HomeScreen2> {
  @override
  void initState() {
    // TODO: implement initState
   fetchData();
    super.initState();
  }
  void fetchData(){
    ApiServices().getCategories().then((val) {
      setState(() {
        categoriesList = val;
      });
    });
  }
// void add() async {
//     final result= await Navigator.of(context).push(MaterialPageRoute(builder: (context)=>AddCategories()));
//     if(result==true){
//       fetchData();
//     }
// }
// void add()  {
//     Navigator.of(context).push(MaterialPageRoute(builder: (context)=>AddCategories()));
//       fetchData();
// }
  List<CateModel> categoriesList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        actions: [
          IconButton(
            onPressed: () async {
              SharedPreferences pref = await SharedPreferences.getInstance();
              pref.remove('email').then((val) {
                logger.f("Logout user successfuly :- ${pref.remove('email')}");
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                  (route) => false,
                );
              });
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body:
          ApiServices.isLoading
              ? Center(child: CircularProgressIndicator())
              : ListView.builder(
                itemCount: categoriesList.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Repo().navigation(ProductScreen(cateId: categoriesList[index].id,), context);
                      // Navigator.of(context).push(
                      //   MaterialPageRoute(
                      //     builder:
                      //         (context) => ProductScreen(
                      //           cateId: categoriesList[index].id,
                      //         ),
                      //   ),
                      // );
                    },
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(
                          categoriesList[index].image.toString(),
                        ),
                        maxRadius: 30,
                      ),
                      title: Text(categoriesList[index].name.toString()),
                      subtitle: Text(categoriesList[index].slug.toString()),
                      trailing: Wrap(
                        spacing: 5,
                        children: [
                          IconButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder:
                                      (context) => AddCategories(
                                        name: categoriesList[index].name,
                                        image: categoriesList[index].image,
                                        index: index,
                                        cateId: categoriesList[index].id,
                                      ),
                                ),
                              );
                            },
                            icon: Icon(Icons.edit),
                          ),
                          IconButton(
                            onPressed: () {
                              ApiServices().deleteCategories(
                                CateModel(id: categoriesList[index].id),
                                context,
                              );
                            },
                            icon: Icon(CupertinoIcons.delete),
                          ),
                          Text(categoriesList[index].id.toString()),
                        ],
                      ),
                    ),
                  );
                },
              ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          logger.f('Pressed Floating Button');
          // add();
          // Navigator.of(
          //   context,
          // ).push(MaterialPageRoute(builder: (context) => AddCategories()));

          Repo().navigation(AddCategories(), context);
        },
        child: Icon(CupertinoIcons.add),
      ),
    );
  }
}
