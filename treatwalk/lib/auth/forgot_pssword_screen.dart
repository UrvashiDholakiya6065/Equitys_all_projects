import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:treatwalk/auth/login_screen.dart';
import 'package:treatwalk/treatwalk_controller/treatwalk_controller.dart';

import '../api_service/api_service.dart';
import '../model/signup_model.dart';

class ForgotPasswordScreen extends StatelessWidget {
   ForgotPasswordScreen({super.key});
  final controller=Get.find<TreatWalkController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration:  BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/signup.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          SingleChildScrollView(
            child: Form(
              key: controller.formKeyForgot,
              child: Column(
                children: [
                   SizedBox(height: 80),
                  Center(
                    child: Image.asset(
                      "assets/treatWalk.png",
                      height: 80,
                    ),
                  ),
                   SizedBox(height: 20),
                   Text(
                    "Reset Password",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                   SizedBox(height: 20),
                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      "Enter your email address associated with your account and we’ll send you a one-time code to reset your password.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 14,
                      ),
                    ),
                  ),

                  SizedBox(height: 30),

                  inputField(Icons.email, "Enter Your Email"),

                   SizedBox(height: 20),

                  Container(
                    width: double.infinity,
                    margin:  EdgeInsets.symmetric(horizontal: 40),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding:  EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () async {
                        if (controller.formKey.currentState!.validate()) {
                          final user = SignUpModel(
                            email: controller.forgotPasswordController.text.trim(),
                            status: 1,
                            role: 1,
                          );

                          Get.dialog(
                            Center(child: CircularProgressIndicator()),
                            barrierDismissible: false
                          );

                          try {
                            final response = await ApiService.forgotPassword(user);
                            if (Get.isDialogOpen ?? false) Get.back();
                            if (response["success"] == false) {
                              Get.snackbar(
                                "Error",
                                response["message"] ?? "login failed",
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: Colors.red,
                                colorText: Colors.white,
                              );
                            } else {
                              Get.snackbar(
                                "Success",
                                response["message"] ?? "login Successful",
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: Colors.green,
                                colorText: Colors.white,
                              );
                              Get.to(LoginScreen());
                            }
                          } catch (e) {
                            if (Get.isDialogOpen ?? false) Get.back();
                            Get.snackbar(
                              "Error",
                              e.toString(),
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                            );
                          }
                        }
                      },
                      child:  Text(
                        "Continue",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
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

   Widget inputField(IconData icon, String hint) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
      child: TextFormField(
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return "This field is required";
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
        style:  TextStyle(color: Colors.white),
        cursorColor: Colors.white,
        controller: controller.forgotPasswordController,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white.withOpacity(0.4),
          prefixIcon: Icon(icon, color: Colors.white),
          hintText: hint,
          hintStyle:  TextStyle(color: Colors.white70),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),          contentPadding:  EdgeInsets.symmetric(vertical: 15),
      ),
    ),
    );
  }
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
        return null;
      },
      style: const TextStyle(color: Colors.white),
      cursorColor: Colors.white,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white.withOpacity(0.4),
        prefixIcon: Icon(icon, color: Colors.white),
        hintText: hint,
        hintStyle:  TextStyle(color: Colors.white70),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
        contentPadding:  EdgeInsets.symmetric(vertical: 15),
      ),
    ),
  );
}