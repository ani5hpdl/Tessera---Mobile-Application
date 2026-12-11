import 'package:material_ui/material_ui.dart';
import 'package:tessera/pages/login_page.dart';
import 'package:tessera/widgets/onboarding_widget.dart';

class Onboarding3Page extends StatelessWidget {
  const Onboarding3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      page: 3,
      eyebrow: 'YOUR TICKET, ALWAYS WITH YOU',
      title: 'Show your ticket',
      highlight: 'at the door.',
      description:
          'Open your digital ticket in Tessera and show its barcode at the venue entrance.',
      buttonLabel: 'GET STARTED',
      onContinue: () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      ),
      onSignIn: () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      ),
    );
  }
}
