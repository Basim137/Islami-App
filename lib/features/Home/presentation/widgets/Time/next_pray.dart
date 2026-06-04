import 'package:flutter/material.dart';
import 'package:islami/core/constants/textstyles.dart';

class NextPray extends StatelessWidget {
  const NextPray({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(),
          Text('Next Pray - 02:32', style: TextstylesApp.text16SomeBlack),
          Icon(Icons.volume_off),
        ],
      ),
    );
  }
}
