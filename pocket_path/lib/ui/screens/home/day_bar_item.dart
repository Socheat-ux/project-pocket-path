
import 'package:flutter/material.dart';
import 'package:pocket_path/model/day_bar.dart';

class DayBarItem extends StatelessWidget {
  const DayBarItem({super.key, required this.bar, required this.maxValue});

  final DayBar bar;
  final double maxValue;

  @override
  Widget build(BuildContext context) {
    final double maxHeight = 100;
    final plannedHeight = maxHeight * bar.planned / maxValue;
    final spendHeight = maxHeight * bar.spent / maxValue;

    return Column(
      children: [
        SizedBox(
          height: maxHeight + 20,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                bar.total == 0 ? '' : '\$${bar.total.toStringAsFixed(0)}',
                style: const TextStyle(fontSize: 10),
              ),
              Container(width: 18, height: plannedHeight, color: Colors.blue), 

              Container(
                width: 18,
                height: spendHeight,
                color: bar.isOver ? Colors.red : Colors.green,
              ),
              Container(width: 18, height: 2, color: Colors.grey),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Text(bar.day.name[0].toUpperCase())
      ],
    );
  }
}