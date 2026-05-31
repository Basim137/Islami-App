import 'package:flutter/material.dart';
import 'package:islami/features/details/presentation/widgets/ayah.dart';

class SuraAyatView extends StatefulWidget {
  const SuraAyatView({super.key});

  @override
  State<SuraAyatView> createState() => _SuraAyatViewState();
}

class _SuraAyatViewState extends State<SuraAyatView> {
  int? isTapped;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10,
      itemBuilder: (context, index) => Ayah(
        onPressed: () {
          setState(() {
            isTapped = index;
          });
        },
        isPressed: index == isTapped,
        ayah:
            '[7] صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّين',
      ),
    );
  }
}
