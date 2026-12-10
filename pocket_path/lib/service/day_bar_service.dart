
import 'package:pocket_path/model/budget_setup.dart';
import 'package:pocket_path/model/day_bar.dart';
import 'package:pocket_path/service/budget_setup_service.dart';

class DayBarService {
  new(BudgetSetupService budgetService);

  double totalSpent(BudgetSetup budget, WeeklyPeriod day) {
    double total = 0;
    for (final expense in budget.expenses) {
      if (expense.day == day) {
        total += expense.amount;
      }
    }
    return total;
  }

  double totalPlanned (BudgetSetup budget, WeeklyPeriod day) {
    double total = 0;
    for (final expense in budget.plannedExpenses) {
      if (expense.day == day) {
        total += expense.amount;
      }
    }
    return total;
  }

  List<DayBar> chartData (BudgetSetup budget) {
    final limit = budget.weeklyAmount / 7;
    final bars = <DayBar>[];

    for (final day in WeeklyPeriod.values) {
      final spent = totalSpent(budget, day);
      final planned = totalPlanned(budget, day);
      final isOver = spent > limit; // true = red bar

      bars.add(DayBar(day: day, spent: spent, planned: planned, isOver: isOver));
    }
    return bars;
  }
}