import 'package:flutter/material.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/core/constants/image_paths.dart';
import 'package:islami/core/constants/textstyles.dart';
import 'package:islami/features/Home/presentation/widgets/Sebha/sebha.dart';

class SebhaPage extends StatelessWidget {
  const SebhaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AssetsPath.imageSebhaBack),
          fit: BoxFit.fill,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color.fromARGB(180, 33, 33, 33),
              ColorApp.backgroundColorApp,
            ],
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Image.asset(
              AssetsPath.comonMosque,
              width: MediaQuery.of(context).size.width * 285 / 430,
            ),
            Align(
              child: Text(
                'سَبِّحِ اسْمَ رَبِّكَ الأعلى',
                style: TextstylesApp.text36,
              ),
            ),
            const Spacer(),
            Sebha(),
            const Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}
