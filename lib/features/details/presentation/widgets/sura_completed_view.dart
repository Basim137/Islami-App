import 'package:flutter/material.dart';
import 'package:islami/core/constants/textstyles.dart';

class SuraCompletedView extends StatelessWidget {
  final String sura;
  const SuraCompletedView({super.key, required this.sura});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(10, 12, 10, 0),
      child: Text(
        textAlign: TextAlign.center,
        textDirection: TextDirection.rtl,
        sura,
        style: TextstylesApp.text20Gold,
      ),
    );
  }
}
