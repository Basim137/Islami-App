import 'package:flutter/material.dart';
import 'package:islami/core/constants/image_paths.dart';
import 'package:islami/core/constants/textstyles.dart';

class HadeathCardHeader extends StatelessWidget {
  final String hadithTitle;

  const HadeathCardHeader({super.key, required this.hadithTitle});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(8, 8, 8, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(AssetsPath.hadeathLeftCorner, width: 70),

              Image.asset(AssetsPath.hadeathRightCorner, width: 70),
            ],
          ),
        ),
        Text(hadithTitle, style: TextstylesApp.text24SomeBlack),
      ],
    );
  }
}
