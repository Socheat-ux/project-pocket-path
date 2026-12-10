import 'package:flutter_test/flutter_test.dart';
import 'package:pocket_path/model/budget_setup.dart';
import 'package:pocket_path/service/budget_setup_service.dart';
import 'package:pocket_path/service/planned_expense_service.dart';

void main() {
  final monday = DateTime(2026, 12, 7);
  final thursday = DateTime(2026, 12, 10);

  test('adds a planned expense', (){
    final budgetService = BudgetSetupService();
    final plannedService = PlannedExpenseService();

    final budget = budgetService.createBudget(70, monday);

    plannedService.addPlanned(budget, title: 'Cinema', amount: 5, day: WeeklyPeriod.saturday, today: monday);

    expect(budget.plannedExpenses.length, 1);
    expect(budget.plannedExpenses.first.title, 'Cinema');
    expect(budget.plannedExpenses.first.amount, 5);
    expect(budget.plannedExpenses.first.day, WeeklyPeriod.saturday);
  });

  test('rejects an empty title', (){
    final budgetService = BudgetSetupService();
    final plannedService = PlannedExpenseService();

    final budget = budgetService.createBudget(70, monday);

    expect(
      () => plannedService.addPlanned(budget, title: '', amount: 5, day: WeeklyPeriod.saturday, today: monday),
      throwsException,
    );
    expect(budget.plannedExpenses.length, 0);
  });


  test('rejects an amount of zero', (){
    final budgetService = BudgetSetupService();
    final plannedService = PlannedExpenseService();

    final budget = budgetService.createBudget(70, monday);

    expect(
      () => plannedService.addPlanned(budget, title: 'Lunch', amount: 0, day: WeeklyPeriod.saturday, today: monday),
      throwsException,
    );
  });

  test('rejects a day that has already passed', (){
    final budgetService = BudgetSetupService();
    final plannedService = PlannedExpenseService();

    final budget = budgetService.createBudget(70, thursday);

    expect(
      () => plannedService.addPlanned(budget, title: 'Cinema', amount: 5, day: WeeklyPeriod.monday, today: thursday),
      throwsException,
    );
   
  });

  test('completing a plan moves it to spent', () {
    final budgetService = BudgetSetupService();
    final plannedService = PlannedExpenseService();
    final budget = budgetService.createBudget(70, monday);

    final planned = plannedService.addPlanned(budget, title: 'Cinema', amount: 5, day: WeeklyPeriod.monday, today: monday);

    plannedService.completePlanned(budget, planned.id, monday);

    expect(budget.plannedExpenses.length, 0);
    expect(budget.expenses.length, 1);
    expect(budget.expenses.first.title, 'Cinema');
    expect(budget.expenses.first.amount, 5);
    
  });
  
  test('completing a plan moves it to spent with the real spent', () {
    final budgetService = BudgetSetupService();
    final plannedService = PlannedExpenseService();
    final budget = budgetService.createBudget(70, monday);

    final planned = plannedService.addPlanned(budget, title: 'Cinema', amount: 5, day: WeeklyPeriod.monday, today: monday);

    plannedService.completePlanned(budget, planned.id, monday, actualAmount: 12);

    expect(budget.plannedExpenses.length, 0);
    expect(budget.expenses.first.amount, 12);
  });

  test('removes a planned expense', (){
    final budgetService = BudgetSetupService();
    final plannedService = PlannedExpenseService();
    final budget = budgetService.createBudget(70, monday);

    final planned = plannedService.addPlanned(budget, title: 'Cinema', amount: 5, day: WeeklyPeriod.monday, today: monday);

    plannedService.removePlanned(budget, planned.id);

    expect(budget.plannedExpenses.length, 0);
    expect(budget.expenses.length, 0);

  });
}