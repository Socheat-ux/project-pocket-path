
import 'package:flutter_test/flutter_test.dart';
import 'package:pocket_path/model/budget_setup.dart';
import 'package:pocket_path/service/budget_setup_service.dart';

void main() {
  
  test('create budget with amount of 0', () {
    final BudgetSetupService service = BudgetSetupService();
    final DateTime today = DateTime(8, 12, 2026);

    expect(
      () => service.createBudget(0, today),
      throwsException,
    );
  });

  test('create budget with negative amount', () {
    final BudgetSetupService service = BudgetSetupService();
    final DateTime today = DateTime(8, 12, 2026);

    expect(
      () => service.createBudget(-10, today),
      throwsException,
    );
  });

  test('create budget on Monday', () {
    final BudgetSetupService service = BudgetSetupService();
    final DateTime today = DateTime(2026, 11, 30);

    final BudgetSetup budget = service.createBudget(70, today);

    expect(budget.weeklyAmount, 70);
    expect(budget.weekStart, DateTime(2026, 11, 30));
  });

  test('create budget on Wednesday', () {
    final BudgetSetupService service = BudgetSetupService();
    final DateTime today = DateTime(2026, 12, 2);

    final BudgetSetup budget = service.createBudget(70, today);

    expect(budget.weeklyAmount, 70);
    expect(budget.weekStart, DateTime(2026, 11, 30));
  });

  test('calculate daily limit', () {
    final BudgetSetupService service = BudgetSetupService();
    final DateTime today = DateTime(2026, 11, 30);

    final BudgetSetup budget = service.createBudget(70, today);

    expect(service.dailyLimit(budget), 10);
  });

  test('check if current week is not over', () {
    final BudgetSetupService service = BudgetSetupService();
    final DateTime today = DateTime(2026, 12, 2);

    final BudgetSetup budget = service.createBudget(70, today);

    expect(service.isWeekOver(budget, today), false);
  });

  test('check if current week is over', () {
    final BudgetSetupService service = BudgetSetupService();
    final DateTime today = DateTime(2026, 12, 7);

    final BudgetSetup budget = BudgetSetup(
      weeklyAmount: 70,
      weekStart: DateTime(2026, 11, 30),
    );

    expect(service.isWeekOver(budget, today), true);
  });

  test('check if budget is needed when budget is null', () {
    final BudgetSetupService service = BudgetSetupService();
    final DateTime today = DateTime(2026, 11, 30);

    expect(service.needsBudget(null, today), true);
  });

  
}

