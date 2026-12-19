import 'package:flutter/material.dart';
import 'package:pocket_path/ui/widgets/app_button.dart';
import 'package:pocket_path/ui/widgets/expense_form_field.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key, required this.onSave});

  final void Function(String title, double amount) onSave;

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final titleController = TextEditingController();
  final amountController = TextEditingController();

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    super.dispose();
  }

  void save() {
    final title = titleController.text.trim();
    final amount = double.tryParse(amountController.text.trim());

    if (title.isEmpty || amount == null || amount <= 0) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          content: const Text('Title/Amount cannot be empty!'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    Navigator.pop(context);
    widget.onSave(title, amount);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Add Expense')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ExpenseFormField(
              titleController: titleController,
              amountController: amountController,
            ),
            const Spacer(),
            AppButton(
              label: 'Save',
              onPressed: save,
              backgroundColor: scheme.primary,
              foregroundColor: scheme.onPrimary,
            ),
          ],
        ),
      ),
    );
  }
}