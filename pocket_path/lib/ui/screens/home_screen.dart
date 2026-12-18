import 'package:flutter/material.dart';
import 'package:pocket_path/model/budget_setup.dart';
import 'package:pocket_path/model/day_bar.dart';
import 'package:pocket_path/service/budget_setup_service.dart';
import 'package:pocket_path/service/day_bar_service.dart';
import 'package:pocket_path/service/planned_expense_service.dart';
import 'package:pocket_path/ui/widgets/budget_setup_dialog.dart';
import 'package:pocket_path/ui/screens/home/daily_spending_card.dart';
import 'package:pocket_path/ui/widgets/plan_expense_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key, 
    required this.budget, 
    required this.onBudgetChanged, 
    required this.onChanged
  });

  final BudgetSetup? budget;
  final ValueChanged<BudgetSetup> onBudgetChanged;
  final VoidCallback onChanged;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final budgetService = BudgetSetupService();
  final dayBarService = DayBarService();
  final _planService = PlannedExpenseService();

  int index = 0;

  void showBudgetDialog () {
    showDialog(
      context: context, 
      builder: (context) {
        return BudgetSetupDialog(
          initialBudget: widget.budget?.weeklyAmount,
          onSave: (amount) { 
            widget.onBudgetChanged(
              budgetService.createBudget(amount, DateTime.now()),
            );
          },
        ); 
      }
    );
  }

  void showPlanExpenseDialog() {
    final budget = widget.budget;
    if (budget == null) return;

    showDialog(
      context: context,
      builder: (_) => PlanExpenseDialog(
        onSave: (title, amount, day) {
          _planService.addPlanned(
            budget,
            title: title,
            amount: amount,
            day: day,
            today: DateTime.now(),
          );
          widget.onChanged();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final budget = widget.budget;
    List<DayBar> dayBar = [];
    double limit = 0;

    if (budget == null) {
      for (final day in WeeklyPeriod.values) {
        dayBar.add(DayBar(day: day, spent: 0, planned: 0, dailyLimit: 0));
      }
    }
    else {
      dayBar = dayBarService.chartData(budget);
      limit = budgetService.dailyLimit(budget);
    }

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Home'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DailySpendingCard(bars: dayBar, dailyLimit: limit),
          const SizedBox(height: 16),

          Card(
            child: ListTile(
              title: Text(budget == null ? 'Add this week budget' : 'This week budget'),
              trailing: budget == null ? const Icon(Icons.add) : Text('\$${budget.weeklyAmount.toStringAsFixed(0)}',style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              onTap: budget == null ? showBudgetDialog : null,
            ),
          ),

          const SizedBox(height: 16),
          Card(
            child: ListTile(
              title: Text('Add Plan Expense'),
              trailing: const Icon(Icons.add),
              enabled: budget != null,
              onTap: budget == null 
                ? null 
                : showPlanExpenseDialog
            ),
          )
        ],
      ),
    );
  }
}