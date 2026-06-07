import 'package:flutter/material.dart';
import 'package:islami/core/constants/image_paths.dart';
import 'package:islami/core/constants/textstyles.dart';
import 'package:islami/features/Home/presentation/widgets/Sebha/sebha.dart';
import 'package:islami/features/Home/presentation/widgets/page_back.dart';

class SebhaPage extends StatelessWidget {
  const SebhaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageBack(
      backImage: AssetsPath.imageSebhaBack,
      child: Column(
        children: [
          Align(
            child: Text(
              'سَبِّحِ اسْمَ رَبِّكَ الأعلى',
              style: TextstylesApp.text36,
              textDirection: TextDirection.rtl,
            ),
          ),
          const Spacer(),
          Sebha(),
          const Spacer(flex: 2),
        ],
      ),
    );
  }
}
