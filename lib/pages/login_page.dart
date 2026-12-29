import 'package:material_ui/material_ui.dart';
import 'package:tessera/pages/signup_page.dart';
import 'package:tessera/utils/my_snackbar.dart';
import 'package:tessera/widgets/auth_widgets.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F3),
      body: SafeArea(
        child: Column(
          children: [
            const AuthHero(title: 'Witness the', highlight: 'Extraordinary.'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Login',
                      style: TextStyle(
                        color: Color(0xFF111111),
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const AuthLabel('Email'),
                    const SizedBox(height: 4),
                    const AuthUnderlineField(
                      hint: 'Enter your email',
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 18),
                    const AuthLabel('Password'),
                    const SizedBox(height: 4),
                    const AuthUnderlineField(
                      hint: 'Enter your password',
                      obscure: true,
                      textInputAction: TextInputAction.done,
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () => showMySnackBar(
                          context: context,
                          message: 'Forgot password coming soon',
                        ),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(0, 30),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text(
                          'Forgot password?',
                          style: TextStyle(
                            color: Color(0xFF777777),
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    AuthDarkButton(
                      label: 'LOGIN',
                      onPressed: () => showMySnackBar(
                        context: context,
                        message: 'Login coming soon',
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Row(
                      children: [
                        Expanded(child: Divider(color: Color(0xFFD0D0CD))),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            'OR',
                            style: TextStyle(
                              color: Color(0xFF858585),
                              fontSize: 10,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),
                        Expanded(child: Divider(color: Color(0xFFD0D0CD))),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: AuthOutlineButton(
                            icon: 'assets/icons/Google.png',
                            label: 'GOOGLE',
                            onPressed: () => showMySnackBar(
                              context: context,
                              message: 'Google login coming soon',
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: AuthOutlineButton(
                            icon: 'assets/icons/apple-logo.png',
                            label: 'APPLE ID',
                            onPressed: () => showMySnackBar(
                              context: context,
                              message: 'Apple login coming soon',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Column(
                      children: [
                        const Text(
                          "Don't have an account?",
                          style: TextStyle(
                            color: Color(0xFF777777),
                            fontSize: 12,
                          ),
                        ),
                        TextButton(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SignupPage(),
                            ),
                          ),
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: const Size(0, 24),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            'Create an account',
                            style: TextStyle(
                              color: Color(0xFF111111),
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
