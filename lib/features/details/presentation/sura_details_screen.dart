import 'package:flutter/material.dart';
import 'package:islami/core/constants/image_paths.dart';

import 'package:islami/features/details/presentation/widgets/sura_app_bar.dart';
import 'package:islami/features/details/presentation/widgets/sura_view.dart';

class SuraDetailsScreen extends StatelessWidget {
  final String suraName;
  final String sura;

  const SuraDetailsScreen({
    super.key,
    required this.suraName,
    required this.sura,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SuraAppBar(),
          SuraDetails(suraName: suraName, suraDetails: sura),
          Image.asset(AssetsPath.suraMosque),
        ],
      ),
    );
  }
}
