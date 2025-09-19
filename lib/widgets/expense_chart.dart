import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/expense_model.dart';

class ExpenseChart extends StatelessWidget {
  final List<Expense> expenses;

  const ExpenseChart({Key? key, required this.expenses}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Map<String, double> expenseMap = {};

    for (var expense in expenses) {
      expenseMap.update(expense.category, (value) => value + expense.amount, ifAbsent: () => expense.amount);
    }

    return PieChart(
      PieChartData(
        sections: expenseMap.entries
            .map((entry) => PieChartSectionData(
          title: entry.key,
          value: entry.value,
          color: Colors.primaries[expenseMap.keys.toList().indexOf(entry.key) % Colors.primaries.length],
        ))
            .toList(),
      ),
    );
  }
}
