import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_routes.dart';
import 'package:islami/core/constants/textstyles.dart';
import 'package:islami/features/Introducation/widgets/page_select_status.dart';

class IntroBar extends StatelessWidget {
  final PageController pageViewController;
  final ValueNotifier<int> current;

  const IntroBar({
    super.key,
    required this.pageViewController,
    required this.current,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: current,
      builder: (context, i, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            (current.value != 0)
                ? TextButton(
                    onPressed: () {
                      pageViewController.previousPage(
                        duration: Duration(milliseconds: 500),
                        curve: Curves.linear,
                      );
                    },
                    child: Text('Back', style: TextstylesApp.text16Gold),
                  )
                : SizedBox(width: 55),
            ListCurrentPageState(length: 5, current: current),
            TextButton(
              onPressed: () {
                if (current.value == 4) {
                  Navigator.pushReplacementNamed(context, AppRoutes.home);
                }

                pageViewController.nextPage(
                  duration: Duration(milliseconds: 500),
                  curve: Curves.linear,
                );
              },
              child: Text(
                (current.value != 4) ? 'Next' : 'Finish',
                style: TextstylesApp.text16Gold,
              ),
            ),
          ],
        );
      },
    );
  }
}
