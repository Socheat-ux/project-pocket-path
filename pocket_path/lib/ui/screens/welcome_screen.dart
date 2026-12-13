
import 'package:flutter/material.dart';
import 'package:pocket_path/ui/widgets/app_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, required this.onStart});

  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade400,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const Spacer(flex: 2),
              Image.asset('assets/pocket_path_logo.png', height: 96),
              const SizedBox(height: 28),
              const Text(
                'Welcome To Pocket Path!',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
              ),

              const SizedBox(height: 10),

              const Text(
                'Plan your week, track daily spending and stay within your budget.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, height: 1.4, color: Colors.white),
              ),

              const Spacer(flex: 3),

              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 32),
                  child: Center(
                    child: AppButton(
                      label: 'Get Started',
                      onPressed: onStart,
                      width: 220,
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.green.shade800,
                    ),
                  ),
                ),
              )
            ],
          ),
        )
      ),
    );
  }
}