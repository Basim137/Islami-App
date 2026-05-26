import 'package:flutter/material.dart';

class RightSection extends StatelessWidget {
  const RightSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,

      children: [
        Image.asset('assets/gloww.png'),
        const Spacer(flex: 3),
        Image.asset('assets/Shape-04 1.png'),
        const Spacer(),
      ],
    );
  }
}
