import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:islami/core/constants/image_paths.dart';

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

          SvgPicture.asset(
            AssetsPath.islamiLogo,
            width: MediaQuery.of(context).size.width * 170 / 430,
          ),

          Image.asset(
            AssetsPath.routeLogo,
            width: MediaQuery.of(context).size.width * 241 / 430,
          ),
        ],
      ),
    );
  }
}
