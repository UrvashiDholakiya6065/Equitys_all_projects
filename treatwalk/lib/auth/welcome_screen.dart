import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:treatwalk/auth/login_screen.dart';
import 'package:treatwalk/auth/signup_screen.dart';
import 'package:treatwalk/treatwalk_controller/treatwalk_controller.dart';

class GetStartedScreen extends StatelessWidget {
   GetStartedScreen({super.key});

  final controller =Get.put(TreatWalkController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            "assets/img.png",
            fit: BoxFit.cover,
          ),

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.6),
                ],
              ),
            ),
          ),

          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding:  EdgeInsets.only(top: 70),
              child: Image(image: AssetImage("assets/treatWalk.png"))
            ),
          ),

          Padding(
            padding:  EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                 Text(
                  "Join us today",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white70,
                    fontWeight: FontWeight.bold
                  ),
                ),
                Text(
                  "Fun time walking with the pups at the garden.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
                 SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff1D3010),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      padding:  EdgeInsets.symmetric(vertical: 15),
                    ),
                    onPressed: () {
                      Get.to(SignUpScreen());
                    },
                    child:  Text(
                      "Create account",
                      style: TextStyle(fontSize: 16,color:Colors.white),
                    ),
                  ),
                ),
                 SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side:  BorderSide(color: Colors.white70),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      padding:  EdgeInsets.symmetric(vertical: 15),
                    ),
                    onPressed: () {
                      Get.to(LoginScreen());
                    },
                    child:  Text(
                      "Sign in",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                 SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
