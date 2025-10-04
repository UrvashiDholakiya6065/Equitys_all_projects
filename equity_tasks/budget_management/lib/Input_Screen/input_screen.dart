
import 'dart:math';

import 'package:budget_management/Budget_Controller/budget_controller.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:month_year_picker/month_year_picker.dart';

class InputScreen extends StatelessWidget {


  final controller = Get.find<BudgetController>();



   @override
   Widget build(BuildContext context) {

    //    controller.showPicker(context);
     return Scaffold(
     appBar: AppBar(title: Text('Budget Planner')),
   body: Padding(
    padding: EdgeInsets.all(16),
    child: SingleChildScrollView(
     child: Form(
      key: controller.formKey,
      child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

     //This is Calender Month And Year...................
    Obx((){
     final selected=controller.selectMonth.value;
     final formatedMonth=selected==null?'add month':DateFormat('MMMM yyyy').format(selected);
     return  Row(
       children: [
         ElevatedButton(onPressed: (){
           controller.showPicker(context);
         }, child: Text('Add Month')),
         SizedBox(width: 50,),
         Text(formatedMonth.toString()),

       ],
     );
    }),
     SizedBox(height: 20,),
     TextFormField(
      controller: controller.incomeController,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
       labelText: 'Monthly Income',
       border: OutlineInputBorder(),
       prefixText: "₹ ",
       prefixStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      validator: (value) {
       if (value == null || value.isEmpty) {
        return 'Please enter a valid income';
       }
       final income=int.tryParse(value.replaceAll(',', '').trim());
       if(income==null){
        return "enter numeric";
       }
       if(income>1000000){
        return 'income should not exceed 10,00,000';
       }
       return null;
      },
     ),
     SizedBox(height: 16),
     TextFormField(
      controller: controller.expensesController,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
       labelText: 'Fixed Expenses',
       border: OutlineInputBorder(),
       prefixText: "₹ ",
       prefixStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      validator: (value) {
       if (value == null || value.isEmpty) {
        return 'Please enter valid expenses';
       }
       return null;
      },
     ),
     SizedBox(height: 16),
     TextFormField(
      controller: controller.leaveDayController,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
       labelText: 'Leave Days',
       border: OutlineInputBorder(),
      ),
     ),
     SizedBox(height: 16),
     TextFormField(
      controller: controller.extraIncomeController,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
       labelText: 'Extra Income',
       border: OutlineInputBorder(),
       prefixText: "₹ ",
       prefixStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
     ),
     SizedBox(height: 16),
     TextFormField(
      controller: controller.perOfSaveingController,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(

       labelText: '% Of Saveing',
       border: OutlineInputBorder(),
       prefixText: "% ",
       prefixStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      validator: (value) {
       if (value == null || value.isEmpty) {
        return 'Please enter per of saveing';
       }
       return null;
      },
     ),
     SizedBox(height: 20),
     Center(
      child: ElevatedButton(
       onPressed: () {
         if(controller.selectMonth.value==null){
           Fluttertoast.showToast(msg: 'Please enter month');
           return;
         }
        if (controller.formKey.currentState!.validate()) {
         controller.calculateBudget();
        }
       },
       child: Text('Calculate Budget'),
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

