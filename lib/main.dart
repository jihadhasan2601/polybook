import 'package:flutter/material.dart';
import 'package:polybook/screens/splash/splash_screen.dart';

void main() {
  runApp(const PolyBookApp());
}

class PolyBookApp extends StatelessWidget {
  const PolyBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PolyBook',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}