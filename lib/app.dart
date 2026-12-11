import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tessera/pages/login_page.dart';
import 'package:tessera/pages/dashboard_page.dart';
import 'package:tessera/pages/onboarding_1_page.dart';
import 'package:tessera/pages/onboarding_2_page.dart';
import 'package:tessera/pages/onboarding_3_page.dart';
import 'package:tessera/pages/signup_page.dart';
import 'package:tessera/pages/splash_page.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/dashboard': (context) => const DashboardPage(),
      },
      home: const SplashPage(),
    );
  }
}
