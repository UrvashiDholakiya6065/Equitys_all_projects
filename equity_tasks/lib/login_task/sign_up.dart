import 'package:equity_tasks/login_task/Db_Service.dart';
import 'package:equity_tasks/login_task/UserModel.dart';
import 'package:equity_tasks/login_task/home.dart';
import 'package:equity_tasks/login_task/login_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _LoginPageState();
}

class _LoginPageState extends State<Signup> {
  final formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController nameController = TextEditingController();

  bool isPassword = false;
  String cleanGroupName(String name) {
    name = name.trim();
    name = name.replaceAll(RegExp(r'\s+'), ' ');
    name = name.replaceAll(RegExp(r'\s{3,}'), '  ');
    return name;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0).copyWith(top: 80),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'SignUP',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 14),
                const Text('Welcome back! Please enter your detail.'),
                const SizedBox(height: 14),
                const SizedBox(height: 12),
                TextFormField(

                  controller: nameController,
                  autovalidateMode: AutovalidateMode.onUserInteraction,

                  // validator: (value) {
                  //   if (value!.isEmpty || value.length != 10) {
                  //     return "Enter Your Mobile No.";
                  //   }
                  //   return null;
                  // },
                  decoration: InputDecoration(
                    labelText: 'Enter your Name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),
                const Text(
                  'Email',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: emailController,
                  autovalidateMode: AutovalidateMode.onUserInteraction,

                  validator: (value) {
                    if (RegExp(
                      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
                    ).hasMatch(value!)) {
                      return null;
                    } else {
                      return "Cheak Your Email";
                    }
                  },

                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'Enter your email',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    prefixIcon: Icon(Icons.email),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Mobile No.',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  keyboardType: TextInputType.number,
                  controller: mobileController,
                  // autovalidateMode: AutovalidateMode.onUserInteraction,
                 maxLength: 10,

                  decoration: InputDecoration(
                    labelText: 'Enter your Mobile No.',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),

                const SizedBox(height: 14),
                const Text(
                  'Password',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  keyboardType: TextInputType.visiblePassword,
                  controller: passwordController,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (RegExp(
                      r'^(?=.*[0-9])(?=.*[!@#$%^&*(),.?":{}|<>]).{6,}$',
                    ).hasMatch(value!)) {
                      return null;
                    } else {
                      return "Password must contain at least one digit \nand one special character";
                    }
                  },
                  obscureText: isPassword,
                  decoration: InputDecoration(
                    labelText: 'Enter your password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon: GestureDetector(
                      onTap: () {
                        setState(() {
                          isPassword = !isPassword;
                          print('false');
                        });
                      },
                      child:
                      isPassword
                          ? Icon(CupertinoIcons.eye_slash)
                          : Icon(CupertinoIcons.eye),
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                Center(
                  child: OutlinedButton(
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {

                        final name=cleanGroupName(nameController.text);

                        final user = UserModel(
                          userEmail: emailController.text.trim(),
                          userName: name,
                          passWord: passwordController.text.trim(),
                          mobileNo: mobileController.text.trim(),
                        );

                        await DbHelper.dbHero.insertDb(user.toMap());

                        Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(builder: (context) =>
                                LoginPage()),(route)=>false);
                        print('SignUp Success');
                      }
                    },
                    child: const Text('SignUp'),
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
