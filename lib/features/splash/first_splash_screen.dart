import 'package:flutter/material.dart';

import 'package:islami/features/splash/widgets/centre_section.dart';
import 'package:islami/features/splash/widgets/left_section.dart';
import 'package:islami/features/splash/widgets/right_section.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: AssetImage('assets/splashBackImage.png'),
          ),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          children: [
            Expanded(child: LeftSection()),
            Expanded(flex: 3, child: CentreSection()),
            Expanded(child: RightSection()),
          ],
        ),
      ),
    );
  }
}
