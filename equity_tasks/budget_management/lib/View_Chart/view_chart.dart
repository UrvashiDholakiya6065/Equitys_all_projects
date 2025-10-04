
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../Budget_Controller/budget_controller.dart';

class ViewChart extends StatelessWidget {
  final BudgetController controller = Get.find();

  ViewChart({super.key});
  // padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Budget Chart'),
        centerTitle: true,
      ),
      body: Obx(() {
        final budgets = controller.budgetList;

        if (budgets.isEmpty) {
          return const Center(child: Text("No budget data available."));
        }

        final labels = budgets.map((e) {
          final dateStr = e.month.contains('') && e.month.length == 12
              ? '${e.month}-01'
              : e.month;
          final date = DateTime.tryParse(dateStr);
          return date != null ? DateFormat('MMMM').format(date) : e.month;
        }).toList();



        final incomeSpots = List.generate(
          budgets.length,
              (i) => FlSpot(i.toDouble(), double.parse(budgets[i].income.toString())),
        );
        final expenseSpots = List.generate(
          budgets.length,
              (i) => FlSpot(i.toDouble(), double.parse(budgets[i].expenses.toString())),
        );
        final savingSpots = List.generate(
          budgets.length,
              (i) => FlSpot(i.toDouble(), double.parse(budgets[i].savings.toString())),
        );

        double maxY = [
          ...incomeSpots,
          ...expenseSpots,
          ...savingSpots
        ].map((e) => e.y).reduce((a, b) => a > b ? a : b);

        final numberFormat = NumberFormat.decimalPattern();

        return Padding(
          padding: const EdgeInsets.fromLTRB(6, 5, 0, 18),
          child: Column(
            children: [
              Expanded(
                child: SizedBox(
                  width: controller.budgetList.length*180,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 35),
                    child: LineChart(
                      LineChartData(
                        // rotationQuarterTurns: 1,
                        // baselineY: 20,
                        minY: 0,
                        maxY: maxY + (maxY * 0.1),
                        gridData: FlGridData(show: true),
                        titlesData: FlTitlesData(
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              interval: 1,

                                getTitlesWidget: (value, meta) {
                                  int index = value.toInt();
                                  if (index >= 0 && index < labels.length) {
                                    return SideTitleWidget(
                                      meta: meta,
                                      space: 9,
                                      child: Transform.rotate(
                                        angle: -0.2,
                                        child: Text(
                                          labels[index],
                                          style: TextStyle(fontSize: 10),
                                        ),
                                      ),
                                    );
                                  }

                                  return const SizedBox.shrink();
                                }
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              interval:  maxY/5,
                              reservedSize: 50,
                              getTitlesWidget: (value, meta) {
                                return Expanded(
                                  child: Text(
                                    numberFormat.format(value),
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                );
                              },
                            ),
                          ),
                          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        ),
                        borderData: FlBorderData(show: true),
                        lineTouchData: LineTouchData(
                          enabled: true,
                          touchTooltipData: LineTouchTooltipData(
                            fitInsideHorizontally: true,
                            fitInsideVertically: true,
                            // tooltipBgColor: Colors.grey.shade700,
                            getTooltipItems: (touchedSpots) {

                              return touchedSpots.map((spot) {
                                final value = numberFormat.format(spot.y);
                                String label = '';
                                if (spot.bar.color == Colors.green) label = 'Income';
                                if (spot.bar.color == Colors.red) label = 'Expenses';
                                if (spot.bar.color == Colors.blue) label = 'Savings';

                                return LineTooltipItem(
                                  '$label:₹$value',
                                  const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                );
                              }).toList();
                            },
                          ),
                        ),
                        lineBarsData: [
                          LineChartBarData(
                            spots: incomeSpots,
                            isCurved: true,
                            color: Colors.green,
                            barWidth: 3,
                            dotData: FlDotData(show: true),
                          ),
                          LineChartBarData(
                            spots: expenseSpots,
                            isCurved: true,
                            color: Colors.red,
                            barWidth: 3,
                            dotData: FlDotData(show: true),
                          ),
                          LineChartBarData(
                            spots: savingSpots,
                            isCurved: true,
                            color: Colors.blue,
                            barWidth: 3,
                            dotData: FlDotData(show: true),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Legend(color: Colors.green, text: 'Income'),
                  Legend(color: Colors.red, text: 'Expenses'),
                  Legend(color: Colors.blue, text: 'Savings'),
                ],
              ),
              SizedBox(height: 10,)
            ],
          ),
        );
      }),
    );
  }
}

class Legend extends StatelessWidget {
  final Color color;
  final String text;

  const Legend({super.key, required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.rectangle),
        ),
        const SizedBox(width: 5),
        Text(text),
      ],
    );
  }
}
