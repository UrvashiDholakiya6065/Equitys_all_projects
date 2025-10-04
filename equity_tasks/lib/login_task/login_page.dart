import 'package:equity_tasks/login_task/Db_Service.dart';
import 'package:equity_tasks/login_task/home.dart';
import 'package:equity_tasks/login_task/sign_up.dart';
import 'package:equity_tasks/login_task/user_detail.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();

  TextEditingController emailcontroler = TextEditingController();
  TextEditingController passwordcontroler = TextEditingController();
  TextEditingController mobilecontroler = TextEditingController();

  bool isPassword = false;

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
                  'Log in to your account',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 14),
                const Text('Welcome back! Please enter your detail.'),
                const SizedBox(height: 14),
                const Text(
                  'Email',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: emailcontroler,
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

                // const SizedBox(height: 12),
                // TextFormField(
                //   keyboardType: TextInputType.number,
                //   controller: mobilecontroler,
                //   autovalidateMode: AutovalidateMode.onUserInteraction,
                //   validator: (value) {
                //     if (value?.length != 10) {
                //       return "Enter Your Mobile No.";
                //     }
                //     return null;
                //   },
                //
                //   decoration: InputDecoration(
                //     labelText: 'Enter your Mobile No.',
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(10),
                //     ),
                //     prefixIcon: Icon(Icons.lock),
                //   ),
                // ),

                const SizedBox(height: 14),
                const Text(
                  'Password',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  keyboardType: TextInputType.visiblePassword,
                  controller: passwordcontroler,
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
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text('Forgot Password?'),
                  ),
                ),
                const SizedBox(height: 14),
                Center(
                  child: OutlinedButton(
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {

                          var user = await DbHelper.dbHero.loginUser(
                            emailcontroler.text.trim(),
                            passwordcontroler.text.trim(),);
                          if (user != null) {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => Home()),);
                            print("Login Success");
                            emailcontroler.clear();
                            passwordcontroler.clear();
                            mobilecontroler.clear();
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(
                                  "Invalid Email or Password")),);
                          }


                        print('Login Success');
                      }
                    },
                    child: const Text('Login'),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Dont't have an account?"),
                    // SizedBox(width: 2,),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => Signup()),
                        );
                      },
                      child: const Text('Sign Up'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
