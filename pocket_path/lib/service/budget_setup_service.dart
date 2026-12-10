
import 'package:pocket_path/model/budget_setup.dart';

class BudgetSetupService {
  
  BudgetSetup createBudget(double amount, DateTime today) {
    if (amount <= 0) {
      throw Exception("Amount must be bigger than 0!");
    }
    
    final todayIndex = WeeklyPeriod.fromDate(today).index;

    final monday = DateTime(today.year, today.month, today.day - todayIndex);

    return BudgetSetup(weeklyAmount: amount, weekStart: monday);
  }

  bool isWeekOver (BudgetSetup budget, DateTime today) {
    final date = DateTime(today.year, today.month, today.day);

   final lastDayOfWeek = DateTime(
        budget.weekStart.year, budget.weekStart.month, budget.weekStart.day + 6);
        
    return date.isAfter(lastDayOfWeek);
  }

  double dailyLimit(BudgetSetup budget) {
    return budget.weeklyAmount / 7;
  }

  bool needsBudget(BudgetSetup? budget, DateTime today) {
    if (budget == null) return true;
    return isWeekOver(budget, today);
  }
}