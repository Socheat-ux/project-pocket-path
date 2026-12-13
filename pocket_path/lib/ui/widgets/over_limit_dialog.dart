
import 'package:flutter/material.dart';

Future<void> showOverLimitDialog(
  BuildContext context, {
    required String dayName,
    required double total,
    required double limit
  }) {
    
  return showDialog(
    context: context, 
    builder: (context) => AlertDialog(
      title: const Text('Over Daily Limit'),
      content: Text(
        '$dayName is at \$${total.toStringAsFixed(2)}, '
        'over your daily limit of \$${limit.toStringAsFixed(2)}.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context), 
          child: const Text('OK')
        )
      ],
    )
  );
}