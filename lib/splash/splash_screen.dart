

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  Future<void> pindahHalaman(BuildContext context) async {
    await Future.delayed(Duration(seconds: 3));
    if(!context.mounted) return;
    Get.offNamed('/homeScreen');
  }

  @override
  Widget build(BuildContext context) {
    pindahHalaman(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Icon(
          Icons.abc,
          size: 100,
          color: Colors.white,
        ),
      )
    );
  }
}
