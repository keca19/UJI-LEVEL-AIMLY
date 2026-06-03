import 'package:flutter/material.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 1800), () {

      Navigator.pushReplacement(
        context,

        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 300),

          pageBuilder: (_, __, ___) => const OnboardingScreen(),

          transitionsBuilder: (_, animation, __, child) {

            return FadeTransition(
              opacity: animation,
              child: child,
            );

          },
        ),
      );

    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Image.asset(
              "assets/logo.png",
              height: 160,
            ),

            const SizedBox(height: 20),

          
            

          ],
        ),
      ),
    );
  }
}