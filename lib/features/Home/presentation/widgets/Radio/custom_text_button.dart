import 'package:flutter/material.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/core/constants/textstyles.dart';

class CustomTextButton extends StatelessWidget {
  final Function()? onTap;
  final bool isTapped;
  final String text;
  const CustomTextButton({
    super.key,
    this.onTap,
    this.isTapped = false,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: Alignment(0, 0),
          padding: EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: isTapped
                ? ColorApp.gold
                : const Color.fromARGB(170, 33, 33, 33),
          ),
          child: Text(text, style: TextstylesApp.text16White),
        ),
      ),
    );
  }
}
