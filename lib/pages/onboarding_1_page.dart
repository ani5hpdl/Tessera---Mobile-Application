import 'package:material_ui/material_ui.dart';
import 'package:tessera/pages/onboarding_2_page.dart';
import 'package:tessera/pages/login_page.dart';
import 'package:tessera/widgets/onboarding_widget.dart';

class Onboarding1Page extends StatelessWidget {
  const Onboarding1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      page: 1,
      eyebrow: 'LIVE MUSIC, YOUR WAY',
      title: 'Find concerts',
      highlight: 'near you.',
      description:
          'Browse concerts by city, see who’s playing, and compare ticket prices.',
      buttonLabel: 'CONTINUE',
      onContinue: () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Onboarding2Page()),
      ),
      onSignIn: () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      ),
    );
  }
}
