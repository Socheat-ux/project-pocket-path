import 'package:flutter/widgets.dart';
import 'package:pocket_path/ui/widgets/app_text_field.dart';

class ExpenseFormField extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController amountController;

  const ExpenseFormField({
    super.key,
    required this.titleController,
    required this.amountController
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppTextField(
          label: 'Title', 
          controller: titleController,
          validator: (v) {
            final text = v?.trim() ?? '';
            if (text.isEmpty) return 'Please enter a title';
            if (double.tryParse(text) != null) return 'Title must be text, not a number';
            return null;
          },
        ),
        
        const SizedBox(height: 16),

        AppTextField(
          label: 'Amount', 
          controller: amountController, 
          keyboardType: TextInputType.number,
          prefixText: '\$ ',
          validator: (v) {
            final amount = double.tryParse(v?.trim() ?? '');
            if (amount == null || amount <= 0) return 'Enter a number greater than 0';
            return null;
          },
        )
      ],
    );
  }
}