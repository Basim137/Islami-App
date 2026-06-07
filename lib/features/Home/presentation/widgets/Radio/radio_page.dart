import 'package:flutter/material.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/core/constants/image_paths.dart';
import 'package:islami/features/Home/presentation/widgets/suras_search_field.dart';
import 'package:islami/features/Home/presentation/widgets/Radio/radio_list_view.dart';
import 'package:islami/features/Home/presentation/widgets/Radio/radio_text_button.dart';
import 'package:islami/features/Home/presentation/widgets/page_back.dart';

class RadioPage extends StatefulWidget {
  const RadioPage({super.key});

  @override
  State<RadioPage> createState() => _RadioPageState();
}

class _RadioPageState extends State<RadioPage> {
  bool leftOrRight = true;
  bool numOrSura = true;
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
                RadioTextButton(
                  text: 'Radio',
                  isTapped: leftOrRight,
                  onTap: changeButton,
                ),
                RadioTextButton(
                  text: 'Reciters',
                  isTapped: !leftOrRight,
                  onTap: changeButton,
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          /////////////////////////////////////
          !leftOrRight
              ? SurasSearchField(
                  hintText: numOrSura ? 'Sura Num' : 'Sura Name',
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        numOrSura = !numOrSura;
                      });
                    },
                    icon: Icon(
                      Icons.swap_horiz_rounded,
                      color: ColorApp.gold,
                      size: 30,
                    ),
                  ),
                )
              : SizedBox(),

          RadioListView(),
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
