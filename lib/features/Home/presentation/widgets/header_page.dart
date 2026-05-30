import 'package:flutter/material.dart';
import 'package:islami/core/constants/image_paths.dart';

class HeaderPageSection extends StatelessWidget {
  const HeaderPageSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        Image.asset(
          AssetsPath.comonMosque,
          width: MediaQuery.of(context).size.width * 260 / 430,
        ),
      ],
    );
  }
}
