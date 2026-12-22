import 'package:flutter/material.dart';
import 'package:pocket_path/data/seed_data.dart';
import 'package:pocket_path/model/budget_setup.dart';
import 'package:pocket_path/ui/screens/home_screen.dart';
import 'package:pocket_path/ui/screens/expense/expense_tab.dart';
import 'package:pocket_path/ui/screens/plan/plan_expense_screen.dart';
import 'package:pocket_path/ui/widgets/app_bottom_navigation.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  int _index = 0;
  // BudgetSetup? _budget = buildBudget(); //To demo the mock data

  BudgetSetup? _budget;

  void _setBudget(BudgetSetup b) => setState(() => _budget = b);

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        budget: _budget, 
        onBudgetChanged: _setBudget, 
        onChanged: () => setState(() {})
      ),
      ExpenseTab(
        budget: _budget,
        onChanged: () => setState(() {}),
      ),
      PlanExpenseScreen(
        budgetSetup: _budget, 
        onChanged: () => setState(() {})
      ),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}