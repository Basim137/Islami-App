import 'package:flutter/material.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/core/constants/image_paths.dart';
import 'package:islami/core/constants/textstyles.dart';
import 'package:islami/features/Home/presentation/widgets/Hadeath/hadeath_card_header.dart';

class HadeathCard extends StatelessWidget {
  final String hadithTitle;
  final String hadithDetails;
  const HadeathCard({
    super.key,
    required this.hadithTitle,
    required this.hadithDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: ColorApp.gold,
      ),
      child: Column(
        children: [
          HadeathCardHeader(hadithTitle: hadithTitle),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: SingleChildScrollView(
                padding: EdgeInsets.zero,
                child: Text(
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.center,
                  hadithDetails,
                  style: TextstylesApp.text16SomeBlack,
                ),
              ),
            ),
          ),
          Image.asset(AssetsPath.hadeatMosque),
        ],
      ),
    );
  }
}
