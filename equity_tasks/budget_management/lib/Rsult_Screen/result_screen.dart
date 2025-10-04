//
// import 'package:budget_management/Detail_Screen/detail_screen.dart';
// import 'package:budget_management/Input_Screen/input_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../Budget_Controller/budget_controller.dart';
//
// class ResultScreen extends StatelessWidget {
//   final controller = Get.put(BudgetController());
//
//   @override
//   Widget build(BuildContext context) {
//     final budget = controller.budget.value;
//     // final maxChartY = getMaxY(max(budget.savings, max(budget.essentials,max(budget.leisure,budget.expenses))));
//     // final yInterval = interval(maxChartY);
//
//     return Scaffold(
//       appBar: AppBar(title: Text('Budget Results'),),
//       body: budget!=null?ListView.builder(
//           itemCount: controller.bugdetList.length,
//           itemBuilder: (context,index){
//                return   InkWell(
//           onTap:(){
//             Get.to(DetailScreen());
//           },
//           child: Card(
//             child: ListTile(
//               title: Column(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text('Total Expenses : ${controller.bugdetList[index].expenses}'),
//                   Text('Total Savings : ${controller.bugdetList[index].savings}'),
//                 ],
//               ),
//               trailing: Text(controller.bugdetList[index].month),
//
//             ),
//           ),
//         );
//       }):Center(child: Text('No Data Found'),),
//       floatingActionButton: FloatingActionButton(onPressed: (){
//         Get.to(InputScreen());
//       },child: Icon(Icons.add),),
//     );
//   }
//
//
// }
import 'package:budget_management/Detail_Screen/detail_screen.dart';
import 'package:budget_management/Input_Screen/input_screen.dart';
import 'package:budget_management/View_Chart/view_chart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Budget_Controller/budget_controller.dart';

class ResultScreen extends StatelessWidget {
  final controller = Get.put(BudgetController()); // use Get.find instead of Get.put

  @override
  Widget build(BuildContext context) {
    // Fetch data when screen opens
    controller.fetchBudgetsFromDB();

    return Scaffold(
      appBar: AppBar(title: Text('Budget Results'),actions: [
        IconButton(onPressed: (){
          Get.to(ViewChart());
        }, icon: Icon(CupertinoIcons.chart_bar_alt_fill))
      ],),
      body: Obx(() {
        if (controller.budgetList.isEmpty) {
          return Center(child: Text('No Data Found'));
        }

        return ListView.builder(
          itemCount: controller.budgetList.length,
          itemBuilder: (context, index) {
            final budget = controller.budgetList[index];
            return InkWell(
              onTap: () {
                Get.to(() => DetailScreen(budgetModel: budget)); // pass data
              },
              child: Card(
                margin: EdgeInsets.all(8),
                child: ListTile(
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Total Expenses : ₹${budget.expenses}'),
                      Text('Total Savings : ₹${budget.savings}'),
                    ],
                  ),
                  trailing: Text(budget.month),
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => InputScreen());
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
