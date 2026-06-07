import 'package:flutter/material.dart';
import 'package:islami/core/constants/image_paths.dart';
import 'package:islami/core/constants/textstyles.dart';

class Sebha extends StatefulWidget {
  final int num;

  const Sebha({super.key, this.num = 0});

  @override
  State<Sebha> createState() => _SebhaState();
}

class _SebhaState extends State<Sebha> {
  late int num;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    num = widget.num;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(AssetsPath.homeSebhaHead, width: 100),
        GestureDetector(
          onTap: () {
            setState(() {
              num++;
            });
          },
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage(AssetsPath.homeSebhaBody),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'سبحان الله',
                  style: TextstylesApp.text36,
                  textDirection: TextDirection.rtl,
                ),
                Text(num.toString(), style: TextstylesApp.text36),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
