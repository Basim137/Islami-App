import 'package:flutter/material.dart';
import 'package:islami/core/constants/textstyles.dart';
import 'package:islami/features/Home/presentation/widgets/Quran/most_recently_card.dart';
import 'package:islami/features/Home/presentation/widgets/Quran/most_recently_listview.dart';
import 'package:islami/features/Home/presentation/widgets/Quran/suras_listview.dart';

List<SuraCardInfo> test = [
  SuraCardInfo(suraNameAr: 'الانبياء', suraNameEng: 'Al-Anbiya'),
  SuraCardInfo(suraNameAr: 'الانبياء', suraNameEng: 'Al-Anbiya'),
  SuraCardInfo(suraNameAr: 'الانبياء', suraNameEng: 'Al-Anbiya'),
  SuraCardInfo(suraNameAr: 'الانبياء', suraNameEng: 'Al-Anbiya'),
  SuraCardInfo(suraNameAr: 'الانبياء', suraNameEng: 'Al-Anbiya'),
  SuraCardInfo(suraNameAr: 'الانبياء', suraNameEng: 'Al-Anbiya'),
  SuraCardInfo(suraNameAr: 'الانبياء', suraNameEng: 'Al-Anbiya'),
  SuraCardInfo(suraNameAr: 'الانبياء', suraNameEng: 'Al-Anbiya'),
  SuraCardInfo(suraNameAr: 'الانبياء', suraNameEng: 'Al-Anbiya'),
  SuraCardInfo(suraNameAr: 'الانبياء', suraNameEng: 'Al-Anbiya'),
  SuraCardInfo(suraNameAr: 'الانبياء', suraNameEng: 'Al-Anbiya'),
  SuraCardInfo(suraNameAr: 'الانبياء', suraNameEng: 'Al-Anbiya'),
  SuraCardInfo(suraNameAr: 'الانبياء', suraNameEng: 'Al-Anbiya'),
  SuraCardInfo(suraNameAr: 'الانبياء', suraNameEng: 'Al-Anbiya'),
];

class QuranBody extends StatelessWidget {
  const QuranBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Padding(
          padding: EdgeInsetsGeometry.only(left: 12, top: 18, bottom: 10),
          child: Text('Most Recently', style: TextstylesApp.text16White),
        ),
        MostRecentlyListView(suras: test),
        const Padding(
          padding: EdgeInsetsGeometry.only(left: 12, top: 10, bottom: 8),
          child: Text('Suras List', style: TextstylesApp.text16White),
        ),
        SurasListview(suras: test),
      ],
    );
  }
}
