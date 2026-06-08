import 'package:flutter/material.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/core/constants/image_paths.dart';
import 'package:islami/core/constants/textstyles.dart';

class MostRecentlySuraCard extends StatelessWidget {
  final Function()? onPressed;
  final SuraCardInfo sura;
  const MostRecentlySuraCard({super.key, required this.sura, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.fromLTRB(12, 8, 0, 8),
        margin: EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
          color: ColorApp.gold,
          borderRadius: BorderRadius.circular(20),
        ),

        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(sura.suraNameEng, style: TextstylesApp.text24SomeBlack),
                Text(sura.suraNameAr, style: TextstylesApp.text24SomeBlack),
                Text(sura.versesNum, style: TextstylesApp.text14SomeBlack),
              ],
            ),
            Image.asset(AssetsPath.quranSoraCard, width: 130),
          ],
        ),
      ),
    );
  }
}

class SuraCardInfo {
  final String suraNameAr;
  final String suraNameEng;
  final String versesNum;

  SuraCardInfo({
    required this.suraNameAr,
    required this.suraNameEng,
    required this.versesNum,
  });
}
