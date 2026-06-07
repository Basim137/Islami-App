import 'package:flutter/material.dart';
import 'package:islami/features/Home/presentation/widgets/Radio/radio_item.dart';

class RadioListView extends StatelessWidget {
  const RadioListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: 10,
        itemBuilder: (context, index) => RadioItem(
          reciter: 'Ibrahim Al-Akdar',
          sound: 'https://server6.mp3quran.net/akdr/001.mp3',
        ),
      ),
    );
  }
}
