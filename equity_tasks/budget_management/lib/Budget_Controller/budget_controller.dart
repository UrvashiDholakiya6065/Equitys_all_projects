// import 'dart:math';
//
// import 'package:budget_management/Rsult_Screen/result_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'package:month_year_picker/month_year_picker.dart';
// import '../Budget_Model/budget_model.dart';
// import '../Db_Helper/db_helper.dart';
//
// class BudgetController extends GetxController {
//   final incomeController = TextEditingController();
//   final expensesController = TextEditingController();
//   final leaveDayController = TextEditingController();
//   final extraIncomeController = TextEditingController();
//   final perOfSaveingController = TextEditingController();
//   var budget = Rxn<BudgetModel>();
//   final selectMonth = Rxn<DateTime>();
//   var monthlyBudgets = <BudgetModel>[].obs;
//   RxList<BudgetModel> bugdetList=<BudgetModel>[].obs;
//
//
//   final formKey = GlobalKey<FormState>();
//
//   void setSelectMonth(DateTime month) {
//     selectMonth.value = month;
//     update();
//   }
//   void saveBudgetToDB(BudgetModel model) async {
//     await DBHelper().insertBudget(model);
//   }
//
//   void showPicker(context) {
//     WidgetsBinding.instance.addPostFrameCallback((_) async {
//       final pick = await showMonthYearPicker(
//         context: context,
//         initialDate: DateTime.now(),
//         firstDate: DateTime(2019),
//         lastDate: DateTime.now(),
//         locale: Locale('en'),
//       );
//       if (pick != null) {
//         setSelectMonth(pick);
//       }
//     });
//     update();
//   }
//
//   List<double> get incomeList => monthlyBudgets.map((e) => e.income).toList();
//   List<double> get expenseList => monthlyBudgets.map((e) => e.expenses).toList();
//   List<double> get savingList => monthlyBudgets.map((e) => e.savings).toList();
//
//   void calculateBudget() {
//     double income = double.tryParse(incomeController.text) ?? 0;
//     double expenses = double.tryParse(expensesController.text) ?? 0;
//     double leaveDay = double.tryParse(leaveDayController.text) ?? 0;
//     double extraIncome = double.tryParse(extraIncomeController.text) ?? 0;
//     double perSaveing = double.tryParse(perOfSaveingController.text) ?? 0;
//
//     final selected = selectMonth.value;
//     final String formatedMonth = selected == null
//         ? 'add month'
//         : DateFormat('MMMM yyyy').format(selected);
//
//     double totalAvailable = (income + extraIncome) - expenses;
//     double dailyIncome = totalAvailable / 30;
//     double leaveCut = dailyIncome * leaveDay;
//     double leave2 = totalAvailable - leaveCut;
//     final suggestedSavings = leave2 * perSaveing / 100;
//
//     if (totalAvailable < 0) {
//       Fluttertoast.showToast(msg: "Warning: Expenses exceed income!");
//       totalAvailable = 0;
//     } else {
//       Get.offAll(ResultScreen());
//       incomeController.clear();
//       expensesController.clear();
//       leaveDayController.clear();
//       extraIncomeController.clear();
//       perOfSaveingController.clear();
//     }
//
//     final newBudget = BudgetModel(
//       income: income,
//       expenses: expenses,
//       availableBudget: totalAvailable,
//       savings: suggestedSavings.toPrecision(2),
//       leaveDay: leaveDay,
//       extraIncome: extraIncome,
//       total: leave2.toPrecision(2),
//       leaveDeductAmount: leaveCut.toPrecision(2),
//       month: formatedMonth,
//     );
//     bugdetList.add(newBudget);
//     budget.value = newBudget;
//     int index = monthlyBudgets.indexWhere((e) => e.month == formatedMonth);
//     if (index != -1) {
//       Fluttertoast.showToast(msg: "Already add in month");
//       return ;
//     } else {
//       monthlyBudgets.add(newBudget);
//     }
//   }
//
//   }
//
//

import 'dart:math';

import 'package:budget_management/Rsult_Screen/result_screen.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:month_year_picker/month_year_picker.dart';
import '../Budget_Model/budget_model.dart';
import '../Db_Helper/db_helper.dart';

class BudgetController extends GetxController {
  final incomeController = TextEditingController();
  final expensesController = TextEditingController();
  final leaveDayController = TextEditingController();
  final extraIncomeController = TextEditingController();
  final perOfSaveingController = TextEditingController();
  var budget = Rxn<BudgetModel>();
  final selectMonth = Rxn<DateTime>();
  var monthlyBudgets = <BudgetModel>[].obs;
  RxList<BudgetModel> bugdetList=<BudgetModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchBudgetsFromDB();
  }



  final formKey = GlobalKey<FormState>();

  void setSelectMonth(DateTime month) {
    selectMonth.value = month;
    update();
  }
  void saveBudgetToDB(BudgetModel model) async {
    await DBHelper().insertBudget(model);
  }
  var budgetList = <BudgetModel>[].obs;

  Future<void> fetchBudgetsFromDB() async {
    final data = await DBHelper().getBudgets();
   // await DBHelper().getBudgets();
    budgetList.assignAll(data);
  }

  void showPicker(context) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final pick = await showMonthYearPicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2019),
        lastDate: DateTime.now(),
        locale: Locale('en'),
      );
      if (pick != null) {
        setSelectMonth(pick);
      }
    });
    update();
  }

  List<double> get incomeList => bugdetList.map((e) => e.income).toList();
  List<double> get expenseList => bugdetList.map((e) => e.expenses).toList();
  List<double> get savingList => bugdetList.map((e) => e.savings).toList();
//
//   Future<void> calculateBudget() async {
//     double income = double.tryParse(incomeController.text) ?? 0;
//     double expenses = double.tryParse(expensesController.text) ?? 0;
//     double leaveDay = double.tryParse(leaveDayController.text) ?? 0;
//     double extraIncome = double.tryParse(extraIncomeController.text) ?? 0;
//     double perSaveing = double.tryParse(perOfSaveingController.text) ?? 0;
//
//     final selected = selectMonth.value;
//     final String formatedMonth = selected == null
//         ? 'add month'
//         : DateFormat('MMMM yyyy').format(selected);
//
//     double totalAvailable = (income + extraIncome) - expenses;
//     double dailyIncome = totalAvailable / 30;
//     double leaveCut = dailyIncome * leaveDay;
//     double leave2 = totalAvailable - leaveCut;
//     final suggestedSavings = leave2 * perSaveing / 100;
//
//     if (totalAvailable < 0) {
//       Fluttertoast.showToast(msg: "Warning: Expenses exceed income!");
//       totalAvailable = 0;
//     } else {
//       Get.offAll(ResultScreen());
//       incomeController.clear();
//       expensesController.clear();
//       leaveDayController.clear();
//       extraIncomeController.clear();
//       perOfSaveingController.clear();
//     }
//     final newBudget = BudgetModel(
//       month: DateFormat('MMMM yyyy').format(selectMonth.value!),
//       income: income,
//       extraIncome: extraIncome,
//       expenses: expenses,
//       leaveDay: leaveDay,
//       leaveDeductAmount: leaveCut.toPrecision(2),
//       availableBudget: totalAvailable,
//       savings: suggestedSavings.toPrecision(2),
//       total: leave2.toPrecision(2),
//     );
//
// // Check for duplicates in bugdetList (for chart)
//     bool alreadyExists = bugdetList.any((e) => e.month == newBudget.month);
//     if (alreadyExists) {
//       Fluttertoast.showToast(msg: "This month is already added to the chart!");
//       return;
//     }
//
// // If not already exists, proceed
//     bugdetList.add(newBudget);
//      saveBudgetToDB(newBudget);
//     monthlyBudgets.add(newBudget);
//
// // Clear inputs and navigate
//
//     // final newBudget = BudgetModel(
//     //   month: DateFormat('MMMM yyyy').format(selectMonth.value!),
//     //   income: income,
//     //   extraIncome: extraIncome,
//     //   expenses: expenses,
//     //   leaveDay: leaveDay,
//     //   leaveDeductAmount: leaveCut.toPrecision(2),
//     //   availableBudget: totalAvailable,
//     //   savings: suggestedSavings.toPrecision(2),
//     //   total: leave2.toPrecision(2),
//     // );
//     //
//     // // budget.value = newBudget;
//     // saveBudgetToDB(newBudget);
//     // // saveBudgetToDB(newBudget);
//     //
//     // monthlyBudgets.add(newBudget);
//     // // budget.value = newBudget;
//     // int index = budgetList.indexWhere((e) => e.month == formatedMonth);
//     // if (index != -1) {
//     //   Fluttertoast.showToast(msg: "Already add in month");
//     //   return ;
//     // } else {
//     //   bugdetList.add(newBudget);
//     // }
//   }
  Future<void> calculateBudget() async {
    double income = double.tryParse(incomeController.text) ?? 0;
    double expenses = double.tryParse(expensesController.text) ?? 0;
    double leaveDay = double.tryParse(leaveDayController.text) ?? 0;
    double extraIncome = double.tryParse(extraIncomeController.text) ?? 0;
    double perSaveing = double.tryParse(perOfSaveingController.text) ?? 0;

    final selected = selectMonth.value;
    if (selected == null) {
      Fluttertoast.showToast(msg: "Please select a month.");
      return;
    }
    // String? get selectedMonthName {
    //   final date = selectMonth.value;
    //   return date != null ? DateFormat('MMMM').format(date) : null;
    // }



    String formatedMonth = DateFormat('MMMM yyyy').format(selected);
    double totalAvailable = (income + extraIncome) - expenses;
    double dailyIncome = totalAvailable / 30;
    double leaveCut = dailyIncome * leaveDay;
    double leave2 = totalAvailable - leaveCut;
    double suggestedSavings = leave2 * perSaveing / 100;

    final newBudget = BudgetModel(
      month: formatedMonth,
      income: income,
      extraIncome: extraIncome,
      expenses: expenses,
      leaveDay: leaveDay,
      leaveDeductAmount: leaveCut.toPrecision(2),
      availableBudget: totalAvailable,
      savings: suggestedSavings.toPrecision(2),
      total: leave2.toPrecision(2),
    );

    bool alreadyExists = budgetList.any((e) => e.month == formatedMonth);
    if (alreadyExists) {
      Fluttertoast.showToast(msg: "This month is already added.");
      return;
    }

     saveBudgetToDB(newBudget);
    await fetchBudgetsFromDB();


    incomeController.clear();
    expensesController.clear();
    leaveDayController.clear();
    extraIncomeController.clear();
    perOfSaveingController.clear();

    Get.offAll(ResultScreen());
  }

  }



