import 'package:equity_tasks/const/const.dart';
import 'package:equity_tasks/mystore_task/ApiServices/api_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';



import '../../const/app_colors.dart';
import '../../const/app_strings.dart';

import 'login.dart';


class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  // singUp(){
  //   // FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password)
  // }
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passController = TextEditingController();
  final nameController = TextEditingController();

  // Signup Screen : email, password --> Provider : email, password --> AuthService : email, password
  // User data : AuthService --> Provider --> Signup screen

  @override
  Widget build(BuildContext context) {
    final _height = MediaQuery.of(context).size.height;
    final _width = MediaQuery.of(context).size.width;


    return Scaffold(
      // resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.grey,
      appBar: AppBar(
        backgroundColor: AppColors.grey,
        leading: GestureDetector(
            onTap: () {
              Navigator.of(context).pop();
            },
            child: Icon(CupertinoIcons.back, size: 32,)),
      ),
      body: SizedBox(
        height: _height,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0).copyWith(top: 10),
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: Column(
                  // mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.signup,
                      style:
                      TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      height: 73,
                    ),
                    Container(
                      height: _height * 0.1,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(8)),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextFormField(
                          autovalidateMode: AutovalidateMode.onUserInteraction,

                          cursorColor: AppColors.red,
                          controller: nameController,
                          decoration: InputDecoration(
                            labelText: "Name",
                            labelStyle: TextStyle(color: AppColors.darkGrey),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.only(left: 10),
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter Your Name';
                            }
                          },
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 16,
                    ),
                    Container(
                      height: _height * 0.1,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(8)),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextFormField(
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          cursorColor: AppColors.red,
                          controller: emailController,
                          decoration: InputDecoration(
                            labelText: "Email",
                            labelStyle: TextStyle(color: AppColors.darkGrey),
                            border: InputBorder.none,
                            // filled: true
                            contentPadding: EdgeInsets.only(left: 10),
                          ),

                          validator: (value) {
                            if (RegExp(
                              r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
                            ).hasMatch(value!)) {
                              return null;
                            } else if(value.isEmpty){
                              return "Check Your Email";
                            }else{
                              return "Invalide your Email";
                            }
                          },
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 16,
                    ),
                    Container(
                      height: _height * 0.1,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(8)),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextFormField(
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          cursorColor: AppColors.red,
                          controller: passController,
                          decoration: InputDecoration(
                            labelText: "Password",
                            labelStyle: TextStyle(color: AppColors.darkGrey),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.only(left: 10),
                          ),
    validator: (value) {
      if (value!.isEmpty) {
        return "Enter Your password";
      }
    }
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => LoginScreen()));
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(top: 16.0),
                        child: Align(
                            alignment: Alignment.centerRight,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  AppStrings.alreadyAccount,
                                  style: TextStyle(fontSize: 14),
                                ),
                                TextButton(onPressed: (){
                                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>LoginScreen()));
                                }, child: Text('Login'))
                              ],
                            )),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 32.0),
                      child: GestureDetector(
                        onTap: () async {
                          if (formKey.currentState!.validate()) {
                            // bool isCheck=await ApiServices().checkEmail(emailController.text, context);
                            ApiServices().userSignup(nameController.text, emailController.text, passController.text,"https://picsum.photos/800",context).then((val){
                            });
                          }
                        },
                        child: Container(
                          width: double.infinity,
                          height: _height * 0.06,
                          decoration: BoxDecoration(
                              color: AppColors.red,
                              borderRadius: BorderRadius.circular(40)),
                          child: Center(
                              child: ApiServices.isLoading?Center(child: CircularProgressIndicator(),):Text(
                                AppStrings.signup,
                                style: TextStyle(
                                    color: AppColors.white, fontSize: 20),
                              )),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}