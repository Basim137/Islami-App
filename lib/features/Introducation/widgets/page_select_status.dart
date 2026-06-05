import 'package:flutter/material.dart';
import 'package:islami/core/constants/colors.dart';

class ListCurrentPageState extends StatelessWidget {
  final ValueNotifier<int> current;
  final int length;

  const ListCurrentPageState({
    super.key,
    required this.length,
    required this.current,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: current,
      builder: (context, int value, child) => Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(length, isCurrentItem),
      ),
    );
  }

  Widget isCurrentItem(int index) {
    return CurrentPageState(isCurrentPage: index == current.value % length);
  }
}

class CurrentPageState extends StatelessWidget {
  final bool isCurrentPage;
  const CurrentPageState({super.key, this.isCurrentPage = false});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      margin: EdgeInsets.only(right: 12),
      duration: Duration(milliseconds: 250),
      decoration: BoxDecoration(
        color: isCurrentPage ? ColorApp.gold : Colors.grey,
        borderRadius: BorderRadius.circular(1000),
      ),
      width: isCurrentPage ? 25 : 10,
      height: 10,
    );
  }
}
