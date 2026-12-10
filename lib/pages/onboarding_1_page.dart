import 'package:material_ui/material_ui.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F5),
      body: SafeArea(
        child: Column(
          children: [
            // TOP IMAGE SECTION
            Expanded(
              flex: 6,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Image placeholder
                  Image.asset(
                    "assets/images/onboarding_01.png",
                    fit: BoxFit.cover,
                  ),

                  // Image overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.2),
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.6),
                        ],
                      ),
                    ),
                  ),

                  // Header
                  Positioned(
                    top: 0,
                    left: 0,
                    child: Image.asset(
                      "assets/images/tessera_logo.png",
                      width: 132,
                      height: 42,
                      fit: BoxFit.contain,
                    ),
                  ),

                  // Image caption
                  Positioned(
                    left: 20,
                    bottom: 18,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "01 / DISCOVER THE EXCEPTIONAL",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          width: 35,
                          height: 2,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // BOTTOM CONTENT SECTION
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "A WORLD WORTH DISCOVERING",
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 9,
                        letterSpacing: 2,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Heading
                    RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 25,
                          height: 1.15,
                          fontWeight: FontWeight.w400,
                        ),
                        children: [
                          TextSpan(text: "Discover the\n"),
                          TextSpan(
                            text: "extraordinary.",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Description
                    const Text(
                      "From iconic stages to intimate evenings, "
                      "find experiences worth being there for.",
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 12,
                        height: 1.5,
                      ),
                    ),

                    const Spacer(),

                    // Continue button
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),
                        child: const Text(
                          "CONTINUE",
                          style: TextStyle(
                            fontSize: 10,
                            letterSpacing: 2,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Sign in
                    Center(
                      child: TextButton(
                        onPressed: () {},
                        child: RichText(
                          text: const TextSpan(
                            style: TextStyle(
                              color: Colors.black54,
                              fontSize: 11,
                            ),
                            children: [
                              TextSpan(text: "Already a member? "),
                              TextSpan(
                                text: "Sign in",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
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
