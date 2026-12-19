
import 'package:pocket_path/model/planned_expense.dart';

import 'expense.dart';

enum WeeklyPeriod {
  monday, tuesday, wednesday, thursday, friday, saturday, sunday;

  static WeeklyPeriod fromDate(DateTime d) => values[d.weekday - 1];

  int get daysLeft => 7 - index;

  String get shortLabel =>
    const ['Mon', 'Tue', 'Wed', 'Thur', 'Fri', 'Sat', 'Sun'][index];
}

DateTime mondayOf(DateTime d) {
  final day = DateTime(d.year, d.month, d.day);
  return day.subtract(Duration(days: day.weekday - 1));
}

class BudgetSetup {
  double weeklyAmount;
  DateTime weekStart;

  final List<Expense> expenses = [];
  final List<PlannedExpenses> plannedExpenses = [];


  BudgetSetup({
    required this.weeklyAmount,
    required DateTime weekStart
  }) : weekStart = mondayOf(weekStart);


  bool isExpire(DateTime today) => mondayOf(today) != weekStart;

  double spentOn(WeeklyPeriod day) {
    double total = 0;
    for (final e in expenses) {
      if (e.day == day) total += e.amount;
    }

    return total;
  }

  double plannedOn(WeeklyPeriod day) {
    double total = 0;
    for (final p in plannedExpenses) {
      if (p.day == day) total += p.amount;
    }
    return total;
  }

  double totalOn(WeeklyPeriod day) => spentOn(day) + plannedOn(day);
}
