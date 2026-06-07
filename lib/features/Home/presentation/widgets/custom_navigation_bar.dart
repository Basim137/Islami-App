import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/features/Home/presentation/widgets/selected_icon.dart';

class CustomNavigationBar extends StatelessWidget {
  final ValueNotifier<int> select;
  const CustomNavigationBar({super.key, required this.select});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: select,
      builder: (context, i, child) => Container(
        height: 82,

        color: ColorApp.gold,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SelectedIconWAnimation(
              iconName: 'quran',
              isSelected: select.value == 0,
              icon: FontAwesomeIcons.bookQuran.data,
              onPressed: () {
                select.value = 0;
              },
            ),
            SelectedIconWAnimation(
              iconName: 'Hadith',
              isSelected: select.value == 1,
              icon: FontAwesomeIcons.bookOpen.data,
              onPressed: () {
                select.value = 1;
              },
            ),
            SelectedIconWAnimation(
              iconName: 'Sebha',
              isSelected: select.value == 2,
              icon: FontAwesomeIcons.handsPraying.data,
              onPressed: () {
                select.value = 2;
              },
            ),
            SelectedIconWAnimation(
              iconName: 'Radio',
              isSelected: select.value == 3,
              icon: FontAwesomeIcons.radio.data,
              onPressed: () {
                select.value = 3;
              },
            ),
            SelectedIconWAnimation(
              iconName: 'Time',
              isSelected: select.value == 4,
              icon: FontAwesomeIcons.squarePollVertical.data,
              onPressed: () {
                select.value = 4;
              },
            ),
          ],
        ),
      ),
    );
  }
}
