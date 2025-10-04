import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:treatwalk/Screens/post_screen.dart';
import 'package:treatwalk/auth/forgot_pssword_screen.dart';
import 'package:treatwalk/auth/signup_screen.dart';

import '../api_service/api_service.dart';
import '../model/signup_model.dart';
import '../treatwalk_controller/treatwalk_controller.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final controller = Get.find<TreatWalkController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/signup.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          Form(
            key: controller.formKeyLogin,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 80),

                  Center(
                    child: Image.asset("assets/treatWalk.png", height: 80),
                  ),

                  SizedBox(height: 20),

                  Text(
                    "Login",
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
                    controller.loginEmailController,
                  ),
                  SizedBox(height: 15),

                  inputField(
                    Icons.lock,
                    "Enter Your Password",
                    controller.loginPasswordController,
                  ),
                  SizedBox(height: 15),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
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
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              Get.to(ForgotPasswordScreen());
                            },
                            child: Text(
                              "Forgot Password?",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    // height: ,
                    width: double.infinity,
                    margin: EdgeInsets.symmetric(horizontal: 40),
                    child: Obx(
                      () => ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 14),
                        ),

                        onPressed: () async {
                          print(
                            "Location controller::${controller.locationController.text}",
                          );
                          if (controller.formKeyLogin.currentState!
                              .validate()) {
                            // controller.object = user;

                            // Get.dialog(
                            //   Center(child: CircularProgressIndicator()),
                            // );

                            try {
                              controller.loading2.value = true;
                              final response = await ApiService.loginUser(
                                controller.loginEmailController.text,
                                controller.loginPasswordController.text,
                                "1",
                              );

                              if (response["success"] == false) {
                                Get.snackbar(
                                  "Error",
                                  response["message"] ?? "login failed",
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor: Colors.red,
                                  colorText: Colors.white,
                                );
                              } else {

                                // final userData = response["r"];
                                final userId = response['r']['id'].toString();
                                final userData = await ApiService.getUserById(
                                  userId,
                                );
                                if (userData['success']) {
                                  controller.object = SignUpModel.fromMap(
                                    userData['data']['r'],
                                  );
                                  controller.loadUserData(controller.object);
                                  // ApiService.saveAuthDataModel(user);
                                }
                                // controller.object=data;
                              }
                              {
                                // final loggedInUser = SignUpModel.fromMap(userData);

                                // controller.object = loggedInUser;
                                //
                                // controller.firstNameController.text = loggedInUser.fName ?? '';
                                // controller.lastNameController.text  = loggedInUser.lName ?? '';
                                // controller.userNameController.text  = loggedInUser.username ?? '';
                                // controller.selectedDob.text         = loggedInUser.dob ?? '';
                                // controller.locationController.text  = loggedInUser.location ?? '';

                                print("Login Successful and store pref");

                                print(
                                  "Login object modl ::${controller.object.toMap()}",
                                );

                                ApiService.debugAuth();

                                final token =
                                    response["r"]["token"]?.toString() ?? "";
                                final apiKey =
                                    response["r"]["apikey"]?.toString() ?? "";

                                await ApiService.saveAuth(token, apiKey);
                                ApiService.debugAuth();

                                // final user = SignUpModel.fromMap(response['r']);
                                // final prefs = await SharedPreferences.getInstance();
                                //
                                // await prefs.setString("user", jsonEncode(user.toMap()));
                                //
                                // print("User Stored: ${jsonEncode(user.toMap())}");
                                //
                                //
                                // print("User Model is Printed ::::${user.toMap()}");

                                Get.snackbar(
                                  "Success",
                                  response["message"] ?? "login Successful",
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor: Colors.green,
                                  colorText: Colors.white,
                                );
                                Get.offAll(PostScreen());
                              }
                            } catch (e) {
                              Get.snackbar(
                                "Error",
                                e.toString(),
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: Colors.red,
                                colorText: Colors.white,
                              );
                            } finally {
                              controller.loading2.value = false;
                            }
                          }
                        },
                        child:
                            controller.loading2.value
                                ? Center(
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                  ),
                                )
                                : Text(
                                  "Login",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  TextButton(
                    onPressed: () {
                      Get.off(SignUpScreen());
                    },
                    child: Text(
                      "Don’t have an account? Sign Up",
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

  inputField(IconData icon, String hint, textController) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
      child: TextFormField(
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return "This field is required";
          }

          if (value != value.trim()) {
            return "No spaces allowed at start or end";
          }
          if (hint.contains("Email") || (hint.contains("Password"))) {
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
          return null;
        },

        controller: textController,
        style: TextStyle(color: Colors.white),
        cursorColor: Colors.white,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white.withOpacity(0.4),
          prefixIcon: Icon(icon, color: Colors.white),
          hintText: hint,
          hintStyle: TextStyle(color: Colors.white70),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }
}
