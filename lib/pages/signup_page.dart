import 'package:material_ui/material_ui.dart';
import 'package:tessera/widgets/auth_widgets.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  bool _agreedToTerms = false;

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
                            'Create account',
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
                            label: 'Full name',
                            hint: 'Your name',
                            prefixIcon: Icons.person_outline,
                            textCapitalization: TextCapitalization.words,
                            textInputAction: TextInputAction.next,
                          ),
                          const SizedBox(height: 12),
                          const AuthTextField(
                            label: 'Email',
                            hint: 'you@example.com',
                            prefixIcon: Icons.mail_outline,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                          ),
                          const SizedBox(height: 12),
                          const AuthTextField(
                            label: 'Password',
                            hint: 'Password',
                            prefixIcon: Icons.lock_outline,
                            obscureText: true,
                            textInputAction: TextInputAction.done,
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Checkbox(
                                value: _agreedToTerms,
                                onChanged: (value) {
                                  setState(() {
                                    _agreedToTerms = value ?? false;
                                  });
                                },
                                activeColor: Colors.black,
                                side: const BorderSide(color: Colors.black),
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                visualDensity: VisualDensity.compact,
                              ),
                              const SizedBox(width: 6),
                              const Expanded(
                                child: Text(
                                  'I agree to the Terms & Ticket Policy',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          AuthPrimaryButton(
                            label: 'Create account',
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
                message: 'Already have an account? ',
                actionLabel: 'Sign in',
                onPressed: () {
                  Navigator.pushNamed(context, '/login');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
