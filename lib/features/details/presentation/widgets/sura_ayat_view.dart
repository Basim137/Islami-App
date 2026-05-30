import 'package:flutter/material.dart';
import 'package:islami/features/details/presentation/widgets/ayah.dart';

class SuraAyatView extends StatelessWidget {
  const SuraAyatView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10,
      itemBuilder: (context, index) => Ayah(
        ayah:
            '[7] صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّين',
      ),
    );
  }
}
