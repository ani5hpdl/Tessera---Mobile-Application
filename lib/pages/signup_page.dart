import 'package:material_ui/material_ui.dart';
import 'package:tessera/pages/login_page.dart';
import 'package:tessera/utils/my_snackbar.dart';
import 'package:tessera/widgets/auth_widgets.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F3),
      body: SafeArea(
        child: Column(
          children: [
            const AuthHero(
              title: 'Your story',
              highlight: 'starts here.',
              eyebrow: 'JOIN THE EXPERIENCE',
              description:
                  'Create your account and discover experiences worth remembering.',
              heightFactor: 0.30,
            ),
            Expanded(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 22,
                          height: 1,
                          color: const Color(0xFF111111),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'CREATE ACCOUNT',
                          style: TextStyle(
                            color: Color(0xFF77736C),
                            fontFamily: 'Inter',
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 2.0,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(text: 'Create your\n'),
                          TextSpan(text: 'account.'),
                        ],
                      ),
                      style: TextStyle(
                        color: Color(0xFF111111),
                        fontFamily: 'PlayfairDisplay',
                        fontStyle: FontStyle.italic,
                        fontSize: 34,
                        height: 1.08,
                        letterSpacing: -0.6,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Row(
                      children: [
                        Expanded(
                          child: _SignupField(
                            label: 'First name',
                            hint: 'Your first name',
                            textCapitalization: TextCapitalization.words,
                            textInputAction: TextInputAction.next,
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: _SignupField(
                            label: 'Last name',
                            hint: 'Your last name',
                            textCapitalization: TextCapitalization.words,
                            textInputAction: TextInputAction.next,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const _SignupField(
                      label: 'Email address',
                      hint: 'Enter your email',
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 12),
                    const _SignupField(
                      label: 'Phone number',
                      hint: 'Enter your phone number',
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 12),
                    const _SignupField(
                      label: 'Password',
                      hint: 'Create a password',
                      obscure: true,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 18),
                    AuthDarkButton(
                      label: 'CREATE ACCOUNT',
                      onPressed: () => showMySnackBar(
                        context: context,
                        message: 'Sign up coming soon',
                      ),
                    ),
                    const SizedBox(height: 18),
                    Column(
                      children: [
                        const Text(
                          'Already have an account?',
                          style: TextStyle(
                            color: Color(0xFF777777),
                            fontFamily: 'Inter',
                            fontSize: 12,
                          ),
                        ),
                        TextButton(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoginPage(),
                            ),
                          ),
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: const Size(0, 24),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            'Sign in',
                            style: TextStyle(
                              color: Color(0xFF111111),
                              fontFamily: 'Inter',
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SignupField extends StatelessWidget {
  const _SignupField({
    required this.label,
    required this.hint,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.obscure = false,
  });

  final String label;
  final String hint;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final bool obscure;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AuthLabel(label),
        const SizedBox(height: 4),
        AuthUnderlineField(
          hint: hint,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          textCapitalization: textCapitalization,
          obscure: obscure,
        ),
      ],
    );
  }
}
