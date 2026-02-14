import 'package:flutter/material.dart';
import '../main.dart';
import '../modules/onBoarding_screen.dart';

class ArtifyApp extends StatelessWidget {
  const ArtifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'SF',
        scaffoldBackgroundColor: const Color(0xFFF6F7F2),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(fontSize: 35, fontWeight: FontWeight.w800),
          headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
          titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          bodyMedium: TextStyle(fontSize: 13, color: Color(0xFF6B6B6B)),
        ),
      ),
      home: OnBoardingScreen(),
    );
  }
}
