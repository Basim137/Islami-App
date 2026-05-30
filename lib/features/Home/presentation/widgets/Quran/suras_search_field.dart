import 'package:flutter/material.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/core/constants/textstyles.dart';

class SurasSearchField extends StatelessWidget {
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  const SurasSearchField({super.key, this.onChanged, this.onSubmitted});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 12),
      child: TextField(
        onSubmitted: onSubmitted,
        cursorColor: Colors.white,
        style: TextstylesApp.text16White,
        onChanged: onChanged,
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.book, color: ColorApp.gold),
          hintText: 'Sura Name',

          hintStyle: TextstylesApp.text16White,
          focusedBorder: border(),
          enabledBorder: border(),
          border: border(),
        ),
      ),
    );
  }

  InputBorder border() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: ColorApp.gold),
    );
  }
}
