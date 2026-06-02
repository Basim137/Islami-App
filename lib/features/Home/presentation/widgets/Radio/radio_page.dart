import 'package:flutter/material.dart';
import 'package:islami/core/constants/image_paths.dart';
import 'package:islami/features/Home/presentation/widgets/Radio/custom_text_button.dart';
import 'package:islami/features/Home/presentation/widgets/Radio/radio_item.dart';
import 'package:islami/features/Home/presentation/widgets/page_back.dart';

class RadioPage extends StatefulWidget {
  const RadioPage({super.key});

  @override
  State<RadioPage> createState() => _RadioPageState();
}

class _RadioPageState extends State<RadioPage> {
  bool leftOrRight = true;
  @override
  Widget build(BuildContext context) {
    return PageBack(
      backImage: AssetsPath.radioBackImage,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                CustomTextButton(
                  text: 'Radio',
                  isTapped: leftOrRight,
                  onTap: changeButton,
                ),
                CustomTextButton(
                  text: 'Reciters',
                  isTapped: !leftOrRight,
                  onTap: changeButton,
                ),
              ],
            ),
          ),

          /////////////////////////////////////
          Expanded(
            child: ListView.builder(
              itemCount: 10,
              itemBuilder: (context, index) =>
                  RadioItem(reciter: 'Ibrahim Al-Akdar', sound: ''),
            ),
          ),
        ],
      ),
    );
  }

  void changeButton() {
    setState(() {
      leftOrRight = !leftOrRight;
    });
  }
}
