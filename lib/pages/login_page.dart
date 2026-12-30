import 'package:material_ui/material_ui.dart';
import 'package:tessera/pages/bottom_page/dashboard2_page.dart';
import 'package:tessera/pages/dashboard_page.dart';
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
                    Row(
                      children: [
                        Container(
                          width: 22,
                          height: 1,
                          color: Color(0xFF111111),
                        ),
                        SizedBox(width: 10),
                        Text(
                          'LOGIN',
                          style: TextStyle(
                            color: Color(0xFF77736C),
                            fontFamily: 'Inter',
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 2.4,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Welcome\nback.',
                      style: TextStyle(
                        color: Color(0xFF111111),
                        fontFamily: 'PlayfairDisplay',
                        fontStyle: FontStyle.italic,
                        fontSize: 34,
                        height: 1.08,
                        letterSpacing: -0.6,
                      ),
                    ),
                    const SizedBox(height: 26),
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
                            fontFamily: 'Inter',
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    AuthDarkButton(
                      label: 'LOGIN',
                      onPressed: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const Dashboard2Page(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Row(
                      children: [
                        Expanded(child: Divider(color: Color(0xFFD8D6D0))),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            'OR',
                            style: TextStyle(
                              color: Color(0xFF858585),
                              fontFamily: 'Inter',
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 1.8,
                            ),
                          ),
                        ),
                        Expanded(child: Divider(color: Color(0xFFD8D6D0))),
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
                            fontFamily: 'Inter',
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
