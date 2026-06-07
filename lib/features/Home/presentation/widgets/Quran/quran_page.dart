import 'package:flutter/material.dart';
import 'package:islami/core/constants/image_paths.dart';

import 'package:islami/features/Home/presentation/widgets/Quran/quran_body.dart';

import 'package:islami/features/Home/presentation/widgets/suras_search_field.dart';
import 'package:islami/features/Home/presentation/widgets/page_back.dart';

class QuranPage extends StatefulWidget {
  const QuranPage({super.key});

  @override
  State<QuranPage> createState() => _QuranPageState();
}

class _QuranPageState extends State<QuranPage> {
  @override
  Widget build(BuildContext context) {
    return PageBack(
      backImage: AssetsPath.quranImageBack,
      child: Column(
        children: [
          SurasSearchField(hintText: 'Sura Name'),
          Expanded(child: QuranBody()),
        ],
      ),
    );
  }
}
