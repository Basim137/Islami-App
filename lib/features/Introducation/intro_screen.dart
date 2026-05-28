import 'package:flutter/material.dart';
import 'package:islami/core/constants/image_paths.dart';

import 'package:islami/features/Introducation/widgets/card_details_view.dart';
import 'package:islami/features/Introducation/widgets/intro_bar.dart';

class IntroducationScreen extends StatefulWidget {
  final List<IntroItem> items = const [
    IntroItem(
      headImage: AssetsPath.comonMosque,
      bodyImage: AssetsPath.introWelcome,
      title: 'Welcome To Islami App',
    ),
    IntroItem(
      headImage: AssetsPath.comonMosque,
      bodyImage: AssetsPath.introMosque,
      title: 'Welcome To Islami',
      describation: 'We Are Very Excited To Have You In Our Community',
    ),
    IntroItem(
      headImage: AssetsPath.comonMosque,
      bodyImage: AssetsPath.introQuran,
      title: 'Reading The Quran',
      describation: 'Read, and your Lord is the Most Generous',
    ),
    IntroItem(
      headImage: AssetsPath.comonMosque,
      bodyImage: AssetsPath.introBearish,
      title: 'Bearish',
      describation: 'Praise the name of your Lord, the Most High',
    ),
    IntroItem(
      headImage: AssetsPath.comonMosque,
      bodyImage: AssetsPath.introRadio,
      title: 'Holy Quran Radio',
      describation:
          'You can listen to the Holy Quran Radio through the application for free and easily',
    ),
  ];

  const IntroducationScreen({super.key});

  @override
  State<IntroducationScreen> createState() => _IntroducationScreenState();
}

class _IntroducationScreenState extends State<IntroducationScreen> {
  final PageController pageviewControl = PageController();
  ValueNotifier<int> current = ValueNotifier(0);

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();

    current.dispose();
    pageviewControl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            Expanded(
              child: PageView(
                onPageChanged: (value) {
                  current.value = value;
                },
                controller: pageviewControl,
                children: List.generate(
                  5,
                  (i) => IntroCardDetailsView(info: widget.items[i]),
                ),
              ),
            ),

            IntroBar(pageViewController: pageviewControl, current: current),
          ],
        ),
      ),
    );
  }
}

class IntroItem {
  final String headImage;
  final String bodyImage;
  final String title;
  final String? describation;

  const IntroItem({
    required this.headImage,
    required this.bodyImage,
    required this.title,
    this.describation,
  });
}
