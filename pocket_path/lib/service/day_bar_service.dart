
import 'package:pocket_path/model/budget_setup.dart';
import 'package:pocket_path/model/day_bar.dart';

class DayBarService {

  double totalSpent(BudgetSetup budget, WeeklyPeriod day) =>
    budget.spentOn(day);

  double totalPlanned(BudgetSetup budget, WeeklyPeriod day) =>
    budget.plannedOn(day);


  List<DayBar> chartData (BudgetSetup budget) {
    final limit = budget.weeklyAmount / 7;
    final bars = <DayBar>[];

    for (final day in WeeklyPeriod.values) {
      final spent = totalSpent(budget, day);
      final planned = totalPlanned(budget, day);

      bars.add(DayBar(day: day, spent: spent, planned: planned, dailyLimit: limit));
    }
    return bars;
  }

  bool isDayOver(BudgetSetup budget, WeeklyPeriod day) {
    final limit = budget.weeklyAmount / 7;
    return totalSpent(budget, day) + totalPlanned(budget, day) > limit;
  }
  
}