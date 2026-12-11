import 'package:material_ui/material_ui.dart';
import 'package:tessera/widgets/auth_widgets.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF9F7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 8),
          child: Column(
            children: [
              const AuthLogo(),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(maxWidth: 420),
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            'Sign in',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.black,
                              fontFamily: 'serif',
                              fontSize: 27,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Divider(
                            color: Color(0xFFD3D3D3),
                            height: 24,
                          ),
                          const AuthTextField(
                            label: 'Email',
                            hint: 'you@example.com',
                            prefixIcon: Icons.mail_outline,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                          ),
                          const SizedBox(height: 12),
                          AuthTextField(
                            label: 'Password',
                            hint: 'Password',
                            prefixIcon: Icons.lock_outline,
                            obscureText: true,
                            labelAction: 'Forgot password?',
                            onLabelAction: () {},
                            textInputAction: TextInputAction.done,
                          ),
                          const SizedBox(height: 16),
                          AuthPrimaryButton(
                            label: 'Sign in',
                            onPressed: () {
                              Navigator.pushNamed(context, '/dashboard');
                            },
                          ),
                          const SizedBox(height: 16),
                          AuthSocialButtons(
                            onGooglePressed: () {},
                            onApplePressed: () {},
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              AuthAccountLink(
                message: 'New to Tessera? ',
                actionLabel: 'Sign up',
                onPressed: () {
                  Navigator.pushNamed(context, '/signup');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
