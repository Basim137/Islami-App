import 'package:flutter/material.dart';
import 'package:islami/core/constants/textstyles.dart';

import 'package:islami/features/onboarding/widgets/page_select.dart';

class OnBoardScreen extends StatefulWidget {
  const OnBoardScreen({super.key});

  @override
  State<OnBoardScreen> createState() => _OnBoardScreenState();
}

class _OnBoardScreenState extends State<OnBoardScreen> {
  final PageController pageviewControl = PageController();
  ValueNotifier<int> current = ValueNotifier(0);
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
                children: [
                  Hhh(
                    cardHeadImage: 'assets/Group 31.png',
                    cardBodyImage: 'assets/Frame 3.png',
                    cardTitle: 'Welcome To Islami App',
                  ),
                  Hhh(
                    cardHeadImage: 'assets/Group 31.png',
                    cardBodyImage: 'assets/Frame 3 (1).png',
                    cardTitle: 'Welcome To Islami',
                    cardDescribation:
                        'We Are Very Excited To Have You In Our Community',
                  ),
                  Hhh(
                    cardHeadImage: 'assets/Group 31.png',
                    cardBodyImage: 'assets/Frame 3 (2).png',
                    cardTitle: 'Reading The Quran',
                    cardDescribation:
                        'Read, and your Lord is the Most Generous',
                  ),
                  Hhh(
                    cardHeadImage: 'assets/Group 31.png',
                    cardBodyImage: 'assets/Frame 3 (3).png',
                    cardTitle: 'Bearish',
                    cardDescribation:
                        'Praise the name of your Lord, the Most High',
                  ),
                  Hhh(
                    cardHeadImage: 'assets/Group 31.png',
                    cardBodyImage: 'assets/Frame 3 (4).png',
                    cardTitle: 'Holy Quran Radio',
                    cardDescribation:
                        'You can listen to the Holy Quran Radio through the application for free and easily',
                  ),
                ],
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () {
                    pageviewControl.previousPage(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.linear,
                    );
                  },
                  child: Text('Back', style: TextstylesApp.text16),
                ),
                ListCurrentPageState(length: 5, current: current),
                TextButton(
                  onPressed: () {
                    pageviewControl.nextPage(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.linear,
                    );
                  },
                  child: Text('Next', style: TextstylesApp.text16),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Hhh extends StatelessWidget {
  final String cardHeadImage;
  final String cardBodyImage;
  final String cardTitle;
  final String? cardDescribation;
  const Hhh({
    super.key,
    required this.cardHeadImage,
    required this.cardBodyImage,
    required this.cardTitle,
    this.cardDescribation,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 14),

        Image.asset(cardHeadImage, width: 260),

        const Spacer(flex: 1),
        Image.asset(cardBodyImage),
        const Spacer(flex: 1),
        Text(cardTitle, style: TextstylesApp.text23),
        if (cardDescribation != null) const Spacer(flex: 2),
        if (cardDescribation != null)
          Text(
            textAlign: TextAlign.center,
            cardDescribation!,
            style: TextstylesApp.text19,
          ),
        const Spacer(),
      ],
    );
  }
}
