import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:polybook/firebase_options.dart';
import 'package:polybook/screens/splash/splash_screen.dart';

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
      theme: ThemeData(useMaterial3: true),
      home: const SplashScreen(),
    );
  }
}