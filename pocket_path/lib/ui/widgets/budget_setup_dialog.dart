import 'package:flutter/material.dart';
import 'package:pocket_path/utils/validators.dart';

class BudgetSetupDialog extends StatefulWidget {
  final void Function(double amount) onSave;
  final double? initialBudget; 

  const BudgetSetupDialog({
    super.key,
    required this.onSave,
    required this.initialBudget
  });

  @override
  State<BudgetSetupDialog> createState() => _BudgetSetupDialogState();
}


class _BudgetSetupDialogState extends State<BudgetSetupDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
      Navigator.pop(context, parseAmount(_controller.text));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add this week budget'),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _controller,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          validator: (v) =>
              parseAmount(v ?? '') == null ? 'Enter a valid amount' : null,
        )
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context), 
          child: const Text('Cancel')
        ),
        FilledButton(
          onPressed: _save,
          child: const Text('Save')
        )
      ],
    );
  }
}