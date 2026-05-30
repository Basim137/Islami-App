import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/constants/image_paths.dart';
import 'package:islami/core/constants/textstyles.dart';
import 'package:islami/features/Home/presentation/widgets/Quran/most_recently_card.dart';
import 'package:islami/features/Home/presentation/widgets/Quran/most_recently_listview.dart';
import 'package:islami/features/Home/presentation/widgets/Quran/suras_listview.dart';
import 'package:islami/features/Home/presentation/widgets/Quran/suras_search_field.dart';
import 'package:islami/features/Home/presentation/widgets/page_back.dart';

class QuranPage extends StatefulWidget {
  const QuranPage({super.key});

  @override
  State<QuranPage> createState() => _QuranPageState();
}

class _QuranPageState extends State<QuranPage> {
  List<SuraCardInfo> suras = [];
  List<dynamic> surasSearched = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getSuras();
  }

  getSuras() async {
    try {
      Response response = await Dio().get(
        'https://mp3quran.net/api/v3/suwar?language=eng',
      );
      setState(() {
        print(response.data);
        suras = (response.data['suwar'] as List<dynamic>)
            .map(
              (dd) => SuraCardInfo(suraNameAr: 'سوره', suraNameEng: dd['name']),
            )
            .toList();
      });
    } on DioException catch (e) {
      print(e.response!.data);
    } catch (e) {
      print(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageBack(
      backImage: AssetsPath.quranImageBack,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SurasSearchField(),
          const Padding(
            padding: EdgeInsetsGeometry.only(left: 12, top: 18, bottom: 10),
            child: Text('Most Recently', style: TextstylesApp.text16White),
          ),
          MostRecentlyListView(suras: suras),
          const Padding(
            padding: EdgeInsetsGeometry.only(left: 12, top: 10, bottom: 8),
            child: Text('Suras List', style: TextstylesApp.text16White),
          ),
          SurasListview(suras: suras),
        ],
      ),
    );
  }
}
