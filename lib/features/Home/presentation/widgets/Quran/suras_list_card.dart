import 'package:flutter/material.dart';
import 'package:islami/core/constants/image_paths.dart';
import 'package:islami/core/constants/textstyles.dart';
import 'package:islami/features/Home/presentation/widgets/Quran/most_recently_card.dart';

class SurasListCard extends StatelessWidget {
  final SuraCardInfo sura;
  final Function()? onPressed;
  const SurasListCard({super.key, required this.sura, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Column(
        children: [
          SizedBox(
            height: 60,
            child: Row(
              children: [
                Container(
                  alignment: Alignment(0, 0),
                  width: 60,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AssetsPath.quranNumSora),
                    ),
                  ),
                  child: Text('59', style: TextstylesApp.text14W),
                ),

                const SizedBox(width: 12),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(sura.suraNameEng, style: TextstylesApp.text20White),

                    Text(sura.versesNum, style: TextstylesApp.text14W),
                  ],
                ),
                const Spacer(),
                Text(sura.suraNameAr, style: TextstylesApp.text20White),
              ],
            ),
          ),
          const Divider(indent: 50, endIndent: 50),
        ],
      ),
    );
  }
}
