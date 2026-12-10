import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tessera/pages/onboarding_1_page.dart';
import 'package:tessera/pages/splash_page.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OnboardingPage(),
    );
  }
}
