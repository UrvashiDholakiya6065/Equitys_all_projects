import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:quiz/Quiz_Controller/quiz_controller.dart';
import 'package:quiz/Quiz_Model/quiz_model.dart';


class QuestionCard extends StatelessWidget {
  final QuizModel question;



   QuestionCard({
    required this.question,

  });

  final controller=Get.find<QuizController>();
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(12),

      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child:
            Text('${controller.questionIndex}${question.question.toString()}'),

      )
    );
  }
}
