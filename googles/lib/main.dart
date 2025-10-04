import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:googles/demo_for_notification.dart';

import 'demo.dart';
import 'notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SimpleMapGetX()
      // home: DemoForNotification()
    );
  }
}
