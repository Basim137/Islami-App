import 'package:flutter/material.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/core/constants/textstyles.dart';

class AzkarCard extends StatelessWidget {
  final String image;
  final String cardtitle;
  const AzkarCard({super.key, required this.image, required this.cardtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(16, 10, 6, 16),
      decoration: BoxDecoration(
        color: ColorApp.gold,
        borderRadius: BorderRadius.circular(16),
      ),

      child: Container(
        alignment: Alignment(0, 0),
        padding: EdgeInsets.only(top: 16, bottom: 10, right: 8, left: 8),
        margin: EdgeInsets.all(2),

        decoration: BoxDecoration(
          color: ColorApp.backgroundColorApp,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(
              image: AssetImage(image),
              width: MediaQuery.of(context).size.width * 0.38,
            ),
            const SizedBox(height: 6),
            Text(cardtitle, style: TextstylesApp.text20White),
          ],
        ),
      ),
    );
  }
}
