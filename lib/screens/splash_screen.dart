// ============================================================
// screens/splash_screen.dart — SPLASH SCREEN
// ============================================================
// The splash screen is the very first thing users see.
// It shows a logo/animation for ~3 seconds then automatically
// navigates to the Login page.
//
// WHY StatefulWidget?
//   We need initState() to start the Timer and Animation.
//   StatelessWidget has no lifecycle hooks.
//
// LIFECYCLE ORDER:
//   constructor → initState() → build() → ... → dispose()
// ============================================================

import 'dart:async';
import 'package:flutter/material.dart';
import '../route/route.dart';

class SplashScreen extends StatefulWidget {
  //creates the screen
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  //controls the behavior
  @override
  void initState() {
    //automatically runs only onces when the page opens
    super.initState();
    goToNextScreen();
  }

  void goToNextScreen() {
    Timer(Duration(seconds: 3), () {
      // later you can check if user logged in using Firebase
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'My App',
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
