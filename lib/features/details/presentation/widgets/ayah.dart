import 'package:flutter/material.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/core/constants/textstyles.dart';

class Ayah extends StatelessWidget {
  final String ayah;
  const Ayah({super.key, required this.ayah});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: ColorApp.gold,
        borderRadius: BorderRadius.circular(12),
      ),

      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
        margin: EdgeInsets.symmetric(horizontal: 1.5, vertical: 1.5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: ColorApp.backgroundColorApp,
        ),
        child: Text(
          textAlign: TextAlign.center,
          textDirection: TextDirection.rtl,
          ayah,
          style: TextstylesApp.text20Gold,
        ),
      ),
    );
  }
}
