import 'package:flutter/material.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/core/constants/textstyles.dart';
import 'package:islami/features/Home/presentation/widgets/Radio/radio_item_sound_operator.dart';

class RadioItem extends StatelessWidget {
  final String sound;
  final String reciter;
  const RadioItem({super.key, required this.sound, required this.reciter});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      padding: EdgeInsets.only(top: 12),
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: ColorApp.gold,
        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        children: [
          Text(reciter, style: TextstylesApp.text20SomeBlack),
          RadioItemSoundOperator(sound: sound),
        ],
      ),
    );
  }
}
