import 'package:flutter/material.dart';

class SplashLoadingPage extends StatelessWidget {
  const SplashLoadingPage({super.key});

  static const Color backgroundColor = Color(0xFFF8F6EA);
  static const Color primaryBrown = Color(0xFF5C3212);
  static const Color accentBrown = Color(0xFFC49A7A);
  static const Color trackBrown = Color(0xFFEADECD);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 90),
            Expanded(
              child: Center(
                child: Image.asset('assets/images/loading/logo.png', width: 240, height: 240, fit: BoxFit.contain),
              ),
            ),
            Image.asset('assets/images/loading/branding.png', height: 80, fit: BoxFit.contain),
            const SizedBox(height: 3),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 64.0),
              child: SizedBox(
                height: 3,
                child: LinearProgressIndicator(
                  color: primaryBrown,
                  backgroundColor: trackBrown,
                  borderRadius: BorderRadius.all(Radius.circular(2)),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
