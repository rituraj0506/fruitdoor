import 'package:flutter/material.dart';
import 'package:fruitdoor/splash_screen.dart';
import 'package:fruitdoor/theme/lightmode.dart';

void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightMode,
      home: UltraPremiumSplash(),
    );
  }
}

