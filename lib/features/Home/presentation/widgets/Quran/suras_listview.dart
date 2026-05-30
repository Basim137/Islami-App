import 'package:flutter/material.dart';
import 'package:islami/features/Home/presentation/widgets/Quran/most_recently_card.dart';
import 'package:islami/features/Home/presentation/widgets/Quran/suras_list_card.dart';

class SurasListview extends StatelessWidget {
  final List<SuraCardInfo> suras;
  const SurasListview({super.key, required this.suras});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.fromLTRB(8, 0, 16, 0),
        child: ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: suras.length,

          itemBuilder: (context, i) => SurasListCard(sura: suras[i]),
        ),
      ),
    );
  }
}
