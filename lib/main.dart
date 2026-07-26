import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:polybook/core/theme/app_theme.dart';
import 'package:polybook/firebase_options.dart';
import 'package:polybook/screens/splash/splash_screen.dart';
import 'package:polybook/screens/home/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const PolyBookApp());
}

class PolyBookApp extends StatelessWidget {
  const PolyBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PolyBook',
      theme: AppTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}