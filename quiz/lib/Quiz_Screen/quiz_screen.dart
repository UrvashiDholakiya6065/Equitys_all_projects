import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quiz/Result_Screen/result_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Question_Card/question_card.dart';
import '../Quiz_Controller/quiz_controller.dart';

class QuizScreen extends StatelessWidget {
  final QuizController controller = Get.put(QuizController());

  @override
  Widget build(BuildContext context) {
    // controller.loadQuestions();
    return Scaffold(
      appBar: AppBar(
          leading: IconButton(onPressed: (){
            controller.showDialogBox(context);
          }, icon: Icon(CupertinoIcons.back)),
          title: Text('Quiz')),
      body: Obx(() {
        if(controller.questions.isEmpty){
          return Center(child: CircularProgressIndicator(),);
        }
        // final q = controller.questions[controller.questionIndex.value];
        return Column(
          children: [
            Text("Time : ${controller.timeLeft}"),
            QuestionCard(question: controller.questions[controller.questionIndex.value],),
            ...controller.questions[controller.questionIndex.value].options!.map(
              (option) => Obx(
                () => RadioListTile(

                  title: Text(option),
                  value: option,
                  // groupValue: controller.selectedOption!.value,
                  groupValue: controller.selectedOptions[controller.questionIndex.value],

                    onChanged: (val) async {

                    // controller.selectedOption?.value=val!;
                      controller.selectOption(val!);                    // final SharedPreferences pref=await SharedPreferences.getInstance();
                    // await pref.setBool('value', true);
                    // print('setValue:-${pref.setBool('value', true)}');
        }
                ),
              ),
            ),
            Row(
              // crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => controller.backQuestion(),
                  child: Text('back'),
                ),
                SizedBox(width: 10,),
                ElevatedButton(
                  onPressed: (controller.isSelectedAns.value||controller.timeLeft.value==0)?() => controller.confirmAnswer():null,
                  child: Text('Next'),
                ),
              ],
            ),
          ],
        );

      }),
    );
  }
}
