import 'package:flutter/material.dart';
import 'package:islami/core/constants/textstyles.dart';

class PrayTimeCard extends StatelessWidget {
  final String prayName;
  final String prayTime;
  final String prayPeriod;

  const PrayTimeCard({
    super.key,
    required this.prayName,
    required this.prayTime,
    required this.prayPeriod,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 5),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomRight,
          colors: [
            const Color.fromARGB(255, 43, 43, 43),
            const Color.fromARGB(255, 221, 185, 125),
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(prayName, style: TextstylesApp.text16White),
          Text(
            prayTime,
            style: TextStyle(
              fontSize: 30,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(prayPeriod, style: TextstylesApp.text16White),
        ],
      ),
    );
  }
}
