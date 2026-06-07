import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:islami/core/constants/textstyles.dart';

class NextPray extends StatefulWidget {
  const NextPray({super.key});

  @override
  State<NextPray> createState() => _NextPrayState();
}

class _NextPrayState extends State<NextPray> {
  bool isMute = true;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(),
          Text('Next Pray - 02:32', style: TextstylesApp.text16SomeBlack),
          IconButton(
            onPressed: () {
              setState(() {
                isMute = !isMute;
              });
            },
            icon: Icon(
              isMute ? Icons.volume_off : FontAwesomeIcons.volume.data,
            ),
          ),
        ],
      ),
    );
  }
}
