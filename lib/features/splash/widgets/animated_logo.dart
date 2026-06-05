import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:islami/core/constants/image_paths.dart';

class AnimatedLogo extends StatefulWidget {
  const AnimatedLogo({super.key});

  @override
  State<AnimatedLogo> createState() => _AnimatedLogoState();
}

class _AnimatedLogoState extends State<AnimatedLogo> {
  bool isOperating = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        isOperating = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: isOperating ? 1 : 0.1,
      duration: Duration(milliseconds: 1500),
      child: AnimatedOpacity(
        opacity: isOperating ? 1 : 0.1,
        duration: Duration(milliseconds: 1500),
        child: SvgPicture.asset(
          AssetsPath.islamiLogo,
          width: MediaQuery.of(context).size.width * 170 / 430,
        ),
      ),
    );
  }
}
