import 'package:flutter/material.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/core/constants/textstyles.dart';

class Ayah extends StatelessWidget {
  final bool isPressed;
  final Function()? onPressed;
  final String ayah;
  const Ayah({
    super.key,
    required this.ayah,
    this.isPressed = false,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          color: ColorApp.gold,
          borderRadius: BorderRadius.circular(16),
        ),

        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          margin: const EdgeInsets.symmetric(horizontal: 1.5, vertical: 1.5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: isPressed ? ColorApp.gold : ColorApp.backgroundColorApp,
          ),
          child: Text(
            textAlign: TextAlign.center,
            textDirection: TextDirection.rtl,
            ayah,
            style: isPressed
                ? TextstylesApp.text20SomeBlack
                : TextstylesApp.text20Gold,
          ),
        ),
      ),
    );
  }
}
