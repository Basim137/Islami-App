import 'package:flutter/material.dart';
import 'package:islami/core/constants/textstyles.dart';
import 'package:islami/features/Introducation/intro_item_info.dart';

class IntroCardDetailsView extends StatelessWidget {
  final IntroItemInfo info;

  const IntroCardDetailsView({super.key, required this.info});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 16),

        Image.asset(
          info.headImage,
          width: MediaQuery.of(context).size.width * 290 / 430,
        ),

        const Spacer(),
        Image.asset(
          info.bodyImage,
          width: MediaQuery.of(context).size.width * 395 / 430,
        ),
        const Spacer(),
        Text(info.title, style: TextstylesApp.text24Gold),
        if (info.describation != null) const Spacer(),
        if (info.describation != null)
          Text(
            textAlign: TextAlign.center,
            info.describation!,
            style: TextstylesApp.text20Gold,
          ),
        const Spacer(),
      ],
    );
  }
}
