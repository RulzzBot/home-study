import 'package:flutter/material.dart';

class HomeA extends StatelessWidget {
  const HomeA({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Screen"),
      ),
      body: SingleChildScrollView(
        child: Text("Belajar membuat SplasScreen"),
      ),
    );
  }
}
