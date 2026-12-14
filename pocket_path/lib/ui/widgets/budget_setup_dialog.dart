import 'package:flutter/material.dart';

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
    _controller = TextEditingController(
      text: widget.initialBudget?.toString() ?? '',
    );
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    widget.onSave(parseAmount(_controller.text)!);
    Navigator.pop(context);
  }

  double? parseAmount(String input) {
    final value = double.tryParse(input.trim());
    if (value == null || value <= 0) return null;
    return value;
  }

  String? _validate(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Please enter your budget';
    if (parseAmount(text) == null) return 'Enter a number';
    return null; 
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add this week budget'),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _controller,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          validator: _validate    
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