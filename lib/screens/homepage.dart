// ============================================================
// screens/homepage.dart — HOME PAGE
// ============================================================
// Shown after a successful login or registration.
// Contains a greeting card, action grid, and activity list.
//
// WHY StatelessWidget?
//   This page just displays fixed content. Nothing changes
//   after it's built, so we don't need State at all.
//
// LOGOUT:
//   pushNamedAndRemoveUntil to '/login' with (r) => false
//   clears the entire stack so Back exits the app.
// ============================================================

import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Homepage")),
      body: Center(child: Text("Welcome Home", style: TextStyle(fontSize: 24))),
    );
  }
}
