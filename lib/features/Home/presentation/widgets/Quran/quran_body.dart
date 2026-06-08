import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_routes.dart';
import 'package:islami/core/constants/textstyles.dart';
import 'package:islami/features/Home/presentation/widgets/Quran/most_recently_card.dart';
import 'package:islami/features/Home/presentation/widgets/Quran/most_recently_listview.dart';
import 'package:islami/features/Home/presentation/widgets/Quran/suras_list_card.dart';

List<SuraCardInfo> test = [
  SuraCardInfo(
    suraNameAr: 'الانبياء',
    suraNameEng: 'Al-Anbiya',
    versesNum: '112 Verses',
  ),
  SuraCardInfo(
    suraNameAr: 'الانبياء',
    suraNameEng: 'Al-Anbiya',
    versesNum: '112 Verses',
  ),
  SuraCardInfo(
    suraNameAr: 'الانبياء',
    suraNameEng: 'Al-Anbiya',
    versesNum: '112 Verses',
  ),
  SuraCardInfo(
    suraNameAr: 'الانبياء',
    suraNameEng: 'Al-Anbiya',
    versesNum: '112 Verses',
  ),
];

class QuranBody extends StatelessWidget {
  const QuranBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: const Padding(
            padding: EdgeInsetsGeometry.only(left: 12, top: 12, bottom: 10),
            child: Text('Most Recently', style: TextstylesApp.text16White),
          ),
        ),
        SliverToBoxAdapter(child: MostRecentlyListView(suras: test)),
        SliverToBoxAdapter(
          child: const Padding(
            padding: EdgeInsetsGeometry.only(left: 12, top: 10, bottom: 8),
            child: Text('Suras List', style: TextstylesApp.text16White),
          ),
        ),

        SliverList(
          delegate: SliverChildBuilderDelegate(
            childCount: test.length,
            (context, i) => Padding(
              padding: EdgeInsets.fromLTRB(8, 0, 16, 0),
              child: SurasListCard(
                sura: test[i],
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.suraView);
                },
              ),
            ),
          ),
        ),

        // SliverToBoxAdapter(child: SurasListview(suras: test)),
      ],
    );
  }
}
