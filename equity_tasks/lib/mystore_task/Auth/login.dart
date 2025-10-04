
import 'package:equity_tasks/Home/home_screen.dart';
import 'package:equity_tasks/const/const.dart';
import 'package:equity_tasks/mystore_task/ApiServices/api_service.dart';
import 'package:equity_tasks/mystore_task/Auth/sign_up.dart';
import 'package:equity_tasks/mystore_task/presntation/home_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


import '../../const/app_colors.dart';
import '../../const/app_strings.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final _height = MediaQuery
        .of(context)
        .size
        .height;
    final _width = MediaQuery
        .of(context)
        .size
        .width;
    // final authProvider = Provider.of<AthProvider>(context, listen: false);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.grey,
      appBar: AppBar(
        backgroundColor: AppColors.grey,
        leading: GestureDetector(
            onTap: () {
              Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context)=>HomeScreen()), (route)=>false);
            },
            child: Icon(CupertinoIcons.back, size: 32,)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: formKey,
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppStrings.login,
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),),
                SizedBox(height: 73,),

                Container(
                  height: _height * 0.1,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      cursorColor: AppColors.red,
                      controller: emailController,
                      decoration: InputDecoration(
                          contentPadding: EdgeInsets.only(left: 10),
                          labelText: "Email",
                          labelStyle: TextStyle(color: AppColors.darkGrey),
                          border: InputBorder.none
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

                      keyboardType: TextInputType.emailAddress,
                    ),
                  ),
                ),
                SizedBox(height: 16,),
                Container(
                  height: _height * 0.1,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      cursorColor: AppColors.red,
                      controller: passController,
                      decoration: InputDecoration(
                          contentPadding: EdgeInsets.only(left: 10),
                          labelText: "Password",
                          labelStyle: TextStyle(color: AppColors.darkGrey),
                          border: InputBorder.none
                      ),
                      validator: (value) {
                      if(value!.isEmpty){
                          return "Enter Your Password";
                        }
                      },
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => LoginScreen()));
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                            onTap: () {
                              // Navigator.of(context).push(MaterialPageRoute(
                              //     builder: (context) => ForgotScreen()));
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(AppStrings.dontHaveAccount, style: TextStyle(
                                    fontSize: 14),),
                                TextButton(onPressed: (){
                                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>SignUp()));
                                }, child: Text('Sign up'))
                              ],
                            ))),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 32.0),
                  child: GestureDetector(
                    onTap: () async {
                      if (formKey.currentState!.validate()) {
                        print('object');
                        final SharedPreferences pref=await SharedPreferences.getInstance();
                        pref.setString('email', emailController.text);
                       ApiServices().userLogin(emailController.text.toString(), passController.text.toString(),context);
                      }

                    },
                    child: Container(
                      width: double.infinity,
                      height: _height * 0.06,
                      decoration: BoxDecoration(
                          color: AppColors.red,
                          borderRadius: BorderRadius.circular(40)
                      ),
                      child: Center(
                        child: ApiServices.isLoading?Center(child: CircularProgressIndicator()):Text(AppStrings.login, style: TextStyle(
                            color: AppColors.white, fontSize: 20),),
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
}