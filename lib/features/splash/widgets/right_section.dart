import 'package:flutter/material.dart';
import 'package:islami/core/constants/image_paths.dart';

class RightSection extends StatelessWidget {
  const RightSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,

      children: [
        Image.asset(
          AssetsPath.glow,
          width: MediaQuery.of(context).size.width * 86 / 430,
        ),
        const Spacer(),
        Image.asset(
          AssetsPath.rightShape,
          width: MediaQuery.of(context).size.width * 101 / 430,
        ),
        SizedBox(height: MediaQuery.of(context).size.height * 112 / 932),
      ],
    );
  }
}
