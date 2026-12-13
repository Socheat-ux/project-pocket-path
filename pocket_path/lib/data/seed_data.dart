
import 'package:pocket_path/model/budget_setup.dart';
import 'package:pocket_path/model/expense.dart';
import 'package:pocket_path/model/planned_expense.dart';
import 'package:pocket_path/service/budget_setup_service.dart';

List<Expense> buildExpenses() {
  return [
    Expense(
      title: 'Lunch', 
      amount: 4, 
      day: WeeklyPeriod.monday
    ),
    Expense(
      title: 'Lunch', 
      amount: 4.5, 
      day: WeeklyPeriod.tuesday
    ),
    Expense(
      title: 'Grab ride', 
      amount: 3, 
      day: WeeklyPeriod.tuesday
    ),
    Expense(
      title: 'Bubble tea', 
      amount: 3.5, 
      day: WeeklyPeriod.tuesday
    ),
    Expense(
      title: 'Noodles', 
      amount: 3.5, 
      day: WeeklyPeriod.wednesday
    ),
    Expense(
      title: 'Lunch', 
      amount: 5, 
      day: WeeklyPeriod.thursday
    ),
    Expense(
      title: 'Snacks', 
      amount: 2, 
      day: WeeklyPeriod.thursday
    ),
    Expense(
      title: 'Dinner', 
      amount: 8, 
      day: WeeklyPeriod.friday
    ),
    Expense(
      title: 'Movie', 
      amount: 5, 
      day: WeeklyPeriod.friday
    ),
    Expense(
      title: 'Groceries', 
      amount: 6, 
      day: WeeklyPeriod.saturday
    ),
    Expense(
      title: 'Coffee', 
      amount: 2, 
      day: WeeklyPeriod.sunday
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