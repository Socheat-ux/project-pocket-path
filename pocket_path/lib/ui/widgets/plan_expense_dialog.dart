import 'package:flutter/material.dart';
import 'package:pocket_path/model/budget_setup.dart';

class PlanExpenseDialog extends StatefulWidget {
  final void Function(String title, double amount, WeeklyPeriod day) onSave;

  const PlanExpenseDialog ({super.key, required this.onSave});

  @override
  State<PlanExpenseDialog> createState() => _PlanExpenseDialogState();
}

class _PlanExpenseDialogState extends State<PlanExpenseDialog> {
  final _formkey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final amountController = TextEditingController();
  
  late final List<WeeklyPeriod> _days;
  late WeeklyPeriod? _day;

  @override
  void initState() {
    final todayIndex = WeeklyPeriod.fromDate(DateTime.now()).index;
    _days = WeeklyPeriod.values.where((d) => d.index > todayIndex).toList();
    _day = _days.isNotEmpty ? _days.first : null;
    super.initState();
  }

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    super.dispose();
  }

  double? parseAmount(String input) {
    final value = double.tryParse(input.trim());
    if (value == null || value <= 0) return null;
    return value;
  }

  String? _validate(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Please enter a title';
    if (double.tryParse(text) != null) return 'Title must be text, not a number';
    return null; 
  }

  void save() {
    if(!_formkey.currentState!.validate()) return;
    widget.onSave(
      titleController.text.trim(),
      parseAmount(amountController.text)!,
      _day!,
    );
    Navigator.pop(context);
  }


  @override
  Widget build(BuildContext context) {
    if (_days.isEmpty) {
      return AlertDialog(
        title: const Text('Add Plan Expense'),
        content: const Text('No days left this week to plan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      );
    }

    return AlertDialog(
      title: const Text('Add Plan Expense'),
      content: Form(
        key: _formkey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: titleController,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: const InputDecoration(labelText: 'title'),
              validator: _validate
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: amountController,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: const InputDecoration(labelText: 'amount', prefixText: '\$ '),
              validator: (v) => parseAmount(v ?? '') == null
                  ? 'Enter a number greater than 0'
                  : null,
            ),
            const SizedBox(height: 12),

            DropdownButtonFormField<WeeklyPeriod>(
              initialValue: _day,
              decoration: const InputDecoration(labelText: 'Plan Day'),
              items: [
                for (final d in _days)
                  DropdownMenuItem(value: d, child: Text(d.shortLabel)),
              ],
              onChanged: (v) => setState(() => _day = v ?? _day),
            )
          ],
        )
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: save, child: const Text('Save')),
      ],
    );
  }
}