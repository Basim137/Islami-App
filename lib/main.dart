import 'package:flutter/material.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/features/Home/presentation/home_screen.dart';
import 'package:islami/features/Introducation/intro_screen.dart';
import 'package:islami/features/splash/splash_screen.dart';
import 'package:islami/features/Introducation/widgets/page_select.dart';

void main() {
  runApp(const IslamiApp());
}

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: ColorApp.backgroundColorApp),
      home: IntroducationScreen(),
    );
  }
}

class Experment extends StatefulWidget {
  const Experment({super.key});

  @override
  State<Experment> createState() => _ExpermentState();
}

class _ExpermentState extends State<Experment> {
  ValueNotifier<int> val = ValueNotifier(0);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ListCurrentPageState(length: 10, current: val),
          ElevatedButton(
            onPressed: () {
              val.value++;
            },
            child: Icon(Icons.preview),
          ),
        ],
      ),
    );
  }
}
