import 'dart:async';
import 'package:flutter/material.dart';
import 'package:laza_ecommerce/core/mainColors.dart';
import 'package:laza_ecommerce/screens/firstScreen.dart';
import 'package:laza_ecommerce/DB/firebase/auth_repository.dart';
import 'package:laza_ecommerce/screens/homescreen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () async {
      final authRepo = AuthRepository();
      final currentUser = await authRepo.getCurrentUser();
      if (!mounted) return;

      final Widget next = currentUser != null
          ? const HomeScreen()
          : const Firstscreen();

      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 800),
          pageBuilder: (context, animation, secondaryAnimation) => next,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            // أنيميشن دمج Fade + Slide
            const begin = Offset(0.0, 1.0); // يطلع من تحت
            const end = Offset.zero;
            final tween = Tween(
              begin: begin,
              end: end,
            ).chain(CurveTween(curve: Curves.easeInOut));

            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: animation.drive(tween),
                child: child,
              ),
            );
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.backgroundColor1,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // تقدر تزود كمان أنيميشن للشعار نفسه
            AnimatedOpacity(
              opacity: 1.0,
              duration: const Duration(seconds: 2),
              child: Image.asset("assets/Logo.png", width: 80, height: 60),
            ),
          ],
        ),
      ),
    );
  }
}
