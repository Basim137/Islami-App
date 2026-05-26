import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CentreSection extends StatelessWidget {
  const CentreSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(top: 40, bottom: 20),
      child: Column(
        children: [
          Image.asset('assets/Mosque-01 1.png'),
          const Spacer(),
          SvgPicture.asset('assets/islami_logo.svg'),

          const Spacer(),

          Image.asset('assets/route_logo.png'),
        ],
      ),
    );
  }
}
