import 'package:material_ui/material_ui.dart';

class OnboardingWidget extends StatelessWidget {
  const OnboardingWidget({
    super.key,
    required this.page,
    required this.eyebrow,
    required this.title,
    required this.highlight,
    required this.description,
    required this.buttonLabel,
    required this.onContinue,
    required this.onSignIn,
  });

  final int page;
  final String eyebrow;
  final String title;
  final String highlight;
  final String description;
  final String buttonLabel;
  final VoidCallback onContinue;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 18, 24, 14),
          child: Column(
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 174,
                    height: 55,
                    child: Image.asset(
                      'assets/images/logos/tessera_logo_white.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${page.toString().padLeft(2, '0')} / 03',
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 9,
                      letterSpacing: .8,
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(width: 34, height: 1, color: Colors.black),
                        const SizedBox(height: 22),
                        Text(
                          eyebrow,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 8,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text.rich(
                          TextSpan(
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 34,
                              height: 1.08,
                              letterSpacing: -1.1,
                              fontWeight: FontWeight.w400,
                            ),
                            children: [
                              TextSpan(text: '$title\n'),
                              TextSpan(
                                text: highlight,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          description,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 13,
                            height: 1.55,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var index = 0; index < 3; index++) ...[
                    if (index > 0) const SizedBox(width: 5),
                    _PageIndicator(active: index + 1 == page),
                  ],
                ],
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: onContinue,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),
                  child: Text(
                    buttonLabel,
                    style: const TextStyle(
                      fontSize: 10,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: onSignIn,
                style: TextButton.styleFrom(
                  foregroundColor: Colors.black,
                  minimumSize: const Size(0, 34),
                ),
                child: const Text.rich(
                  TextSpan(
                    style: TextStyle(fontSize: 10),
                    children: [
                      TextSpan(text: 'Already have an account? '),
                      TextSpan(
                        text: 'Sign in',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PageIndicator extends StatelessWidget {
  const _PageIndicator({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: active ? 20 : 5,
      height: 3,
      decoration: BoxDecoration(
        color: active ? Colors.black : Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: active ? null : Border.all(color: Colors.black, width: .7),
      ),
    );
  }
}
