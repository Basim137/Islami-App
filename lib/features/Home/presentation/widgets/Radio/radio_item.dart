import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/core/constants/image_paths.dart';
import 'package:islami/core/constants/textstyles.dart';

class RadioItem extends StatefulWidget {
  final String sound;
  final String reciter;

  const RadioItem({super.key, required this.sound, required this.reciter});

  @override
  State<RadioItem> createState() => _RadioItemState();
}

class _RadioItemState extends State<RadioItem> {
  bool isPaused = true;
  bool isVolumeUp = true;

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
          Text(widget.reciter, style: TextstylesApp.text20SomeBlack),
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  isPaused ? AssetsPath.radioMosque : AssetsPath.radioSoundWave,
                ),
                fit: BoxFit.fill,
              ),
              color: ColorApp.gold,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 80, width: 60),
                IconButton(
                  onPressed: () {
                    setState(() {
                      isPaused = !isPaused;
                    });
                  },
                  icon: isPaused
                      ? Icon(
                          FontAwesomeIcons.play.data,
                          color: Colors.black,
                          size: 38,
                        )
                      : Icon(
                          FontAwesomeIcons.pause.data,
                          color: Colors.black,
                          size: 38,
                        ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  onPressed: () {
                    setState(() {
                      isVolumeUp = !isVolumeUp;
                    });
                  },
                  icon: isVolumeUp
                      ? Icon(FontAwesomeIcons.volume.data, color: Colors.black)
                      : Icon(
                          FontAwesomeIcons.volumeXmark.data,
                          color: Colors.black,
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
