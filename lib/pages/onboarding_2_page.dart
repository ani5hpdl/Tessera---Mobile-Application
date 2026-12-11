import 'package:material_ui/material_ui.dart';
import 'package:tessera/pages/login_page.dart';
import 'package:tessera/pages/onboarding_3_page.dart';
import 'package:tessera/widgets/onboarding_widget.dart';

class Onboarding2Page extends StatelessWidget {
  const Onboarding2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      page: 2,
      eyebrow: 'YOUR NIGHT, YOUR CHOICE',
      title: 'Pick the seats',
      highlight: 'you want.',
      description:
          'See the stage layout, choose your seats, and check the total before you pay.',
      buttonLabel: 'CONTINUE',
      onContinue: () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Onboarding3Page()),
      ),
      onSignIn: () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      ),
    );
  }
}
