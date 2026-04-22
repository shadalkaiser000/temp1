// ============================================================
// route/route.dart — CENTRAL ROUTE MANAGER
// ============================================================
// Instead of scattering route strings everywhere, we keep ALL
// navigation logic in ONE place. This is a common Flutter
// best practice for medium and large apps.
//
// HOW IT WORKS:
//   • AppRoutes.splash / AppRoutes.login etc. are just
//     constant strings like '/splash', '/login'
//   • generateRoute() is a switch that maps each string to
//     the correct Screen widget
//   • In main.dart we pass generateRoute to onGenerateRoute
//
// switch(settings.name) = Flutter checks which screens user wants
// MaterialPageRoute = Actually opens that screen.
// TO NAVIGATE from any screen:
//   Navigator.pushNamed(context, AppRoutes.login);
// ============================================================

import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/login_screen.dart';
import '../screens/register_screen.dart';
import '../screens/homepage.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => SplashScreen());

      case login:
        return MaterialPageRoute(builder: (_) => LoginScreen());

      case register:
        return MaterialPageRoute(builder: (_) => RegisterScreen());

      case home:
        return MaterialPageRoute(builder: (_) => Homepage());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(body: Center(child: Text('Page not found'))),
        );
    }
  }
}
