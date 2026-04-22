// ============================================================
// main.dart — APP ENTRY POINT
// ============================================================
// This is the FIRST file Flutter looks for when it runs.
// Think of it as the "front door" of the entire app.
//
// It does two things:
//   1. Calls runApp() to start the Flutter engine
//   2. Creates MyApp which wires up our routes
// main() → app starts here
// runApp() → launches Flutter app
// MaterialApp → main wrapper for design/navigation
// initialRoute → first page
// onGenerateRoute → App checks route file for navigation.
// ============================================================

import 'package:flutter/material.dart';
import 'route/route.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRoutes.generateRoute,
    );
  }
}
