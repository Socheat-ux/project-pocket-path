import 'package:flutter/material.dart';
import 'package:pocket_path/ui/widgets/app_button.dart';
import 'package:pocket_path/ui/widgets/app_top_bar.dart';
import 'package:pocket_path/ui/widgets/expense_form_field.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key, required this.onSave});

  final void Function(String title, double amount) onSave;

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final amountController = TextEditingController();

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    super.dispose();
  }

  void save() {
    if (!_formKey.currentState!.validate()) return;

    final title = titleController.text.trim();
    final amount = double.parse(amountController.text.trim());

    Navigator.pop(context);
    widget.onSave(title, amount);
  }


  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: const AppTopBar(title: 'Add Expense', showBackButton: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: ExpenseFormField(
                titleController: titleController,
                amountController: amountController,
              ),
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