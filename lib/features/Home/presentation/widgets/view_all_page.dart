import 'package:flutter/material.dart';
import 'package:islami/features/Home/presentation/widgets/Hadeath/hadeath_page.dart';
import 'package:islami/features/Home/presentation/widgets/Quran/quran_page.dart';
import 'package:islami/features/Home/presentation/widgets/Radio/radio_page.dart';
import 'package:islami/features/Home/presentation/widgets/Sebha/sebha_page.dart';
import 'package:islami/features/Home/presentation/widgets/Time/time_and_azkar_page.dart';

class ViewAllPages extends StatefulWidget {
  final ValueNotifier<int> select;
  const ViewAllPages({super.key, required this.select});

  @override
  State<ViewAllPages> createState() => _ViewAllPagesState();
}

class _ViewAllPagesState extends State<ViewAllPages> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: widget.select,
      builder: (context, i, child) => IndexedStack(
        index: widget.select.value,

        children: [
          const QuranPage(),
          const HadeathPage(),
          const SebhaPage(),
          const RadioPage(),

          const TimeAndAzkarPage(),
        ],
      ),
    );
  }
}
