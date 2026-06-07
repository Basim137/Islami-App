import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/core/constants/textstyles.dart';

class SurasSearchField extends StatelessWidget {
  final String hintText;
  final Widget? suffixIcon;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  const SurasSearchField({
    super.key,
    this.onChanged,
    this.onSubmitted,
    required this.hintText,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 12, vertical: 6),
      child: TextField(
        onSubmitted: onSubmitted,
        cursorColor: Colors.white,
        style: TextstylesApp.text16White,
        onChanged: onChanged,
        decoration: InputDecoration(
          suffixIcon: suffixIcon,
          prefixIcon: Icon(
            FontAwesomeIcons.bookQuran.data,
            color: ColorApp.gold,
          ),
          hintText: hintText,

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
