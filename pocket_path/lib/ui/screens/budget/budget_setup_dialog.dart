import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class BudgetSetupDialog extends StatelessWidget {

  final Function(double) onSave;

  BudgetSetupDialog({super.key, required this.onSave});

  final amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add this week budget'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: amountController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Budget Amount'),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              final amount = double.tryParse(amountController.text);
              if (amount == null || amount <= 0) return;
              onSave(amount);
              Navigator.pop(context);
            }, 
            child: const Text('Save')
          )
        ],
        
      ),
    );
  }
}