
import 'package:pocket_path/model/budget_setup.dart';
import 'package:pocket_path/model/expense.dart';
import 'package:pocket_path/model/planned_expense.dart';

class PlannedExpenseService {

  PlannedExpenses addPlanned (
    BudgetSetup budget, {
      required String title,
      required double amount,
      required WeeklyPeriod day,
      required DateTime today
    }) {

    if (title.trim().isEmpty)  {
      throw Exception('Title cannot be empty!');
    }

    if (amount <= 0) {
      throw Exception('Amount must be bigger than 0!');
    }

    if (day.index < WeeklyPeriod.fromDate(today).index) {
      throw Exception('Day has already passed!');
    }

    final plannedExpense = PlannedExpenses(
      title: title, 
      amount: amount, 
      day: day
    );

    budget.plannedExpenses.add(plannedExpense);
    return plannedExpense;
  }

  double totalPlanned (BudgetSetup budget) {
    double total = 0;
    for (final purchase in budget.plannedExpenses) {
      total += purchase.amount;
    }
    return total;
  }

  //It removes the planned item and creates a real expense
  Expense? completePlanned(
    BudgetSetup budget, 
    String plannedId, 
    DateTime today, {
      double? actualAmount
    }) {

    final i = budget.plannedExpenses.indexWhere((p) => p.id == plannedId);
    if (i == -1) return null;

    final planned = budget.plannedExpenses[i];

    if (planned.day.index > WeeklyPeriod.fromDate(today).index) {
      throw Exception('You can only mark this as bought on or after its planned day.');
    }
    
    final amount = actualAmount ?? planned.amount;

    if (amount.isNaN || amount.isInfinite || amount <= 0) {
      throw Exception("The amount must bigger than 0!");
    }

    budget.plannedExpenses.removeAt(i);
    
    final expense = Expense(
      title: planned.title,
      amount: amount,
      date: today,
    );

    budget.expenses.add(expense);
    return expense;
  }

  void removePlanned(BudgetSetup budget, String plannedId) {
    budget.plannedExpenses.removeWhere((p) => p.id == plannedId);
  }
  
}