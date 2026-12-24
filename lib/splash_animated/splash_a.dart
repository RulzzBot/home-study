import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:splash_screen/pages/main_menu_pages.dart';

import 'home_a.dart';

class SplashA extends StatelessWidget {
  const SplashA({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      splash: Center(
        child: Lottie.asset("assets/splash_a_2.json"),
      ),
      nextScreen: MainMenuPages(),
      splashIconSize: 150,
    );
  }
}
