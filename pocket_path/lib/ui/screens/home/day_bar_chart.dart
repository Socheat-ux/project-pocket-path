import 'package:flutter/widgets.dart';
import 'package:pocket_path/model/day_bar.dart';
import 'package:pocket_path/ui/screens/home/day_bar_item.dart';

class DayBarChart extends StatelessWidget {
  final List<DayBar> bars;
  final double dailyLimit;

  const DayBarChart({super.key, required this.bars, required this.dailyLimit});

  @override
  Widget build(BuildContext context) {

    final safeLimit =
        (dailyLimit.isNaN || dailyLimit.isInfinite || dailyLimit < 0)
            ? 0.0
            : dailyLimit;

    double maxValue = safeLimit * 1.2;
    
    for (final bar in bars) {
      if (bar.total > maxValue) maxValue = bar.total;
    }
    if (maxValue <= 0) maxValue = 1;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (final bar in bars)
          Expanded(child: DayBarItem(bar: bar, maxValue: maxValue)),
      ],
    );
  }
}