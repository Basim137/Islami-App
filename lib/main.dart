import 'package:flutter/material.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/features/Home/presentation/home_screen.dart';
import 'package:islami/features/Introducation/intro_screen.dart';
import 'package:islami/features/splash/splash_screen.dart';

void main() {
  runApp(const IslamiApp());
}

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: ColorApp.someBlack),
      home: IntroducationScreen(),
    );
  }
}
