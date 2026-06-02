import 'package:flutter/material.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/features/Home/presentation/widgets/header_page.dart';

class PageBack extends StatelessWidget {
  final String backImage;
  final Widget? child;
  const PageBack({super.key, this.child, required this.backImage});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(backImage), fit: BoxFit.fill),
      ),
      child: Container(
        alignment: const Alignment(0, 0),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(180, 33, 33, 33),
              ColorApp.backgroundColorApp,
            ],
          ),
        ),
        child: Column(
          children: [
            const HeaderPageSection(),
            Expanded(child: child ?? SizedBox()),
          ],
        ),
      ),
    );
  }
}
