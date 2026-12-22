
import 'package:flutter/material.dart';

class AppBottomNavigation extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const AppBottomNavigation({
    super.key, 
    required this.currentIndex, 
    required this.onTap,
  
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: Colors.green[200],
      currentIndex: currentIndex,
      onTap: onTap,
      items: const[
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Expense'),
        BottomNavigationBarItem(icon: Icon(Icons.event_note), label: 'Plan')
      ],
    );
  }
}