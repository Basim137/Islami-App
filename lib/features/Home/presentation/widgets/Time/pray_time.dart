import 'package:flutter/material.dart';
import 'package:islami/core/constants/colors.dart';
import 'package:islami/features/Home/presentation/widgets/Time/next_pray.dart';
import 'package:islami/features/Home/presentation/widgets/Time/pray_time_date.dart';
import 'package:islami/features/Home/presentation/widgets/Time/pray_time_list.dart';

class PrayTimeDetails extends StatelessWidget {
  const PrayTimeDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        alignment: Alignment(0, 0),
        margin: EdgeInsets.fromLTRB(16, 0, 16, 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: ColorApp.lightBrown,
        ),
        child: CustomPaint(
          painter: BottleShape(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [PrayTimeDate(), PrayTimeList(), NextPray()],
          ),
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////////////
class BottleShape extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = ColorApp.gold;
    final path = Path();
    /////////Large Rectangle//////////////////
    path.addRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(0, 80, size.width, size.height - 80),
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30),
        bottomLeft: Radius.circular(40),
        bottomRight: Radius.circular(40),
      ),
    );

    /////////Small Rectangle//////////////////

    path.addRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(size.width / 3 - 20, 0, size.width / 3 + 40, 80),
        topLeft: Radius.circular(40),
        topRight: Radius.circular(40),
      ),
    );
    ///////////////////////////Curves////////////////////
    path.moveTo(40, 80);
    path.quadraticBezierTo(size.width / 3 - 20, 80, size.width / 3 - 20, 40);

    path.lineTo(size.width / 3 - 20, 80);

    path.close();

    ////////////////////////////////////////////
    path.moveTo(size.width - 40, 80);
    path.quadraticBezierTo(
      size.width * 2 / 3 + 20,
      80,
      size.width * 2 / 3 + 20,
      40,
    );

    path.lineTo(size.width * 2 / 3 + 20, 80);

    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // TODO: implement shouldRepaint
    return false;
  }
}
