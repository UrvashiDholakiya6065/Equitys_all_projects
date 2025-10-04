import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:treatwalk/Screens/add_user_profile_screen.dart';
import 'package:treatwalk/Screens/home_screen.dart';
import 'package:treatwalk/auth/login_screen.dart';
import 'package:treatwalk/treatwalk_controller/treatwalk_controller.dart';

import '../api_service/api_service.dart';
import '../model/signup_model.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final controller = Get.find<TreatWalkController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/signup.png"),
                fit: BoxFit.cover,
              ),
            ),

          ),


          SingleChildScrollView(
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  SizedBox(height: 80),

                  Center(
                    child: Image.asset("assets/treatWalk.png", height: 80),
                  ),

                  SizedBox(height: 20),
                  Text(
                    "Sign Up",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  SizedBox(height: 30),

                  inputField(
                    Icons.email,
                    "Enter Your Email",
                    controller.signupEmailController,

                  ),
                  SizedBox(height: 15),

                  inputField(
                    Icons.lock,
                    "Enter Your Password",
                    controller.signupPasswordController,
                  ),
                  SizedBox(height: 15),

                  inputField(
                    Icons.lock_outline,
                    "Re-Enter Password",
                    controller.signupRePasswordController,
                  ),
                  SizedBox(height: 15),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Checkbox(
                        value: true,
                        onChanged: (val) {},
                        checkColor: Colors.white,
                        activeColor: Colors.green,
                      ),
                      Text(
                        "Remember Me",
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),

                  Container(
                    width: double.infinity,
                    margin: EdgeInsets.symmetric(horizontal: 40),
                    child: ElevatedButton(

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 14),
                      ),

                      onPressed: ()  {
                        if (controller.formKey.currentState!.validate()) {

                          if (controller.signupPasswordController.text !=
                              controller.signupRePasswordController.text) {

                            Get.snackbar(
                              "Error",
                              "password do not match",
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                            );
                            return;
                          }else{
                            Get.to(AddUserProfileScreen());
                          }

                          // final user = SignUpModel(
                          //   fName: "Urvashi",
                          //   lName: "Dholakiya",
                          //   email: controller.signupEmailController.text.trim(),
                          //   password:
                          //       controller.signupPasswordController.text.trim(),
                          //   dob: "2001-08-04",
                          //   weightUnit: 1,
                          //   loginType: 1,
                          //   distanceUnit: 1,
                          //   status: 1,
                          //   role: 1,
                          // );
                          // controller.object=user;



                          // try {
                          //   controller.loading.value=true;
                          //
                          //   final response = await ApiService.signUpUser(user);
                          //
                          //   // if (Get.isDialogOpen ?? false) Get.back();
                          //
                          //   if (response["success"] == false) {
                          //     Get.snackbar(
                          //       "Error",
                          //       response["message"] ?? "Signup failed",
                          //       snackPosition: SnackPosition.BOTTOM,
                          //       backgroundColor: Colors.red,
                          //       colorText: Colors.white,
                          //     );
                          //   } else {
                          //     Get.snackbar(
                          //       "Success",
                          //       response["message"] ?? "Signup Successful",
                          //       snackPosition: SnackPosition.BOTTOM,
                          //       backgroundColor: Colors.green,
                          //       colorText: Colors.white,
                          //     );
                          //   // await  Get.to(HomeScreen());
                          //   await  Get.to(AddUserProfileScreen());
                          //   }
                          // } catch (e) {
                          //   // if (Get.isDialogOpen ?? false) Get.back();
                          //   Get.snackbar(
                          //     "Error",
                          //     e.toString(),
                          //     snackPosition: SnackPosition.BOTTOM,
                          //     backgroundColor: Colors.red,
                          //     colorText: Colors.white,
                          //   );
                          // }
                          // finally{
                          //   controller.loading.value=false;
                          // }
                        }
                      },

                      child: controller.loading.value?Center(child: CircularProgressIndicator(color: Colors.white,),):Text(
                        "Sign Up",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),

                  SizedBox(height: 10),

                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      "By clicking this button you agree with our Terms and conditions.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 12,
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  TextButton(
                    onPressed: () {
                      Get.to(LoginScreen());
                    },
                    child: Text(
                      "Already have an account? Login",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  inputField(
      IconData icon,
      String hint,
      TextEditingController controller,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
      child: TextFormField(
        controller: controller,
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return "This field is required";
          }
          if (value != value.trim()) {
            return "No spaces allowed at start or end";
          }

          if (hint.contains("Email") || (hint.contains("Password") && !hint.contains("Re-Enter"))) {
            if (value.contains(" ")) {
              return "Spaces are not allowed";
            }
          }

          if (hint.contains("Email")) {
            if (!value.contains("@")) {
              return "Email must contain @";
            }
            if (!value.endsWith("@gmail.com") && !value.endsWith("@gmail.in")) {
              return "Only Gmail address is allowed";
            }
          }

          if (hint.contains("Password") && !hint.contains("Re-Enter")) {
            if (!RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#\$&*~]).{8,}$')
                .hasMatch(value)) {
              return "Password must be 8+ chars,\ninclude upper, lower, number & special";
            }
          }

          return null;
        },

        // validator: (value) {
        //   if (value == null || value.trim().isEmpty) {
        //     return "This field is required";
        //   }
        //
        //   if (value != value.trim()) {
        //     return "No spaces allowed at start or end";
        //   }
        //
        //   if (hint.contains("Email")) {
        //     if (!value.contains("@")) {
        //       return "Email must contain @";
        //     }
        //     if (!value.endsWith("@gmail.com") && !value.endsWith("@gmail.in")) {
        //       return "Only Gmail address is allowed";
        //     }
        //   }
        //
        //   if (hint.contains("Password") && hint.contains("Re-Enter")) {
        //     if (!RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#\$&*~]).{8,}$')
        //         .hasMatch(value)) {
        //       return "Password must be 8+ chars,\ninclude upper, lower, number & special";
        //     }
        //   }
        //
        //   return null;
        // },

        // validator: (value) {
        //   if (value == null || value.trim().isEmpty) {
        //     return "This field is required";
        //   }
        //
        //   if (hint.contains("Email")) {
        //     if (!value.contains("@")) {
        //       return "Email must contain @";
        //     }
        //     if (!value.endsWith("@gmail.com") && !value.endsWith("@gmail.in")) {
        //       return "Only Gmail address is allowed";
        //     }
        //   }
        //
        //   if (hint.contains("Password") && !hint.contains("Re-Enter")) {
        //     if (!RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#\$&*~]).{8,}$')
        //         .hasMatch(value)) {
        //       return "Password must be 8+ chars,\ninclude upper, lower, number & special";
        //     }
        //   }
        //
        //   return null;
        // },
        style: const TextStyle(color: Colors.white),
        cursorColor: Colors.white,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white.withOpacity(0.4),
          prefixIcon: Icon(icon, color: Colors.white),
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white70),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

}
