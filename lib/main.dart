import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const ZQuizeApp());
}

class ZQuizeApp extends StatelessWidget {
  const ZQuizeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ZQuize',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C3AFF),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F3FF),
        fontFamily: 'Roboto',
      ),
      home: const SplashScreen(),
    );
  }
}
