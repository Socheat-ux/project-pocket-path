
import 'package:pocket_path/model/budget_setup.dart';

class DayBar {
  final WeeklyPeriod day;
  final double spent;
  final double planned;
  final bool isOver;

  DayBar({
    required this.day,
    required this.spent,
    required this.planned,
    this.isOver = false
  });

  double get total => spent + planned;
}