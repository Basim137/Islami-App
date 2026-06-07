import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/core/constants/image_paths.dart';

class RadioItemSoundOperator extends StatefulWidget {
  final String sound;
  final bool isOperating;

  const RadioItemSoundOperator({
    super.key,
    required this.sound,
    this.isOperating = false,
  });

  @override
  State<RadioItemSoundOperator> createState() => _RadioItemSoundOperatorState();
}

class _RadioItemSoundOperatorState extends State<RadioItemSoundOperator> {
  final player = AudioPlayer();
  late StreamSubscription sub;
  bool isPaused = true;
  bool isStopped = true;
  bool isDisposed = false;

  bool isVolumeUp = true;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    soundListenerState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    player.dispose();
    sub.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            isStopped ? AssetsPath.radioMosque : AssetsPath.radioSoundWave,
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
            onPressed: soundOperate,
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
            onPressed: muteOrSound,
            icon: isVolumeUp
                ? Icon(FontAwesomeIcons.volume.data, color: Colors.black)
                : Icon(FontAwesomeIcons.volumeXmark.data, color: Colors.black),
          ),
        ],
      ),
    );
  }

  void soundListenerState() {
    sub = player.onPlayerStateChanged.listen((state) {
      if (state == PlayerState.completed) {
        ///////////after completing
        setState(() {
          isPaused = true;
          isStopped = true;
        });
      } else if (state == PlayerState.disposed) {
        isDisposed = true;
      }
    });
  }

  void soundOperate() async {
    if (!widget.isOperating) return;
    //  i = 5;
    if (isDisposed) return;
    try {
      if (isStopped) {
        await player.play(UrlSource(widget.sound));
        setState(() {
          isStopped = false;
          isPaused = false;
        });

        return;
      }

      if (!isPaused) {
        await player.pause();
      } else {
        await player.resume();
      }

      setState(() {
        isPaused = !isPaused;
      });
    } catch (e) {
      print('Audio Failed to load');
    }
  }

  void muteOrSound() async {
    try {
      if (isVolumeUp) {
        await player.setVolume(0);
      } else {
        await player.setVolume(1);
      }
      setState(() {
        isVolumeUp = !isVolumeUp;
      });
    } catch (e) {
      print('Audio Failed to volume');
    }
  }
}
///////////////still    stopped sound suddenly