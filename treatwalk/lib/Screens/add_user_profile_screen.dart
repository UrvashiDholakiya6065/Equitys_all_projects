import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../api_service/api_service.dart';
import '../model/signup_model.dart';
import '../treatwalk_controller/treatwalk_controller.dart';
import 'post_screen.dart';

class AddUserProfileScreen extends StatelessWidget {
  AddUserProfileScreen({super.key});

  final controller = Get.find<TreatWalkController>();
  final formKeyAddUserDetails = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          controller.isUpdate.value ? "Update Profile" : "Add Profile",
        ),
      ),

      body: Obx(
        () => SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: formKeyAddUserDetails,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 70,
                        backgroundImage:
                            controller.selectedImage.value != null
                                ? FileImage(
                                  controller.selectedImage.value as File,
                                )
                                : AssetImage("assets/profile_image.png")
                                    as ImageProvider,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: CircleAvatar(
                          radius: 20,
                          backgroundColor: Colors.white,
                          child: IconButton(
                            icon: Icon(Icons.camera_alt, size: 20),
                            onPressed: () {
                              controller.showPickOptionsDialog();
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24),

                  inputField(
                    icon: Icons.person_outline,
                    hint: "Enter your First name",
                    controller: controller.firstNameController,
                  ),
                  SizedBox(height: 16),
                  inputField(
                    icon: Icons.person_outline,
                    hint: "Enter your Last name",
                    controller: controller.lastNameController,
                  ),
                  SizedBox(height: 16),
                  inputField(
                    icon: Icons.person_outline,
                    hint: "Enter your User name",
                    controller: controller.userNameController,
                  ),
                  SizedBox(height: 16),
                  inputField(
                    icon: Icons.calendar_month,
                    hint: "Select DOB",
                    controller: controller.selectedDob,
                    isDob: true,
                  ),
                  SizedBox(height: 16),
                  inputField(
                    icon: Icons.location_on_outlined,
                    hint: "Enter Location",
                    controller: controller.locationController,
                  ),
                  SizedBox(height: 140),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        if (formKeyAddUserDetails.currentState!.validate()) {
                          try {
                            controller.loading.value = true;
                            Map<String, dynamic> response;

                            final user = SignUpModel(
                              fName: controller.firstNameController.text,
                              lName: controller.lastNameController.text,
                              image: controller.selectedImage.value?.path,
                              dob: controller.selectedDob.text,
                              username: controller.userNameController.text,
                              location: controller.locationController.text,
                              weightUnit: 1,
                              loginType: 1,
                              distanceUnit: 1,
                              email:
                                  controller.signupEmailController.text.trim(),
                              password:
                                  controller.signupPasswordController.text
                                      .trim(),
                            );

                            controller.object = user;

                            if (controller.isUpdate.value) {
                              response = await ApiService.updateProfile(user);
                              Get.offAll(PostScreen());
                            } else {
                              response = await ApiService.signUpUser(
                                user,
                                controller.selectedImage.value ?? File(''),
                              );
                              // final userId = response['r']['id'].toString();
                              // logger.w("get by id user sign up::$userId");
                              // ApiService.getUserById(userId);           }
                              if (response['success']) {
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
                              }
                            }
                            if (response["success"] == false) {
                              Get.snackbar(
                                "Error",
                                response["message"] ?? "Operation failed",
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: Colors.red,
                                colorText: Colors.white,
                              );
                            } else {
                              Get.snackbar(
                                "Success",
                                response["message"] ??
                                    (controller.isUpdate.value
                                        ? "Profile Updated"
                                        : "Signup Successful"),
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: Colors.green,
                                colorText: Colors.white,
                              );

                              controller.loadUserData(user);

                              if (!controller.isUpdate.value) {
                                await Get.offAll(PostScreen());
                              }
                            }
                          } catch (e) {
                            Get.snackbar(
                              "Error",
                              e.toString(),
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: Colors.yellow,
                              colorText: Colors.white,
                            );
                          } finally {
                            controller.loading.value = false;
                          }
                        }
                      },

                      // onPressed: () async {
                      //   if (formKeyAddUserDetails.currentState!.validate()) {
                      //     // final user = SignUpModel(
                      //     //   fName: controller.firstNameController.text,
                      //     //   lName: controller.lastNameController.text,
                      //     //   image: controller.selectedImage.value.toString(),
                      //     //   email: controller.signupEmailController.text.trim(),
                      //     //   password: controller.signupPasswordController.text.trim(),
                      //     //   dob: controller.selectedDob.text,
                      //     //   username: controller.userNameController.text,
                      //     //   location: controller.locationController.text,
                      //     //   weightUnit: 1,
                      //     //   loginType: 1,
                      //     //   distanceUnit: 1,
                      //     // );
                      //     //
                      //     // controller.object = user;
                      //
                      //
                      //     try {
                      //       controller.loading.value = true;
                      //       Map<String, dynamic> response;
                      //       if (controller.isUpdate.value) {
                      //         final user = SignUpModel(
                      //           fName: controller.firstNameController.text,
                      //           lName: controller.lastNameController.text,
                      //           image: controller.selectedImage.value.toString(),
                      //           dob: controller.selectedDob.text,
                      //           username: controller.userNameController.text,
                      //           location: controller.locationController.text,
                      //           weightUnit: 1,
                      //           loginType: 1,
                      //           distanceUnit: 1,
                      //         );
                      //
                      //         controller.object = user;
                      //         response = await ApiService.updateProfile(user);
                      //       } else {
                      //         final user = SignUpModel(
                      //           fName: controller.firstNameController.text,
                      //           lName: controller.lastNameController.text,
                      //           image: controller.selectedImage.value.toString(),
                      //           email: controller.signupEmailController.text.trim(),
                      //           password: controller.signupPasswordController.text.trim(),
                      //           dob: controller.selectedDob.text,
                      //           username: controller.userNameController.text,
                      //           location: controller.locationController.text,
                      //           weightUnit: 1,
                      //           loginType: 1,
                      //           distanceUnit: 1,
                      //         );
                      //
                      //         response = await ApiService.signUpUser(user,controller.selectedImage .value ?? File(''));
                      //         controller.object = user;
                      //         controller.firstNameController.clear();
                      //         controller.lastNameController.clear();
                      //         controller.selectedDob.clear();
                      //         controller.userNameController.clear();
                      //         controller.loginPasswordController.clear();
                      //       }
                      //
                      //       if (response["success"] == false) {
                      //         Get.snackbar(
                      //           "Error",
                      //           response["message"] ?? "Operation failed",
                      //           snackPosition: SnackPosition.BOTTOM,
                      //           backgroundColor: Colors.red,
                      //           colorText: Colors.white,
                      //         );
                      //       } else {
                      //         Get.snackbar(
                      //           "Success",
                      //           response["message"] ??
                      //               (controller.isUpdate.value
                      //                   ? "Profile Updated"
                      //                   : "Signup Successful"),
                      //           snackPosition: SnackPosition.BOTTOM,
                      //           backgroundColor: Colors.green,
                      //           colorText: Colors.white,
                      //         );
                      //         await Get.offAll(PostScreen());
                      //       }
                      //     } catch (e) {
                      //       Get.snackbar(
                      //         "Error",
                      //         e.toString(),
                      //         snackPosition: SnackPosition.BOTTOM,
                      //         backgroundColor: Colors.yellow,
                      //         colorText: Colors.white,
                      //       );
                      //     } finally {
                      //       controller.loading.value = false;
                      //     }
                      //   }
                      // },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade900,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child:
                          controller.loading.value
                              ? Center(
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              )
                              : Text(
                                controller.isUpdate.value
                                    ? "Update Profile"
                                    : "Continue",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget inputField({
    required IconData icon,
    required String hint,
    required TextEditingController controller,
    bool isDob = false,
  }) {
    return TextFormField(
      controller: controller,
      readOnly: isDob,
      validator: (value) {
        if (value!.trim().isEmpty) {
          return "This field is required";
        }
        if (value.contains(RegExp(r'\s{2,}'))) {
          return "Please avoid extra spaces";
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        filled: true,
        fillColor: Colors.white,
      ),
      onTap:
          isDob
              ? () async {
                DateTime? pickedDate = await showDatePicker(
                  context: Get.context!,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(1900),
                  lastDate: DateTime.now(),
                );

                if (pickedDate != null) {
                  controller.text =
                      "${pickedDate.year}-${pickedDate.month}-${pickedDate.day}";
                }
              }
              : null,
    );
  }
}
