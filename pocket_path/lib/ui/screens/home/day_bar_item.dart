
import 'package:flutter/material.dart';
import 'package:pocket_path/model/day_bar.dart';

class DayBarItem extends StatelessWidget {
  const DayBarItem({super.key, required this.bar, required this.maxValue});

  final DayBar bar;
  final double maxValue;

  @override
  Widget build(BuildContext context) {
    const double maxHeight = 100;

    double heightOf(double value) {
      if (maxValue <= 0 || value.isNaN || value.isInfinite) return 0;
      return (maxHeight * value / maxValue).clamp(0.0, maxHeight);
    }

    final plannedHeight = heightOf(bar.planned);
    final spendHeight = heightOf(bar.spent);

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
              Container(
                width: 18, 
                height: plannedHeight, 
                color: bar.isOver ? Colors.red.shade300 : Colors.blue
              ), 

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
        Text(bar.day.shortLabel)
      ],
    );
  }
}