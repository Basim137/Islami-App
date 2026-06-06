import 'package:flutter/material.dart';
import 'package:islami/core/constants/image_paths.dart';
import 'package:islami/core/constants/textstyles.dart';
import 'package:islami/features/details/presentation/widgets/sura_ayat_view.dart';
import 'package:islami/features/details/presentation/widgets/sura_completed_view.dart';

class SuraDetails extends StatelessWidget {
  final String suraName;
  final String suraDetails;
  const SuraDetails({
    super.key,
    required this.suraName,
    required this.suraDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(AssetsPath.suraLeftCorner, width: 86),
                    Image.asset(AssetsPath.suraRightCorner, width: 86),
                  ],
                ),
                Text(
                  suraName,
                  style: TextstylesApp.text24Gold,
                  textDirection: TextDirection.rtl,
                ),
              ],
            ),
            Expanded(child: SuraCompletedView(sura: suraDetails)),
          ],
        ),
      ),
    );
  }
}
