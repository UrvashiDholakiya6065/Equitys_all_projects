import 'package:equity_tasks/login_task/Db_Service.dart';
import 'package:equity_tasks/login_task/UserModel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {


  Future<void> getData() async {

      var l = await DbHelper.dbHero.readDb();
setState(() {
  userList = l.map((e) => UserModel.fromMap(e)).toList();

});

      print("list::::${l.length}--${userList.map((e)=>e.toMap())}");
    }


  List<UserModel> userList=[];
@override
  void initState() {
    // TODO: implement initState
  getData();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Screen"),
      ),
      body: ListView.builder(
          itemCount: userList.length,
          itemBuilder: (context,index){
        return ListTile(
          leading: Text(userList[index].id.toString()),
          title: Text(userList[index].userName.trim()),
          subtitle: Text(userList[index].userEmail.trim()),
          trailing: Text(userList[index].mobileNo),
        );
      }),
    );
  }
}
