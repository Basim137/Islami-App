import 'package:flutter/material.dart';
import 'package:islami/core/constants/image_paths.dart';
import 'package:islami/features/Home/presentation/widgets/Time/azkar_list_view.dart';
import 'package:islami/features/Home/presentation/widgets/Time/pray_time.dart';
import 'package:islami/features/Home/presentation/widgets/page_back.dart';

class TimeAndAzkarPage extends StatefulWidget {
  const TimeAndAzkarPage({super.key});
  @override
  State<TimeAndAzkarPage> createState() => _TimeAndAzkarPageState();
}

class _TimeAndAzkarPageState extends State<TimeAndAzkarPage> {
  @override
  Widget build(BuildContext context) {
    return PageBack(
      backImage: AssetsPath.azkarBackImage,
      child: Column(children: [PrayTimeDetails(), AzkarListView()]),
    );
  }
}
