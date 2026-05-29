import 'package:flutter/material.dart';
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
              isSelected: select.value == 0,
              icon: Icons.radio_rounded,
              onPressed: () {
                select.value = 0;
              },
            ),
            SelectedIconWAnimation(
              isSelected: select.value == 1,
              icon: Icons.queue_play_next_rounded,
              onPressed: () {
                select.value = 1;
              },
            ),
            SelectedIconWAnimation(
              isSelected: select.value == 2,
              icon: Icons.heart_broken,
              onPressed: () {
                select.value = 2;
              },
            ),
            SelectedIconWAnimation(
              isSelected: select.value == 3,
              icon: Icons.add,
              onPressed: () {
                select.value = 3;
              },
            ),
            SelectedIconWAnimation(
              isSelected: select.value == 4,
              icon: Icons.airline_seat_recline_extra_outlined,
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
