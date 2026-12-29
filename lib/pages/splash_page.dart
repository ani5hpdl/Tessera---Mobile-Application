import 'package:material_ui/material_ui.dart';
import 'package:tessera/pages/onboarding_1_page.dart';

class SplashPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const Onboarding1Page(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            Center(
              child: Image.asset(
                "assets/images/logos/tessera_logo.png",
                width: 300,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            const Text(
              "ACCESS THE EXTRAORDINARY",
              style: TextStyle(
                color: Colors.orangeAccent,
                fontSize: 9,
                letterSpacing: 2.4,
                fontWeight: FontWeight.w400,
              ),
            ),
            const Spacer(),
            Container(
              width: 20,
              height: 1,
              color: Colors.orangeAccent,
            ),
            const SizedBox(
              height: 14,
            ),
            const Text(
              'A world beyond the ordinary.',
              style: TextStyle(color: Colors.white70, fontSize: 11),
            ),
            const SizedBox(
              height: 40,
            ),
          ],
        ),
      ),
    );
  }
}
