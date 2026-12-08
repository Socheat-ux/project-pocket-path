
import 'package:pocket_path/model/planned_expense.dart';

import 'expense.dart';

enum WeeklyPeriod {
  monday, tuesday, wednesday, thursday, friday, saturday, sunday;

  static WeeklyPeriod fromDate(DateTime d) => values[d.weekday - 1];

  int get daysLeft => 7 - index;

}

class BudgetSetup {
  final double weeklyAmount;
  final DateTime weekStart;

  final List<Expense> expenses = [];
  final List<PlannedExpenses> plannedExpenses = [];


  BudgetSetup({
    required this.weeklyAmount,
    required this.weekStart,
  });

}
