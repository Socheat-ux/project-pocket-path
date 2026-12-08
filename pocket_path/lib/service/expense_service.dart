
import 'package:pocket_path/model/budget_setup.dart';
import 'package:pocket_path/model/expense.dart';

class ExpenseService {
  Expense addExpense(
    BudgetSetup budget, {
    required String title,
    required double amount,
    required DateTime today,
  }) {
    if (title.isEmpty) {
      throw Exception('Title cannot be empty!');
    }

    if (amount <= 0) {
      throw Exception('Amount must be above 0!');
    }

    final expense = Expense(
      amount: amount,
      title: title,
      day: WeeklyPeriod.fromDate(today), 
    );

    budget.expenses.add(expense);
    return expense;
  }
}