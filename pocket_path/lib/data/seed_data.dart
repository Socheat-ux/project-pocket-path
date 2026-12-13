
import 'package:pocket_path/model/budget_setup.dart';
import 'package:pocket_path/model/expense.dart';
import 'package:pocket_path/model/planned_expense.dart';
import 'package:pocket_path/service/budget_setup_service.dart';

List<Expense> buildExpenses() {
  final now = DateTime.now();

  final monday = DateTime(now.year, now.month, now.day)
      .subtract(Duration(days: now.weekday - 1));
  
  DateTime dayOfWeek(int offset) => monday.add(Duration(days: offset));

  return [
    Expense(
      title: 'Lunch', 
      amount: 4, 
      date: dayOfWeek(0)
    ),
    Expense(
      title: 'Lunch', 
      amount: 4.5, 
      date: dayOfWeek(2)
    ),
    Expense(
      title: 'Grab ride', 
      amount: 3, 
      date: dayOfWeek(1)
    ),
    Expense(
      title: 'Bubble tea', 
      amount: 3.5, 
      date: dayOfWeek(1)
    ),
    Expense(
      title: 'Noodles', 
      amount: 3.5, 
     date: dayOfWeek(2)
    ),
    Expense(
      title: 'Lunch', 
      amount: 5, 
      date: dayOfWeek(3)
    ),
    Expense(
      title: 'Snacks', 
      amount: 2, 
      date: dayOfWeek(3)
    ),
    Expense(
      title: 'Dinner', 
      amount: 8, 
      date: dayOfWeek(3)
    ),
    Expense(
      title: 'Movie', 
      amount: 5, 
      date: dayOfWeek(4)
    ),
    Expense(
      title: 'Groceries', 
      amount: 6, 
      date: dayOfWeek(5)
    ),
    Expense(
      title: 'Coffee', 
      amount: 2, 
      date: dayOfWeek(6)
    ),
  ];
}

List<PlannedExpenses> buildPlanExpenses() {
  return [
    PlannedExpenses(
      title: 'Notebook', 
      amount: 3, 
      day: WeeklyPeriod.wednesday
    ),
    PlannedExpenses(
      title: 'Group dinner', 
      amount: 10, 
      day: WeeklyPeriod.friday
    ),
    PlannedExpenses(
      title: 'Laundry', 
      amount: 10, 
      day: WeeklyPeriod.sunday
    ),
  ];
}

BudgetSetup buildBudget() {
  final budget = BudgetSetupService().createBudget(10, DateTime.now());
  budget.expenses.addAll(buildExpenses());
  budget.plannedExpenses.addAll(buildPlanExpenses());

  return budget;
}