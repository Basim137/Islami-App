import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_routes.dart';
import 'package:islami/features/Home/presentation/widgets/Quran/most_recently_card.dart';

class MostRecentlyListView extends StatelessWidget {
  final List<SuraCardInfo> suras;

  const MostRecentlyListView({super.key, required this.suras});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(left: 12),
      child: SizedBox(
        height: 148,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: suras.length,

          itemBuilder: (context, i) => MostRecentlySuraCard(
            sura: suras[i],
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.suraView);
            },
          ),
        ),
      ),
    );
  }
}
