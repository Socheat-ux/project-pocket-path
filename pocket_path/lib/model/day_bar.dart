
import 'package:pocket_path/model/budget_setup.dart';

class DayBar {
  final WeeklyPeriod day;
  final double spent;
  final double planned;
   final double dailyLimit;

  DayBar({
    required this.day,
    required this.spent,
    required this.planned,
    required this.dailyLimit
  });

  double get total => spent + planned;

  bool get isOver => total > dailyLimit;
}