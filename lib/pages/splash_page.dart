import 'package:material_ui/material_ui.dart';

class SplashPage extends StatelessWidget {
  const new({super.key});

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
                "assets/images/tessera_logo.png",
                width: 300,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(
              width: 16,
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
