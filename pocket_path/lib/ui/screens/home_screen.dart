import 'package:flutter/material.dart';
import 'package:pocket_path/model/budget_setup.dart';
import 'package:pocket_path/model/day_bar.dart';
import 'package:pocket_path/service/budget_setup_service.dart';
import 'package:pocket_path/service/day_bar_service.dart';
import 'package:pocket_path/ui/widgets/budget_setup_dialog.dart';
import 'package:pocket_path/ui/screens/home/daily_spending_card.dart';
import 'package:pocket_path/ui/widgets/app_bottom_navigation.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final budgetService = BudgetSetupService();
  final dayBarService = DayBarService();

  BudgetSetup? budget; 

  void showBudgetDialog () {
    showDialog(
      context: context, 
      builder: (context) {
        return BudgetSetupDialog(
          initialBudget: budget?.weeklyAmount,
          onSave: (amount) { 
            setState(() {
              budget = budgetService.createBudget(amount, DateTime.now());
            });
          },
        ); 
      }
    );
  }


  @override
  Widget build(BuildContext context) {
    List<DayBar> dayBar = [];
    double limit = 0;

    if (budget == null) {
      for (final day in WeeklyPeriod.values) {
        dayBar.add(DayBar(day: day, spent: 0, planned: 0, dailyLimit: 0));
      }
    }
    else {
      dayBar = dayBarService.chartData(budget!);
      limit = budgetService.dailyLimit(budget!);
    }

    return Scaffold(
      appBar: AppBar(
      leading: Padding(
        padding: const EdgeInsets.only(left: 12),
          child: ElevatedButton(
            onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.zero,
                shape: const CircleBorder(),
              ),
              child: const Icon(Icons.arrow_back),
            ),
          ),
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
              trailing: budget == null ? const Icon(Icons.add) : Text('\$${budget!.weeklyAmount.toStringAsFixed(0)}'),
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
                : () {
                 // add plan expense screen
                }
            ),
          )
        ],
      ),
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 0,
        onTap: (index) {},
      ),
    );
  }
}