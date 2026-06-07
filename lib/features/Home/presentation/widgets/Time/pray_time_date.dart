import 'package:flutter/material.dart';
import 'package:islami/core/constants/textstyles.dart';
import 'package:islami/features/Home/presentation/widgets/Time/day_mh.dart';

class PrayTimeDate extends StatelessWidget {
  const PrayTimeDate({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 95,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          const SizedBox(width: 10),
          DayMH(dayMonth: '16 Jul,', year: '2024'),
          Expanded(
            child: Align(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Pray Time', style: TextstylesApp.text20SomeBlack),
                  Text('Tuesday', style: TextstylesApp.text20SomeBlack),
                ],
              ),
            ),
          ),

          DayMH(dayMonth: '09 Muh,', year: '1446'),
          const SizedBox(width: 10),
        ],
      ),
    );
  }
}
