
import 'package:pocket_path/model/budget_setup.dart';
import 'package:pocket_path/model/planned_expense.dart';

class PlannedExpenseService {

  PlannedExpenses addPlanned (
    BudgetSetup budget, {
      required String title,
      required double amount,
      required WeeklyPeriod day,
      required DateTime today
    }) {

    if (title.isEmpty) {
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

}