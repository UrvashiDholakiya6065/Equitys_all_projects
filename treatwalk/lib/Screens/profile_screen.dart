import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:treatwalk/Screens/add_user_profile_screen.dart';
import 'package:treatwalk/api_service/api_service.dart';
import 'package:treatwalk/treatwalk_controller/treatwalk_controller.dart';

class ProfilePage extends StatelessWidget {
   ProfilePage({super.key});

  final controller=Get.find<TreatWalkController>();

  @override
  Widget build(BuildContext context) {
    // ApiService.getAuthDataModel();
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Image.asset(
                  "assets/img.png",
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  right: 12,
                  top: 12,
                  child: GestureDetector(
                    onTap: (){
                      controller.logout();
                    },
                    child: Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      padding: const EdgeInsets.all(6),
                      child:  Icon(Icons.settings, color: Colors.black),
                    ),
                  ),
                ),
                Positioned(
                  left: 20,
                  bottom: -45,
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 45,
                        backgroundColor: Colors.white,
                        child:  CircleAvatar(
                          radius: 42,
                          backgroundImage:
                          controller.selectedImage.value != null
                              ? FileImage(controller.selectedImage.value!)
                              : AssetImage('assets/profile_image.png') as ImageProvider,
                        ),
                      ),
                  SizedBox(width: 50,height: 50,),
                  OutlinedButton(
                    onPressed: () {
                      controller.isUpdate.value = true;
                      controller.loadUserData(controller.object);
                      Get.to(AddUserProfileScreen());
                    },
                    child: Text("Edit Profile"),
                  )
                    ],
                  ),
                ),
              ],
            ),

             SizedBox(height: 60),

             Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${controller.object.fName}${controller.object.lName}",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    controller.object.username,
                    style: TextStyle(color: Colors.grey, fontSize: 15),
                  ),
                  SizedBox(height: 14),
                  Text(
                    "📍 ${controller.object.location}",
                    style: TextStyle(fontSize: 14),
                  ),
                  SizedBox(height: 6),
                  Text("🐕 Dog Lover", style: TextStyle(fontSize: 15)),
                ],
              ),
            ),

             SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding:  EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade300,
                            blurRadius: 5,
                            offset:  Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        children:  [
                          Text(
                            "1,248",
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 4),
                          Text("Followers",
                              style: TextStyle(color: Colors.black54)),
                        ],
                      ),
                    ),
                  ),
                   SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade300,
                            blurRadius: 5,
                            offset:  Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        children:  [
                          Text(
                            "16",
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 4),
                          Text("Following",
                              style: TextStyle(color: Colors.black54)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

             SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
