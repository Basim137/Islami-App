import 'package:flutter/material.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/core/constants/textstyles.dart';

class SuraAppBar extends StatelessWidget {
  const SuraAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              // Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back, color: ColorApp.gold, size: 24),
          ),
          Text('Al-Fatiha', style: TextstylesApp.text20Gold),
          SizedBox(width: 20),
        ],
      ),
    );
  }
}
