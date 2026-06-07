import 'package:flutter/material.dart';
import 'package:islami/core/constants/image_paths.dart';
import 'package:islami/core/constants/textstyles.dart';
import 'package:islami/features/Home/presentation/widgets/Time/azkar_card.dart';

class AzkarListView extends StatefulWidget {
  const AzkarListView({super.key});

  @override
  State<AzkarListView> createState() => _AzkarListViewState();
}

class _AzkarListViewState extends State<AzkarListView> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.32,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 16),
            child: Text('Azkar', style: TextstylesApp.text16White),
          ),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 10,

              itemBuilder: (context, index) => AzkarCard(
                image: AssetsPath.azkarMorning,
                cardtitle: 'Morning Azkar',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
