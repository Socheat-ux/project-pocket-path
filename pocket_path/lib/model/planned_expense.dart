import 'package:pocket_path/model/budget_setup.dart';
import 'package:uuid/uuid.dart';

const _uuid = Uuid(); 

class PlannedExpenses {
  final String id;
  final String title;
  final double amount;
  final WeeklyPeriod day;

  PlannedExpenses({ 
    required this.title, 
    required this.amount, 
    required this.day, 
  }) : id = _uuid.v4();
  
}