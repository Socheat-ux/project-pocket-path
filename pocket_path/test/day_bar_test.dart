
import 'package:flutter_test/flutter_test.dart';
import 'package:pocket_path/model/budget_setup.dart';
import 'package:pocket_path/service/budget_setup_service.dart';
import 'package:pocket_path/service/day_bar_service.dart';
import 'package:pocket_path/service/expense_service.dart';
import 'package:pocket_path/service/planned_expense_service.dart';

void main() {
  final monday = DateTime(2026, 12, 7);

  test('adds up spent for one day', (){
    final budgetService = BudgetSetupService();
    final expenseService = ExpenseService();
    final barService = DayBarService(budgetService);

    final budget = budgetService.createBudget(70, monday);

    expenseService.addExpense(budget, title: 'Lunch', amount: 4, today: monday);
    expenseService.addExpense(budget, title: 'Coffee', amount: 3, today: monday);

    expect(barService.totalSpent(budget, WeeklyPeriod.monday), 7);
    expect(barService.totalSpent(budget, WeeklyPeriod.tuesday), 0);
  });

  test('chart has one bar for each day of the week', (){
    final budgetService = BudgetSetupService();
    final barService = DayBarService(budgetService);
    final budget = budgetService.createBudget(70, monday);

    final bars = barService.chartData(budget);

    expect(bars.length, 7);
  });

  test('planned expense shows on its own day', (){
    final budgetService = BudgetSetupService();
    final plannedService = PlannedExpenseService();
    final barService = DayBarService(budgetService);

    final budget = budgetService.createBudget(70, monday);

    plannedService.addPlanned(budget, title: 'Cinema', amount: 5, day: WeeklyPeriod.saturday, today: monday);

    final bars = barService.chartData(budget);

    expect(bars[WeeklyPeriod.saturday.index].planned, 5);
    expect(bars[WeeklyPeriod.monday.index].planned, 0);
  });


  test('bar is not red when spent equals the daily limit', (){
    final budgetService = BudgetSetupService();
    final expenseService = ExpenseService();
    final barService = DayBarService(budgetService);

    final budget = budgetService.createBudget(70, monday);

    expenseService.addExpense(budget, title: 'Lunch', amount: 10, today: monday);

    final bars = barService.chartData(budget);

    expect(bars[WeeklyPeriod.monday.index].isOver, false);
  });

  test('bar is red when spent is above the daily limit', (){
    final budgetService = BudgetSetupService();
    final expenseService = ExpenseService();
    final barService = DayBarService(budgetService);

    final budget = budgetService.createBudget(70, monday);

    expenseService.addExpense(budget, title: 'Lunch', amount: 11, today: monday);

    final bars = barService.chartData(budget);

    expect(bars[WeeklyPeriod.monday.index].isOver, true);
  });

}