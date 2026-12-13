import 'package:flutter/material.dart';
import 'package:pocket_path/ui/screens/home_screen.dart';
import 'package:pocket_path/ui/screens/welcome_screen.dart';

void main() => runApp(const PocketPathApp());

class PocketPathApp extends StatelessWidget {
  const PocketPathApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp( 
    debugShowCheckedModeBanner: false,
    home: Builder(
      builder: (context) => WelcomeScreen(
        onStart: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomeScreen()),
          );
        },
      ),
    )
  );
}