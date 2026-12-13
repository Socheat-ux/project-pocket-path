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
        AppTextField(label: 'Title', controller: titleController),
        const SizedBox(height: 16),
        AppTextField(label: 'Amount', controller: amountController, keyboardType: TextInputType.number)
      ],
    );
  }
}