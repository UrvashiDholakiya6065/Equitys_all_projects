import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quiz/Db_Helper/db_helper.dart';
import 'package:quiz/Quiz_Model/quiz_model.dart';
import 'package:quiz/Result_Screen/result_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';


class QuizController extends GetxController {
  final DbHelper dbHelper = DbHelper();

  RxList<QuizModel> questions = <QuizModel>[].obs;
  RxInt questionIndex=1.obs;
  RxInt timeLeft=15.obs;
  Timer? timer;
  // RxString? selectedOption=RxString('');
  RxList<String> selectedOptions = List<String>.filled(16, '').obs;
  //  selectedOptions = List.filled(ques, '').obs;
  RxInt correct=0.obs;
  RxInt incorrect=0.obs;
  RxInt unanswered=0.obs;
  RxBool isSelectedAns=false.obs;

@override
  Future<void> onInit() async {
    // TODO: implement onInit
  await loadQuestions();
  // final selected = selectedOptions[questionIndex.value];

    super.onInit();
  }
 Future<void> loadQuestions() async {
    final allQuestions = await dbHelper.readQuestion();
    if(allQuestions.isEmpty){
      await dbHelper.readQuestion();
      final read=await dbHelper.readQuestion();
      allQuestions.addAll(read);
    }
    allQuestions.shuffle();
    questions.value=allQuestions.take(16).toList();

    startTimer();
  }

  void startTimer() {
   timeLeft.value=15;
    timer?.cancel();
    timer = Timer.periodic(Duration(seconds: 1), (timer) {

      if (timeLeft.value >0) {
        timeLeft.value--;
      }else{
        markUnanswered();
        timer.cancel();
      }
    });
  }

 void selectOption(String option){
   selectedOptions[questionIndex.value] = option;
   isSelectedAns.value=true;
  }


  void confirmAnswer() {
   if(!isSelectedAns.value && timeLeft.value>0){
     print('object');
     return;
   }
    timer?.cancel();
    final selected = selectedOptions[questionIndex.value];
    final correctAnswer = questions[questionIndex.value].correctAnswer;

    if (selected == correctAnswer.toString()) {
      correct++;
    }else if (isSelectedAns.isFalse) {
     unanswered++;
   }
    else {
      incorrect++;
    }
    netxQuestion();

  }
  void markUnanswered(){
   // unanswered++;
   confirmAnswer();
  }
  void netxQuestion(){
   // selectedOption!.value='';
    isSelectedAns.value=false;
   if(questionIndex.value<questions.length-1){
     questionIndex++;
     print(questionIndex);
     startTimer();

   }else{
     Get.offAll(ResultScreen());
   }
  }
  Future<void> backQuestion() async {
    // selectedOption!.value;

    if(questionIndex.value<questions.length-1){

      questionIndex.value=0;
      startTimer();
      final SharedPreferences pref=await SharedPreferences.getInstance();
      pref.getBool('value');
      print('getValue:---${  pref.getBool('value')}');
      // netxQuestion();
    }else{
      Get.offAll(ResultScreen());
      print('else');
    }
  }

  void reset() {
   questionIndex.value=1;
   correct.value=0;
   incorrect.value=0;
   unanswered.value=0;
   // selectedOption!.value='';
   loadQuestions();
  }
  showDialogBox(BuildContext context) {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Are you sure you want to back??...'),
            content: Container(
              height: 60,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(onPressed: (){
                        Get.back();
                      }, child: Text('No')),
                      SizedBox(
                        width: 20,
                      ),
                      ElevatedButton(onPressed: (){
                        Get.offAll(ResultScreen());
                      }, child: Text('Yes')),

                    ],
                  ),
                ],
              ),
            ),
          );
        });
  }

}