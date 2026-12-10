import 'package:flutter_test/flutter_test.dart';
import 'package:pocket_path/model/budget_setup.dart';
import 'package:pocket_path/service/budget_setup_service.dart';
import 'package:pocket_path/service/expense_service.dart';

void main() {
  final monday = DateTime(2026, 12, 7);

  test('adds an expense', () {
    final budgetService = BudgetSetupService();
    final expenseService = ExpenseService();
    
    final budget = budgetService.createBudget(70, monday);

    expenseService.addExpense(budget, title: 'Lunch', amount: 4, today: monday);

    expect(budget.expenses.length, 1);
    expect(budget.expenses.first.title, 'Lunch');
    expect(budget.expenses.first.amount, 4);
    expect(budget.expenses.first.day, WeeklyPeriod.monday);
  });

  test('add two expense', () {
    final budgetService = BudgetSetupService();
    final expenseService = ExpenseService();
    
    final budget = budgetService.createBudget(70, monday);

    expenseService.addExpense(budget, title: 'Lunch', amount: 4, today: monday);
    expenseService.addExpense(budget, title: 'Coffee', amount: 4, today: monday);

    expect(budget.expenses.length, 2);
  });

  test('reject an empty title', () {
    final budgetService = BudgetSetupService();
    final expenseService = ExpenseService();
    
    final budget = budgetService.createBudget(70, monday);

    expect(
      () => expenseService.addExpense(budget, title: '', amount: 4, today: monday),
      throwsException
    );

    expect(budget.expenses.length, 0);
  });

  test('', () {
    final budgetService = BudgetSetupService();
    final expenseService = ExpenseService();
    
    final budget = budgetService.createBudget(70, monday);

    expect(
      () => expenseService.addExpense(budget,
          title: 'Lunch', amount: 0, today: monday),
      throwsException,
    );
    expect(budget.expenses.length, 0);
  });

}