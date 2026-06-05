import 'package:flutter/material.dart';
import 'package:islami/core/constants/image_paths.dart';
import 'package:islami/features/splash/widgets/animated_logo.dart';

class CentreSection extends StatelessWidget {
  const CentreSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(top: 40, bottom: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            AssetsPath.mosque,
            width: MediaQuery.of(context).size.width * 240 / 430,
          ),

          AnimatedLogo(),
          Image.asset(
            AssetsPath.routeLogo,
            width: MediaQuery.of(context).size.width * 241 / 430,
          ),
        ],
      ),
    );
  }
}
