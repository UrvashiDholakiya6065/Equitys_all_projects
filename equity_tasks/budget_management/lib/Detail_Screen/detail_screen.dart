// import 'package:budget_management/Budget_Model/budget_model.dart';
// import 'package:budget_management/View_Chart/view_chart.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
//
// import '../Budget_Controller/budget_controller.dart';
//
// class DetailScreen extends StatelessWidget {
//    DetailScreen({super.key, required BudgetModel budgetModel});
//   final controller = Get.find<BudgetController>();
//   @override
//   Widget build(BuildContext context) {
//      final budget = controller.budget.value!;
//
//     return Scaffold(
//       appBar: AppBar(title: Text('Details'),),
//       body: Column(
//         children: [
//           Text("Month : ${budget.month}"),
//           SizedBox(height: 20,),
//           Text("Income: ₹${budget.income}", style: TextStyle(fontWeight: FontWeight.bold)),
//           SizedBox(height: 10),
//           Text("Extra Income: ₹${budget.extraIncome}", style: TextStyle(fontWeight: FontWeight.bold)),
//           SizedBox(height: 10),
//           Text("Fixed Expenses: ₹${budget.expenses}", style: TextStyle(fontWeight: FontWeight.bold)),
//           SizedBox(height: 10),
//           Text("Total Amount: ₹${budget.availableBudget}", style: TextStyle(fontWeight: FontWeight.bold)),
//           SizedBox(height: 10),
//           Text("Leave Days: ${budget.leaveDay}", style: TextStyle(fontWeight: FontWeight.bold)),
//           SizedBox(height: 10),
//           Text("Leave deduct Amount: - ₹${budget.leaveDeductAmount}", style: TextStyle(fontWeight: FontWeight.bold)),
//           SizedBox(height: 10),
//           Text("Available Budget: ₹${budget.total}", style: TextStyle(fontWeight: FontWeight.bold)),
//           Divider(thickness: 2),
//           SizedBox(height: 10),
//           Text("Suggested Allocation:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//           SizedBox(height: 10),
//
//           Text("💰 Savings: ₹${budget.savings}", style: TextStyle(fontWeight: FontWeight.bold)),
//           // Text("🛒 Essentials: ₹${budget.essentials}", style: TextStyle(fontWeight: FontWeight.bold)),
//           // SizedBox(height: 10),
//           // Text("🎉 Leisure: ₹${budget.leisure}", style: TextStyle(fontWeight: FontWeight.bold)),
//           SizedBox(height: 60),
//
//           ElevatedButton(
//             onPressed: () {
//               Get.to(() => ViewChart(
//                 // income: budget.income,
//                 // expenses: budget.expenses,
//                 // totalAmount: budget.availableBudget,
//                 // leaveDeduct: budget.leaveDeductAmount,
//                 // availableBudget: budget.total,
//                 // savings: budget.savings,
//                 // month: budget.month,
//               ));
//             },
//             child: Text('View Chart'),
//           )
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../Budget_Model/budget_model.dart';
import '../View_Chart/view_chart.dart';

class DetailScreen extends StatelessWidget {
  final BudgetModel budgetModel;
  const DetailScreen({required this.budgetModel, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(budgetModel.month)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Month : ${budgetModel.month}"),
          SizedBox(height: 20,),
          Text("Income: ₹${budgetModel.income}", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text("Extra Income: ₹${budgetModel.extraIncome}", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text("Fixed Expenses: ₹${budgetModel.expenses}", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text("Total Amount: ₹${budgetModel.availableBudget}", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text("Leave Days: ${budgetModel.leaveDay}", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text("Leave deduct Amount: - ₹${budgetModel.leaveDeductAmount}", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            // Text('Saving per: ${budgetModel.}', style: TextStyle(fontWeight: FontWeight.bold),),
            // SizedBox(height: 10),
          Text("Available Budget: ₹${budgetModel.total}", style: TextStyle(fontWeight: FontWeight.bold)),
          Divider(thickness: 2),
          SizedBox(height: 10),
          Text("Suggested Allocation:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text("💰 Savings: ₹${budgetModel.savings}", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
        // ElevatedButton(
        //     onPressed: () {
        //       Get.to(() => ViewChart(
        //         // income: budget.income,
        //         // expenses: budget.expenses,
        //         // totalAmount: budget.availableBudget,
        //         // leaveDeduct: budget.leaveDeductAmount,
        //         // availableBudget: budget.total,
        //         // savings: budget.savings,
        //         // month: budget.month,
        //       ));
        //     },
        //     child: Text('View Chart'),
        //   )
          ],
        ),
      ),
    );
  }
}

