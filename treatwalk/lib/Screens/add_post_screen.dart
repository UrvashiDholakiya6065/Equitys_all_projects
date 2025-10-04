import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:treatwalk/Screens/home_screen.dart';
import 'package:treatwalk/Screens/post_screen.dart';
import 'package:treatwalk/treatwalk_controller/treatwalk_controller.dart';

import '../api_service/api_service.dart';
import '../model/feed_model.dart';

class AddPostScreen extends StatelessWidget {
   AddPostScreen({super.key});

   final controller=Get.find<TreatWalkController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Post"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.all(12.0),
          child: Form(
            key: controller.formKeyAddPost,
            child: Column(
              children: [
                InkWell(
                  onTap: (){
                    controller.showPickOptionsDialog();
                  },
                  child: Container(
                    height: 190,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(25)
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(CupertinoIcons.camera),
                        SizedBox(height: 5,),
                        Text("Upload Image",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                        SizedBox(height: 5,),
                        Text("share Your Moments with us",style: TextStyle(color: Colors.grey.shade500),)
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                inputField(
                    hint: "Enter Title",
                    controller: controller.postTitleController
                ),
                SizedBox(height: 16),
                inputField(
                    hint: "Enter Description",
                    controller: controller.postDisController,
                  maxLines: 6,
                 maxLength: 400,
                 isDescription: true
                ),
                SizedBox(height: 16),
        
                inputField(
                    hint: "Enter Pace",
                    controller: controller.postPaceController
                ),
        
                SizedBox(height: 90,),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      if(controller.formKeyAddPost.currentState!.validate()) {
                        final feed =FeedModel(
                          title: controller.postTitleController.text,
                          description: controller.postDisController.text,
                          time: "12",
                          distance: "2",
                          pace: "24",
                          image: "https://www.pexels.com/photo/close-photography-of-red-and-pink-rose-56866/",
                        );
                        print("feed object::${feed.toMap()}");

                        // Get.dialog(
                        //   Center(child: CircularProgressIndicator()),
                        // );

                        try {
                          controller.loading.value=true;
                          final response = await ApiService.addFeed(feed);

                          if (response["success"] == false) {
                            Get.snackbar(
                              "Error",
                              response["message"] ?? "Feed add failed",
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                            );
                          } else {
                            print("add feed Successful and store pref");


                            print("feed Model is Printed ::::${feed.toMap()}");

                            Get.snackbar(
                              "Success",
                              response["message"] ?? "add feed Successful",
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: Colors.green,
                              colorText: Colors.white,
                            );
                            Get.to(PostScreen());
                          }
                        } catch (e) {
                          Get.snackbar(
                            "Error",
                            e.toString(),
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: Colors.red,
                            colorText: Colors.white,
                          );
                        }
                        finally{
                          controller.loading.value=false;
                        }
                        // Get.offAll(PostScreen());
                        // Get.off(HomeScreen());
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade900,
        
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text(
                      "Continue",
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
    );
  }
   Widget inputField({
     required String hint,
     required TextEditingController controller,
     int maxLines = 1,
     int? maxLength,
     bool isDescription = false,
   }) {
     Widget field = TextFormField(
       maxLength: maxLength,
       controller: controller,
       maxLines: isDescription ? 6 : maxLines,
       validator: (value) {
         if (value == null || value.trim().isEmpty) {
           return "This field is required";
         }
         if (value.trim().contains(RegExp(r'\s{2,}'))) {
           return "Please avoid extra spaces";
         }
         return null;
       },
       decoration: InputDecoration(
         hintText: hint,
         border: OutlineInputBorder(
             borderSide: BorderSide.none, borderRadius: BorderRadius.circular(30)),
         filled: true,
         fillColor: Colors.white,
         contentPadding: EdgeInsets.symmetric(
           vertical: isDescription ? 20 : 0,
           horizontal: 16,
         ),
       ),
     );

     if (isDescription) {
       return SizedBox(
         height: 150,
         child: field,
       );
     } else {
       return field;
     }
   }

}

