import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_routes.dart';
import 'package:islami/core/constants/image_paths.dart';
import 'package:islami/features/splash/widgets/centre_section.dart';
import 'package:islami/features/splash/widgets/left_section.dart';
import 'package:islami/features/splash/widgets/right_section.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    navigateToOnboarding();
  }

  void navigateToOnboarding() async {
    await Future.delayed(Duration(milliseconds: 1700), () {
      Navigator.pushReplacementNamed(context, AppRoutes.introducation);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: AssetImage(AssetsPath.splashBackImage),
          ),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [LeftSection(), CentreSection(), RightSection()],
        ),
      ),
    );
  }
}
