import 'package:flutter/material.dart';
import 'package:islami/core/constants/image_paths.dart';

class LeftSection extends StatelessWidget {
  const LeftSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * 200 / 932),

        Image.asset(
          AssetsPath.leftShape,
          width: MediaQuery.of(context).size.width * 87 / 430,
        ),
      ],
    );
  }
}
