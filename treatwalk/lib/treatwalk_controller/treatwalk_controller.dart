import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:treatwalk/auth/signup_screen.dart';

import '../api_service/api_service.dart';
import '../auth/welcome_screen.dart';
import '../model/signup_model.dart';

class TreatWalkController extends GetxController{

 final TextEditingController signupEmailController =TextEditingController();
 final TextEditingController signupPasswordController =TextEditingController();
 final TextEditingController signupRePasswordController =TextEditingController();

 final TextEditingController loginEmailController =TextEditingController();
 final TextEditingController loginPasswordController =TextEditingController();

 final TextEditingController forgotPasswordController=TextEditingController();


 final TextEditingController firstNameController=TextEditingController();
 final TextEditingController lastNameController=TextEditingController();
 final TextEditingController userNameController=TextEditingController();
 final TextEditingController selectedDob=TextEditingController();
 final TextEditingController locationController=TextEditingController();


 final TextEditingController postTitleController=TextEditingController();
 final TextEditingController postDisController=TextEditingController();
 final TextEditingController postPaceController=TextEditingController();

 final formKey = GlobalKey<FormState>();
 final formKeyLogin = GlobalKey<FormState>();
 final formKeyForgot = GlobalKey<FormState>();
 final formKeyAddUserDetails= GlobalKey<FormState>();
 final formKeyAddPost= GlobalKey<FormState>();
 var selectedImage = Rx<File?>(null);
 var selectedImagePost = Rx<File?>(null);
 final ImagePicker picker = ImagePicker();
 RxBool loading=false.obs;
 RxBool loading2=false.obs;
 var currentIndex = 0.obs;

 var token = "".obs;
 var apiKey = "".obs;

 SignUpModel object=SignUpModel();
 var isUpdate = false.obs;



 Future<void> pickImage(ImageSource source) async {
  final pickedFile = await picker.pickImage(source: source);
  if (pickedFile != null) {
   selectedImage.value = File(pickedFile.path);
    uploadImage(selectedImage.value!);
  }
 }


 Future<void> uploadImage(File imageFile) async {
  var uri = Uri.parse("https://treatwalkapi.equitysoft.net/api/upload");
  var request =  http.MultipartRequest('POST', uri);

  request.files.add(await http.MultipartFile.fromPath(
   'image',
   imageFile.path,
   filename: imageFile.path.split('/').last,
  ));

  var response = await request.send();
  if (response.statusCode == 200) {
   print("Image uploaded successfully!");
  } else {
   print("Upload failed");
  }
 }


 Future<void> pickImagePost(ImageSource source) async {
  final pickedFile = await picker.pickImage(source: source);
  if (pickedFile != null) {
   selectedImagePost.value = File(pickedFile.path);
  }
 }

 void loadUserData(SignUpModel user) {
  object = user;
  firstNameController.text = user.fName;
  lastNameController.text = user.lName ;
  userNameController.text = user.username;
  selectedDob.text = user.dob;
  locationController.text = user.location ?? "";



  if (user.image != null && user.image!.isNotEmpty) {
   selectedImage.value = File(user.image!);
  } else {
   selectedImage.value = null;
  }
 }
 Future<void> fetchUserById(String userId) async {
  try {
   final response = await ApiService.getUserById(userId);
   if (response["success"] == true) {
    object = SignUpModel.fromMap(response["data"]);
   } else {
    Get.snackbar("Error", response["message"] ?? "Failed to fetch user",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white);
   }
  } catch (e) {
   Get.snackbar("Error", e.toString(),
       snackPosition: SnackPosition.BOTTOM,
       backgroundColor: Colors.yellow,
       colorText: Colors.white);
  }
 }



 Future<void> logout() async {
  token.value = "";
  apiKey.value = "";

  final prefs = await SharedPreferences.getInstance();
  await prefs.remove("token");
  await prefs.remove("apikey");
  await prefs.remove("user");


  firstNameController.clear();
  lastNameController.clear();
  userNameController.clear();
  selectedDob.clear();
  locationController.clear();
  selectedImage.value = null;
  isUpdate.value = false;

  Get.offAll(() => GetStartedScreen());
 }
 void showPickOptionsDialog() {
  Get.defaultDialog(
   title: "Select Image From",
   titleStyle:  TextStyle(fontWeight: FontWeight.bold),
   radius: 12,
   content: Column(
    children: [
     ListTile(
      leading:  Icon(Icons.camera_alt, color: Colors.blue),
      title:  Text("Camera"),
      onTap: () => pickImage(ImageSource.camera),
     ),
     ListTile(
      leading:  Icon(Icons.photo, color: Colors.green),
      title:  Text("Gallery"),
      onTap: () => pickImage(ImageSource.gallery),

     ),
    ],
   ),
  );
 }
}