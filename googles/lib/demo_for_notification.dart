import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'notification_service.dart';

class DemoForNotification extends StatelessWidget {
  String? name;
   DemoForNotification({super.key,this.name=''});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Noti'),),
      body: Center(
        child: ElevatedButton(onPressed: (){

          NotificationService.showNotification(
            title: name??"Null",
            body: "This is your simple local notification!",
          );
        }, child: Text("Show Notification")),
      ),
    );
  }
}
