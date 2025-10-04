import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

Logger logger = Logger();
class Repo{

  void navigation(Widget page,BuildContext context){
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => page,));
  }
}