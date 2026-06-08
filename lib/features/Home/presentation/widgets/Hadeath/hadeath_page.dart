import 'package:flutter/material.dart';
import 'package:islami/core/constants/image_paths.dart';

import 'package:islami/features/Home/presentation/widgets/Hadeath/hadeath_card.dart';
import 'package:islami/features/Home/presentation/widgets/page_back.dart';

class HadeathPage extends StatefulWidget {
  const HadeathPage({super.key});

  @override
  State<HadeathPage> createState() => _HadeathPageState();
}

class _HadeathPageState extends State<HadeathPage> {
  PageController scrollControl = PageController(
    initialPage: 2,
    viewportFraction: 0.75,
  );

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return PageBack(
      backImage: AssetsPath.hadeathImageBack,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 15),
        child: PageView.builder(
          itemCount: 5,
          controller: scrollControl,
          itemBuilder: (context, index) {
            return AnimatedBuilder(
              animation: scrollControl,
              builder: (context, child) {
                return Transform.scale(
                  scale: scrollControl.page?.round() == index ? 1 : 0.9,
                  child: HadeathCard(
                    hadithTitle: 'الحديث الاول',
                    hadithDetails:
                        ' عن أمـيـر المؤمنـين أبي حـفص عمر بن الخطاب رضي الله عنه ، قال : سمعت رسول الله صلى الله عـليه وسلم يـقـول : ( إنـما الأعـمـال بالنيات وإنـمـا لكـل امـرئ ما نـوى . فمن كـانت هجرته إلى الله ورسولـه فهجرتـه إلى الله ورسـوله ومن كانت هجرته لـدنيا يصـيبها أو امرأة ينكحها فهجرته إلى ما هاجر إليه ).رواه إمام المحد ثين أبـو عـبـد الله محمد بن إسماعـيل بن ابراهـيـم بن المغـيره بن بـرد زبه البخاري الجعـفي،[رقم:1] وابـو الحسـيـن مسلم بن الحجاج بن مـسلم القـشـيري الـنيسـابـوري [رقم :1907] رضي الله عنهما في صحيحيهما اللذين هما أصح الكتب المصنفه. ',
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
