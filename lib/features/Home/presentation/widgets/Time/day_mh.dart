import 'package:flutter/material.dart';
import 'package:islami/core/constants/textstyles.dart';

class DayMH extends StatelessWidget {
  final String dayMonth;
  final String year;
  const DayMH({super.key, required this.dayMonth, required this.year});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Align(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(dayMonth, style: TextstylesApp.text16White),
            Text(year, style: TextstylesApp.text16White),
          ],
        ),
      ),
    );
  }
}
