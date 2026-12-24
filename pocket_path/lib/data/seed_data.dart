
import 'package:pocket_path/model/budget_setup.dart';
import 'package:pocket_path/model/expense.dart';
import 'package:pocket_path/model/planned_expense.dart';
import 'package:pocket_path/service/budget_setup_service.dart';

List<Expense> buildExpenses() {
  final yesterday = DateTime.now().subtract(const Duration(days: 1));

  return [
    Expense(
      title: 'Lunch', 
      amount: 4, 
      date: yesterday
    ),
    Expense(
      title: 'Grab ride', 
      amount: 3, 
      date: yesterday
    ),
    Expense(
      title: 'Bubble tea', 
      amount: 3.5, 
      date: yesterday
    ),

  ];
}

List<PlannedExpenses> buildPlanExpenses() {
  return [
    PlannedExpenses(
      title: 'Group dinner', 
      amount: 8, 
      day: WeeklyPeriod.fromDate(DateTime.now()),
    ),
    
  ];
}

BudgetSetup buildBudget() {
  final budget = BudgetSetupService().createBudget(70, DateTime.now());
  budget.expenses.addAll(buildExpenses());
  budget.plannedExpenses.addAll(buildPlanExpenses());

  return budget;
}