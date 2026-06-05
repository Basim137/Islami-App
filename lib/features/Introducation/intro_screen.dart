import 'package:flutter/material.dart';
import 'package:islami/features/Introducation/intro_item_info.dart';

import 'package:islami/features/Introducation/widgets/card_details_view.dart';
import 'package:islami/features/Introducation/widgets/intro_bar.dart';

class IntroducationScreen extends StatefulWidget {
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
                  (i) => IntroCardDetailsView(info: items[i]),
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
