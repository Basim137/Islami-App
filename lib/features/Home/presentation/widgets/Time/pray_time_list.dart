import 'package:flutter/material.dart';
import 'package:islami/features/Home/presentation/widgets/Time/pray_time_card.dart';

class PrayTimeList extends StatefulWidget {
  const PrayTimeList({super.key});

  @override
  State<PrayTimeList> createState() => _PrayTimeListState();
}

class _PrayTimeListState extends State<PrayTimeList> {
  PageController pageController = PageController(
    viewportFraction: 0.29,
    initialPage: 2,
  );
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.15,
      child: PageView.builder(
        itemCount: 5,
        controller: pageController,
        itemBuilder: (context, index) => AnimatedBuilder(
          animation: pageController,
          builder: (context, child) => Transform.scale(
            scale: index == pageController.page?.round() ? 1 : 0.83,
            child: PrayTimeCard(
              prayName: 'ASR',
              prayPeriod: 'PM',
              prayTime: '04:38',
            ),
          ),
        ),
      ),
    );
  }
}
