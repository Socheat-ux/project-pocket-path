import 'package:flutter/material.dart';
import 'package:pocket_path/model/budget_setup.dart';
import 'package:pocket_path/service/planned_expense_service.dart';
import 'package:pocket_path/ui/widgets/app_top_bar.dart';
import 'package:pocket_path/ui/widgets/plan_expense_dialog.dart';

class PlanExpenseScreen extends StatefulWidget {
   final BudgetSetup? budgetSetup;
  final VoidCallback onChanged;

  const PlanExpenseScreen({super.key, required this.budgetSetup, required this.onChanged});

  @override
  State<PlanExpenseScreen> createState() => _PlanExpenseScreenState();
}

class _PlanExpenseScreenState extends State<PlanExpenseScreen> {
  final _service = PlannedExpenseService();

  void openDialog() {
    showDialog(
      context: context, 
      builder: (_) => PlanExpenseDialog(
        onSave: (title, amount, day) {
          _service.addPlanned(
            widget.budgetSetup!,
            title: title,
            amount: amount,
            day: day,
            today: DateTime.now(),
          );
          widget.onChanged();
        },
      )
    );
  }


  @override
  Widget build(BuildContext context) {
    final budget = widget.budgetSetup;

    if (budget == null) {
      return const Scaffold(body: Center(child: Text("Add your budget first!")));
    }

    final items = budget.plannedExpenses;
    

    return Scaffold(
      appBar: const AppTopBar(title: 'Plan', showBackButton: true,),
      body: items.isEmpty
        ? const Center(child: Text('No planned expenses yet')) 
        : Column(
          children: [
            Padding(
              padding:const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total planned',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('\$${_service.totalPlanned(budget).toStringAsFixed(2)}',
                    style: const TextStyle(fontWeight: FontWeight.bold)
                  )
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, i) {
                  final p = items[i];
                  final canComplete =
                    p.day.index <= WeeklyPeriod.fromDate(DateTime.now()).index;
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    child: ListTile(
                      title: Text(p.title),
                      subtitle: Text(p.day.shortLabel),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('\$${p.amount.toStringAsFixed(2)}'),
                          IconButton(
                            tooltip: 'Mark as paid',
                            icon: const Icon(Icons.check_circle_outline),
                            onPressed: canComplete
                              ? () {
                                  _service.completePlanned(budget, p.id, DateTime.now());
                                  widget.onChanged();
                                }
                              : null,
                          ),
                          IconButton(
                            tooltip: 'Delete',
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () {
                              _service.removePlanned(budget, p.id);
                              widget.onChanged();
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                })
            )
          ],
        )
    );
  }
}