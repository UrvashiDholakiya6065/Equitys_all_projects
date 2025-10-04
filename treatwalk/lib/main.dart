import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:treatwalk/Screens/add_post_screen.dart';
import 'package:treatwalk/Screens/add_user_profile_screen.dart';
import 'package:treatwalk/Screens/home_screen.dart';
import 'package:treatwalk/Screens/post_screen.dart';
import 'package:treatwalk/auth/welcome_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final String? token = prefs.getString("token");

  runApp(MyApp(isLoggedIn: token != null && token.isNotEmpty));
}



class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: isLoggedIn ? PostScreen() : GetStartedScreen()
      // home: AddUserProfileScreen()
      // home: GetStartedScreen()
      // home: HomeScreen()
      // home: PostScreen()
      // home: AddPostScreen()
    );
  }
}
