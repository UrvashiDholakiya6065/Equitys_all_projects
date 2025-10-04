import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quiz/Quiz_Screen/quiz_screen.dart';
import '../Quiz_Controller/quiz_controller.dart';


class ResultScreen extends StatelessWidget {
  final QuizController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Results')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Total Questions: ${15}",style: TextStyle(fontSize: 20),),
              Text("Correct Ans: ${controller.correct}",style: TextStyle(fontSize: 20,color: Colors.green),),
              Text("Un answered: ${controller.unanswered}",style: TextStyle(fontSize: 20,color: Colors.blueAccent ),),
              Text("Incorect: ${controller.incorrect}",style: TextStyle(fontSize: 20,color: Colors.red),),

              SizedBox(height: 20),
              Text("Score  :${controller.correct}/15",style: TextStyle(fontSize: 20),),
              SizedBox(height: 10,),
              ElevatedButton(
                onPressed: () {
                  controller.reset();
                  Get.to(QuizScreen());
                },
                child: Text('Restart Quiz'),
              )
            ],
          ),
        ),
      ),
    );
  }
}