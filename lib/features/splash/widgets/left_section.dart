import 'package:flutter/material.dart';

class LeftSection extends StatelessWidget {
  const LeftSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Spacer(),
        Image.asset('assets/Shape-07 1.png'),
        const Spacer(flex: 3),
      ],
    );
  }
}
