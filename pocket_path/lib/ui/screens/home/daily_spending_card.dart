import 'package:flutter/material.dart';
import 'package:pocket_path/model/day_bar.dart';
import 'package:pocket_path/ui/screens/home/chart_legend.dart';
import 'package:pocket_path/ui/screens/home/day_bar_chart.dart';

class DailySpendingCard extends StatelessWidget {
  final List<DayBar> bars;
  final double dailyLimit;

  const DailySpendingCard({super.key, required this.bars, required this.dailyLimit});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Daily Spending', style: TextStyle(fontWeight: FontWeight.bold)),

                Text('Limit \$${dailyLimit.toStringAsFixed(2)} /day', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),)
              ],
            ),
            const SizedBox(height: 20),
            DayBarChart(bars: bars, dailyLimit: dailyLimit),
            const SizedBox(height: 16),
            const ChartLegend(),
          ],
        ),
      ),
    );
  }
}