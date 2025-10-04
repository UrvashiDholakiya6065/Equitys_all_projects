import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class UserDetail extends StatefulWidget {
  final String email;
  final String mobileNo;
  final String password;
  const UserDetail({super.key,required this.email,required this.mobileNo,required this.password});

  @override
  State<UserDetail> createState() => _UserDetailState();
}

class _UserDetailState extends State<UserDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User Detail'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(widget.email),
              Text(widget.mobileNo),
              Text(widget.password),
            ],
          ),
        ),
      ),
    );
  }
}
