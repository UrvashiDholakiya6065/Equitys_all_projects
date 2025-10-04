// class BudgetModel {
//   double income;
//   double expenses;
//   double savings;
//   double essentials;
//   double leisure;
//   double availableBudget;
//   double leaveDay;
//   double extraIncome;
//   double total;
//   double leaveDeductAmount;
//   String month;
//
//
//
//   BudgetModel({
//     required this.income,
//     required this.expenses,
//     required this.availableBudget,
//     required this.savings,
//      this.essentials=0,
//      this.leisure=0,
//     this.leaveDay=0.0,
//      this.extraIncome=0.0,
//     required this.total,
//     required this.leaveDeductAmount,
//     required this.month
//   });
// }
//
class BudgetModel {
  final int? id;
  final String month;
  final double income;
  final double extraIncome;
  final double expenses;
  final double leaveDay;
  final double leaveDeductAmount;
  final double availableBudget;
  final double savings;
  final double total;

  BudgetModel({
    this.id,
    required this.month,
    required this.income,
    required this.extraIncome,
    required this.expenses,
    required this.leaveDay,
    required this.leaveDeductAmount,
    required this.availableBudget,
    required this.savings,
    required this.total,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'month': month,
      'income': income,
      'extraIncome': extraIncome,
      'expenses': expenses,
      'leaveDay': leaveDay,
      'leaveDeductAmount': leaveDeductAmount,
      'availableBudget': availableBudget,
      'savings': savings,
      'total': total,
    };
  }

  factory BudgetModel.fromMap(Map<String, dynamic> map) {
    return BudgetModel(
      id: map['id'],
      month: map['month'],
      income: (map['income'] as num).toDouble(),
      extraIncome: (map['extraIncome'] as num).toDouble(),
      expenses: (map['expenses'] as num).toDouble(),
      leaveDay: (map['leaveDay'] as num).toDouble(),
      leaveDeductAmount: (map['leaveDeductAmount'] as num).toDouble(),
      availableBudget: (map['availableBudget'] as num).toDouble(),
      savings: (map['savings'] as num).toDouble(),
      total: (map['total'] as num).toDouble(),
    );
  }


}
