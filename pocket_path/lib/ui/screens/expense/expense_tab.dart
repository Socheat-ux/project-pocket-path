import 'package:flutter/material.dart';
import 'package:pocket_path/model/budget_setup.dart';
import 'package:pocket_path/service/budget_setup_service.dart';
import 'package:pocket_path/service/day_bar_service.dart';
import 'package:pocket_path/service/expense_service.dart';
import 'package:pocket_path/ui/screens/expense/add_expense_screen.dart';
import 'package:pocket_path/ui/screens/expense/expense_tile.dart';
import 'package:pocket_path/ui/widgets/over_limit_dialog.dart';

class ExpenseTab extends StatelessWidget {
  final BudgetSetup? budget;
  final VoidCallback onChanged;

  ExpenseTab({super.key, required this.budget, required this.onChanged});

  final expenseService = ExpenseService();
  final dayBarService = DayBarService();
  final budgetService = BudgetSetupService();

  void showAddExpense(BuildContext context, BudgetSetup budget) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddExpenseScreen(
          onSave: (title, amount) {
            final now = DateTime.now();
            expenseService.addExpense(
              budget,
              title: title,
              amount: amount,
              today: now,
            );
            onChanged();

            final day = WeeklyPeriod.fromDate(now);
            if (dayBarService.isDayOver(budget, day)) {
              showOverLimitDialog(
                context,
                dayName: day.shortLabel,
                total: dayBarService.totalSpent(budget, day) +
                    dayBarService.totalPlanned(budget, day),
                limit: budgetService.dailyLimit(budget),
              );
            }
          },
        ),
      ),
    );
  }

  String dateLabel(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    final now = DateTime.now();
    if (d.year == now.year && d.month == now.month && d.day == now.day) {
      return 'Today';
    }
    return '${months[d.month - 1]} ${d.day}, ${d.year}';
  }

  List<Widget> buildList(BudgetSetup budget) {
    final sorted = [...budget.expenses];
    sorted.sort((a, b) => b.date.compareTo(a.date));

    final widgets = <Widget>[];
    String lastLabel = '';

    for (final e in sorted) {
      final label = dateLabel(e.date);
      if (label != lastLabel) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 8),
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        );
        lastLabel = label;
      }
      widgets.add(ExpenseTile(expense: e));
    }
    return widgets;
  }

  @override
  Widget build(BuildContext context) {
    final budget = this.budget;

    if (budget == null) {
      return const Scaffold(
        body: Center(child: Text('Add your budget first!')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Expense'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              title: const Text('Add expense'),
              trailing: const Icon(Icons.add),
              onTap: () => showAddExpense(context, budget),
            ),
          ),
          if (budget.expenses.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 24),
              child: Center(child: Text('No expenses yet')),
            ),
          ...buildList(budget),
        ],
      ),
    );
  }
}