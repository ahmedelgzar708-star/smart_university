import 'package:flutter/material.dart';
import 'login_page.dart';

void main() {
  runApp(const SmartUniversityApp());
}

class SmartUniversityApp extends StatelessWidget {
  const SmartUniversityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart University',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3155D9),
        ),
      ),
      home: const LoginPage(),
    );
  }
}